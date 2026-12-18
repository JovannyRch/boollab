import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'boolean_solver.dart';
import 'circuit_screen.dart';
import 'localization.dart';
import 'sharing.dart';

class KarnaughScreen extends StatefulWidget {
  const KarnaughScreen({super.key, required this.solution});

  final BooleanSolution solution;

  static const _gray = {
    1: ['0', '1'],
    2: ['00', '01', '11', '10'],
    3: ['000', '001', '011', '010', '110', '111', '101', '100'],
  };

  static const groupColors = [
    Color(0xFF2563EB),
    Color(0xFF7C3AED),
    Color(0xFF059669),
    Color(0xFFEA580C),
  ];

  static const groupTextColors = [
    Color(0xFF1D4ED8),
    Color(0xFF6D28D9),
    Color(0xFF047857),
    Color(0xFF9A3412),
  ];

  @override
  State<KarnaughScreen> createState() => _KarnaughScreenState();
}

class _KarnaughScreenState extends State<KarnaughScreen> {
  late BooleanSolution _solution;
  late List<String> _values;
  final _mapKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    _solution = widget.solution;
    _values = [
      for (var minterm = 0; minterm < _solution.rows.length; minterm++)
        _solution.dontCares.contains(minterm)
            ? 'X'
            : _solution.rows[minterm].output
            ? '1'
            : '0',
    ];
  }

  String _groupTerms(BooleanGroup group) {
    final targets = group.minterms.where(
      (v) => !_solution.dontCares.contains(v),
    );
    final ignored = group.minterms.where(_solution.dontCares.contains);
    return [
      if (targets.isNotEmpty)
        '${_solution.form == BooleanForm.sop ? 'm' : 'M'}(${targets.join(', ')})',
      if (ignored.isNotEmpty) 'X(${ignored.join(', ')})',
    ].join(' + ');
  }

  String _shareText(AppLocalizations l) => [
    l.karnaughMap,
    'f = ${_solution.input}',
    '',
    _solution.form == BooleanForm.sop ? l.kmapGroupsOnes : l.kmapGroupsZeros,
    for (var i = 0; i < _solution.groups.length; i++)
      'G${i + 1}: ${_groupTerms(_solution.groups[i])}  →  ${_solution.groups[i].expression}',
    '',
    '${l.result}: f = ${_solution.simplified}',
  ].join('\n');

  Future<Uint8List> _shareImage(AppLocalizations l) async {
    final map = await captureImage(_mapKey);
    final size = Size(map.width / 3, map.height / 3);
    try {
      return await renderCard(
        lines: [
          CardLine(l.karnaughMap, size: 13, muted: true),
          CardLine('f = ${_solution.input}', size: 17, bold: true, gap: 2),
        ],
        contentSize: Size(
          size.width,
          size.height + 24.0 * (_solution.groups.length + 2),
        ),
        content: (canvas, _) {
          canvas.drawImageRect(
            map,
            Offset.zero & Size(map.width.toDouble(), map.height.toDouble()),
            Offset.zero & size,
            Paint()..filterQuality = FilterQuality.high,
          );
          var y = size.height + 16;
          for (var i = 0; i < _solution.groups.length; i++) {
            final painter = TextPainter(
              text: TextSpan(
                text:
                    'G${i + 1}: ${_groupTerms(_solution.groups[i])}  →  ${_solution.groups[i].expression}',
                style: TextStyle(
                  fontSize: 14,
                  color:
                      KarnaughScreen.groupTextColors[i %
                          KarnaughScreen.groupTextColors.length],
                ),
              ),
              textDirection: TextDirection.ltr,
            )..layout(maxWidth: math.max(size.width, 420));
            painter.paint(canvas, Offset(0, y));
            y += 24;
          }
          final result = TextPainter(
            text: TextSpan(
              text: 'f = ${_solution.simplified}',
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: Color(0xFF111111),
              ),
            ),
            textDirection: TextDirection.ltr,
          )..layout(maxWidth: math.max(size.width, 420));
          result.paint(canvas, Offset(0, y + 4));
        },
        footer: l.shareFooter,
      );
    } finally {
      map.dispose();
    }
  }

  void _cycle(int minterm) {
    _values[minterm] = switch (_values[minterm]) {
      '0' => '1',
      '1' => 'X',
      _ => '0',
    };
    _recalculate(_solution.form);
  }

  void _recalculate(BooleanForm form) {
    setState(() {
      _solution = BooleanSolver.fromTerms(
        variables: _solution.variables,
        terms: [
          for (var i = 0; i < _values.length; i++)
            if (_values[i] == (form == BooleanForm.sop ? '1' : '0')) i,
        ],
        dontCares: [
          for (var i = 0; i < _values.length; i++)
            if (_values[i] == 'X') i,
        ],
        form: form,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final rowBits = _solution.variables.length >= 4 ? 2 : 1;
    final columnBits = _solution.variables.length - rowBits;
    final rowCodes = KarnaughScreen._gray[rowBits]!;
    final columnCodes = KarnaughScreen._gray[columnBits]!;
    final columnVariables = _solution.variables.take(columnBits).join();
    final rowVariables = _solution.variables.skip(columnBits).join();

    final l = context.l;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          l.karnaughMap,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
        surfaceTintColor: Colors.transparent,
        actions: [
          IconButton(
            tooltip: l.share,
            icon: const Icon(Icons.share_rounded),
            onPressed: () => Sharing.show(
              context,
              text: () => _shareText(l),
              image: () => _shareImage(l),
              fileName: 'mapa-karnaugh.png',
            ),
          ),
        ],
      ),
      body: SafeArea(
        top: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
          children: [
            Text(
              l.yourExpression,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 6),
            SelectableText(
              'f = ${_solution.input}',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 16),
            SegmentedButton<BooleanForm>(
              segments: [
                ButtonSegment(value: BooleanForm.sop, label: Text(l.sopOnes)),
                ButtonSegment(value: BooleanForm.pos, label: Text(l.posZeros)),
              ],
              selected: {_solution.form},
              onSelectionChanged: (selection) => _recalculate(selection.single),
            ),
            const SizedBox(height: 24),
            Text(l.grayOrder, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 6),
            Text(l.kmapHint, style: Theme.of(context).textTheme.bodyMedium),
            const SizedBox(height: 18),
            Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 340),
                child: Column(
                  children: [
                    Text(
                      l.kmapAxes(rowVariables, columnVariables),
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    if (_solution.variables.length == 5) ...[
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          const Icon(Icons.swap_horiz_rounded, size: 18),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              l.kmapSwipe,
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ],
                      ),
                    ],
                    const SizedBox(height: 8),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: RepaintBoundary(
                        key: _mapKey,
                        child: ColoredBox(
                          color: Colors.white,
                          child: SizedBox(
                            width: _solution.variables.length == 5 ? 418 : 340,
                            child: Directionality(
                              // Tablas y mapas siempre de izquierda a derecha, también en hebreo.
                              textDirection: TextDirection.ltr,
                              child: Table(
                                border: TableBorder.all(
                                  color: const Color(0xFFE5E7EB),
                                ),
                                defaultVerticalAlignment:
                                    TableCellVerticalAlignment.middle,
                                children: [
                                  TableRow(
                                    decoration: const BoxDecoration(
                                      color: Color(0xFFF8F9FA),
                                    ),
                                    children: [
                                      const _MapHeader('↓ / →'),
                                      for (final code in columnCodes)
                                        _MapHeader(code),
                                    ],
                                  ),
                                  for (
                                    var rowIndex = 0;
                                    rowIndex < rowCodes.length;
                                    rowIndex++
                                  )
                                    TableRow(
                                      children: [
                                        _MapHeader(rowCodes[rowIndex]),
                                        for (
                                          var columnIndex = 0;
                                          columnIndex < columnCodes.length;
                                          columnIndex++
                                        )
                                          _MapCell(
                                            minterm: int.parse(
                                              '${columnCodes[columnIndex]}${rowCodes[rowIndex]}',
                                              radix: 2,
                                            ),
                                            rowIndex: rowIndex,
                                            columnIndex: columnIndex,
                                            rowCodes: rowCodes,
                                            columnCodes: columnCodes,
                                            solution: _solution,
                                            value:
                                                _values[int.parse(
                                                  '${columnCodes[columnIndex]}${rowCodes[rowIndex]}',
                                                  radix: 2,
                                                )],
                                            onTap: () => _cycle(
                                              int.parse(
                                                '${columnCodes[columnIndex]}${rowCodes[rowIndex]}',
                                                radix: 2,
                                              ),
                                            ),
                                          ),
                                      ],
                                    ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      l.kmapWrapHint,
                      style: Theme.of(context).textTheme.bodyMedium,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 32),
            Text(
              _solution.form == BooleanForm.sop
                  ? l.kmapGroupsOnes
                  : l.kmapGroupsZeros,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            if (_solution.groups.isEmpty)
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFFF5F5F5),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  l.kmapNoGroups(_solution.simplified),
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              )
            else
              for (var i = 0; i < _solution.groups.length; i++)
                _GroupRow(
                  index: i,
                  group: _solution.groups[i],
                  dontCares: _solution.dontCares,
                  form: _solution.form,
                ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFFF5F5F5),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l.result, style: Theme.of(context).textTheme.bodyMedium),
                  const SizedBox(height: 6),
                  SelectableText(
                    'f = ${_solution.simplified}',
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.w600,
                      letterSpacing: -0.5,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            FilledButton.tonalIcon(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => CircuitScreen(source: _solution.simplified),
                ),
              ),
              icon: const Icon(Icons.account_tree_outlined),
              label: Text(l.viewCircuit),
            ),
          ],
        ),
      ),
    );
  }
}

class _MapHeader extends StatelessWidget {
  const _MapHeader(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 48),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 10),
        child: Center(
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
          ),
        ),
      ),
    );
  }
}

class _MapCell extends StatelessWidget {
  const _MapCell({
    required this.minterm,
    required this.rowIndex,
    required this.columnIndex,
    required this.rowCodes,
    required this.columnCodes,
    required this.solution,
    required this.value,
    required this.onTap,
  });

  final int minterm;
  final int rowIndex;
  final int columnIndex;
  final List<String> rowCodes;
  final List<String> columnCodes;
  final BooleanSolution solution;
  final String value;
  final VoidCallback onTap;

  int _mintermAt(int row, int column) =>
      int.parse('${columnCodes[column]}${rowCodes[row]}', radix: 2);

  bool _continues(BooleanGroup group, int row, int column) {
    if (row < 0 ||
        row >= rowCodes.length ||
        column < 0 ||
        column >= columnCodes.length) {
      return false;
    }
    return group.minterms.contains(_mintermAt(row, column));
  }

  @override
  Widget build(BuildContext context) {
    final groups = [
      for (var i = 0; i < solution.groups.length; i++)
        if (solution.groups[i].minterms.contains(minterm)) i,
    ];
    final nextValue = switch (value) {
      '0' => '1',
      '1' => 'X',
      _ => '0',
    };
    final bits = minterm
        .toRadixString(2)
        .padLeft(solution.variables.length, '0');
    final assignment = [
      for (var i = 0; i < solution.variables.length; i++)
        '${solution.variables[i]}=${bits[i]}',
    ].join(', ');

    return Semantics(
      excludeSemantics: true,
      button: true,
      onTap: onTap,
      hint: context.l.kmapCellHint(nextValue),
      label: [
        context.l.kmapCellLabel(
          minterm,
          assignment,
          value == 'X' ? context.l.kmapDontCare : value,
        ),
        if (groups.isNotEmpty)
          context.l.kmapCellGroups(groups.map((group) => group + 1).join(', ')),
      ].join(', '),
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 64),
        child: Material(
          color: value == '1'
              ? const Color(0xFF3B82F6).withValues(alpha: 0.12)
              : value == 'X'
              ? const Color(0xFF059669).withValues(alpha: 0.12)
              : Colors.white,
          child: InkWell(
            excludeFromSemantics: true,
            onTap: onTap,
            child: Stack(
              alignment: Alignment.center,
              children: [
                for (var member = 0; member < groups.length; member++)
                  Positioned.fill(
                    child: IgnorePointer(
                      child: Container(
                        margin: EdgeInsets.all(2 + member * 2.5),
                        decoration: BoxDecoration(
                          border: _groupBorder(groups[member]),
                        ),
                      ),
                    ),
                  ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 4,
                    vertical: 8,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        value,
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          color: value == '1'
                              ? const Color(0xFF2563EB)
                              : value == 'X'
                              ? const Color(0xFF047857)
                              : const Color(0xFF5F6670),
                        ),
                      ),
                      if (groups.isNotEmpty) ...[
                        const SizedBox(height: 2),
                        FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text.rich(
                            TextSpan(
                              children: [
                                for (var i = 0; i < groups.length; i++) ...[
                                  if (i > 0) const TextSpan(text: ' · '),
                                  TextSpan(
                                    text: 'G${groups[i] + 1}',
                                    style: TextStyle(
                                      color:
                                          KarnaughScreen
                                              .groupTextColors[groups[i] %
                                              KarnaughScreen
                                                  .groupTextColors
                                                  .length],
                                    ),
                                  ),
                                ],
                              ],
                            ),
                            maxLines: 1,
                            style: const TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Border _groupBorder(int groupIndex) {
    final group = solution.groups[groupIndex];
    final side = BorderSide(
      color: KarnaughScreen
          .groupColors[groupIndex % KarnaughScreen.groupColors.length],
      width: 2,
    );
    return Border(
      top: _continues(group, rowIndex - 1, columnIndex)
          ? BorderSide.none
          : side,
      right: _continues(group, rowIndex, columnIndex + 1)
          ? BorderSide.none
          : side,
      bottom: _continues(group, rowIndex + 1, columnIndex)
          ? BorderSide.none
          : side,
      left: _continues(group, rowIndex, columnIndex - 1)
          ? BorderSide.none
          : side,
    );
  }
}

class _GroupRow extends StatelessWidget {
  const _GroupRow({
    required this.index,
    required this.group,
    required this.dontCares,
    required this.form,
  });

  final int index;
  final BooleanGroup group;
  final List<int> dontCares;
  final BooleanForm form;

  @override
  Widget build(BuildContext context) {
    final targets = group.minterms.where((value) => !dontCares.contains(value));
    final ignored = group.minterms.where(dontCares.contains);
    final terms = [
      if (targets.isNotEmpty)
        '${form == BooleanForm.sop ? 'm' : 'M'}(${targets.join(', ')})',
      if (ignored.isNotEmpty) 'X(${ignored.join(', ')})',
    ].join(' + ');
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: KarnaughScreen
                  .groupColors[index % KarnaughScreen.groupColors.length]
                  .withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              'G${index + 1}',
              style: TextStyle(
                color:
                    KarnaughScreen.groupTextColors[index %
                        KarnaughScreen.groupTextColors.length],
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              '$terms  →  ${group.expression}',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ),
        ],
      ),
    );
  }
}
