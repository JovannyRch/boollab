import 'package:flutter/material.dart';

import 'app_error.dart';
import 'boolean_solver.dart';
import 'circuit_screen.dart';
import 'expr.dart';
import 'karnaugh_screen.dart';
import 'localization.dart';
import 'result_screen.dart';
import 'sharing.dart';

const _maxVariables = 6;

/// Tabla de verdad independiente: varias expresiones a la vez (con
/// comparación de equivalencia) o una tabla editable que genera SOP y POS.
class TruthTableScreen extends StatelessWidget {
  const TruthTableScreen({super.key, this.initial = ''});

  final String initial;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            context.l.truthTable,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
          surfaceTintColor: Colors.transparent,
          bottom: TabBar(
            tabs: [
              Tab(text: context.l.tabExpressions),
              Tab(text: context.l.tabEditable),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _ExpressionsTab(initial: initial),
            const _EditableTab(),
          ],
        ),
      ),
    );
  }
}

class _ExpressionsTab extends StatefulWidget {
  const _ExpressionsTab({required this.initial});

  final String initial;

  @override
  State<_ExpressionsTab> createState() => _ExpressionsTabState();
}

class _ExpressionsTabState extends State<_ExpressionsTab>
    with AutomaticKeepAliveClientMixin {
  late final List<TextEditingController> _fields = [
    TextEditingController(text: widget.initial),
  ];
  List<String> _variables = const [];
  List<Expr> _expressions = const [];
  Object? _error;

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    if (widget.initial.isNotEmpty) _calculate();
  }

  @override
  void dispose() {
    for (final field in _fields) {
      field.dispose();
    }
    super.dispose();
  }

  void _calculate() {
    try {
      final expressions = [
        for (final field in _fields)
          if (field.text.trim().isNotEmpty) parseExpr(field.text),
      ];
      if (expressions.isEmpty) {
        throw const AppError(AppErrorCode.atLeastOneExpression);
      }
      final variables = {
        for (final expression in expressions) ...expression.vars,
      }.toList()..sort();
      if (variables.length > _maxVariables) {
        throw const AppError(
          AppErrorCode.tooManyVariables,
          limit: _maxVariables,
        );
      }
      setState(() {
        _expressions = expressions;
        _variables = variables;
        _error = null;
      });
    } on FormatException catch (error) {
      setState(() => _error = error);
    }
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final theme = Theme.of(context);
    final l = context.l;
    final columns = <String, List<bool?>>{
      for (var i = 0; i < _expressions.length; i++)
        'f${_expressions.length > 1 ? i + 1 : ''}': truthVector(
          _expressions[i],
          _variables,
        ),
    };
    final equivalent =
        columns.length > 1 &&
        columns.values.every((column) => _same(column, columns.values.first));

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
      children: [
        for (var i = 0; i < _fields.length; i++) ...[
          TextField(
            // Fórmulas y números se escriben de izquierda a derecha.
            textDirection: TextDirection.ltr,
            controller: _fields[i],
            textCapitalization: TextCapitalization.characters,
            decoration: InputDecoration(
              labelText: _fields.length > 1
                  ? l.outputLabel(i + 1)
                  : l.expression,
              hintText: i == 0 ? "A·B + ¬C" : "(A + B)'·C",
              errorText: i == 0 && _error != null
                  ? errorText(l, _error!)
                  : null,
              suffixIcon: _fields.length > 1
                  ? IconButton(
                      tooltip: l.removeOutput,
                      icon: const Icon(Icons.close_rounded),
                      onPressed: () => setState(() {
                        _fields.removeAt(i).dispose();
                        _calculate();
                      }),
                    )
                  : null,
            ),
            onSubmitted: (_) => _calculate(),
          ),
          const SizedBox(height: 10),
        ],
        Row(
          children: [
            if (_fields.length < 4)
              TextButton.icon(
                onPressed: () =>
                    setState(() => _fields.add(TextEditingController())),
                icon: const Icon(Icons.add_rounded),
                label: Text(l.addOutput),
              ),
            const Spacer(),
            FilledButton(onPressed: _calculate, child: Text(l.calculate)),
          ],
        ),
        if (_expressions.isNotEmpty) ...[
          const SizedBox(height: 20),
          if (columns.length > 1) ...[
            _Banner(
              ok: equivalent,
              text: equivalent
                  ? l.outputsEquivalent(columns.length)
                  : l.outputsDiffer,
            ),
            const SizedBox(height: 12),
          ],
          TruthTableView(
            variables: _variables,
            columns: columns,
            highlightDifferences: columns.length > 1,
          ),
          const SizedBox(height: 8),
          _ShareTableButton(
            variables: _variables,
            columns: columns,
            definitions: [
              for (var i = 0; i < _expressions.length; i++)
                '${columns.keys.elementAt(i)} = ${show(_expressions[i])}',
            ],
          ),
          const SizedBox(height: 24),
          Text(l.minimalForms, style: theme.textTheme.titleLarge),
          const SizedBox(height: 10),
          for (final entry in columns.entries)
            _FormsCard(
              name: entry.key,
              variables: _variables,
              values: entry.value,
            ),
        ],
      ],
    );
  }

  static bool _same(List<bool?> a, List<bool?> b) {
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }
}

class _EditableTab extends StatefulWidget {
  const _EditableTab();

  @override
  State<_EditableTab> createState() => _EditableTabState();
}

class _EditableTabState extends State<_EditableTab>
    with AutomaticKeepAliveClientMixin {
  int _count = 3;
  late List<bool?> _values = List.filled(1 << _count, false);

  @override
  bool get wantKeepAlive => true;

  List<String> get _variables => 'ABCDEF'.substring(0, _count).split('');

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final theme = Theme.of(context);
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
      children: [
        Text(context.l.variables, style: theme.textTheme.titleMedium),
        const SizedBox(height: 8),
        SegmentedButton<int>(
          showSelectedIcon: false,
          segments: [
            for (var n = 2; n <= _maxVariables; n++)
              ButtonSegment(value: n, label: Text('$n')),
          ],
          selected: {_count},
          onSelectionChanged: (selection) => setState(() {
            _count = selection.single;
            _values = List.filled(1 << _count, false);
          }),
        ),
        const SizedBox(height: 12),
        Text(context.l.editableHint, style: theme.textTheme.bodyMedium),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          children: [
            ActionChip(
              label: Text(context.l.allZero),
              onPressed: () =>
                  setState(() => _values = List.filled(1 << _count, false)),
            ),
            ActionChip(
              label: Text(context.l.allOne),
              onPressed: () =>
                  setState(() => _values = List.filled(1 << _count, true)),
            ),
          ],
        ),
        const SizedBox(height: 12),
        TruthTableView(
          variables: _variables,
          columns: {'f': _values},
          onTapOutput: (row, _) => setState(() {
            _values[row] = switch (_values[row]) {
              false => true,
              true => null,
              null => false,
            };
          }),
        ),
        const SizedBox(height: 24),
        _FormsCard(name: 'f', variables: _variables, values: _values),
        const SizedBox(height: 8),
        _ShareTableButton(variables: _variables, columns: {'f': _values}),
      ],
    );
  }
}

/// Σm, ΠM y formas mínimas de una columna, con accesos al mapa y al circuito.
class _FormsCard extends StatelessWidget {
  const _FormsCard({
    required this.name,
    required this.variables,
    required this.values,
  });

  final String name;
  final List<String> variables;
  final List<bool?> values;

  @override
  Widget build(BuildContext context) {
    final forms = _Forms.of(name, variables, values);
    final ones = forms.ones;
    final dontCares = forms.dontCares;
    final sop = forms.sop;
    final pos = forms.pos;
    final mapAvailable = variables.length >= 2 && variables.length <= 5;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F5F5),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _Line(forms.sigma),
          _Line(forms.pi),
          const SizedBox(height: 10),
          Text(
            context.l.sopMinimal,
            style: const TextStyle(fontSize: 12, color: Color(0xFF6B7280)),
          ),
          SelectableText(
            '$name = $sop',
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),
          Text(
            context.l.posMinimal,
            style: const TextStyle(fontSize: 12, color: Color(0xFF6B7280)),
          ),
          SelectableText(
            '$name = $pos',
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              if (mapAvailable)
                OutlinedButton.icon(
                  onPressed: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => KarnaughScreen(
                        solution: BooleanSolver.fromTerms(
                          variables: variables,
                          terms: ones,
                          dontCares: dontCares,
                          form: BooleanForm.sop,
                        ),
                      ),
                    ),
                  ),
                  icon: const Icon(Icons.grid_view_rounded, size: 18),
                  label: Text(context.l.kmapShort),
                ),
              OutlinedButton.icon(
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => CircuitScreen(source: sop),
                  ),
                ),
                icon: const Icon(Icons.account_tree_outlined, size: 18),
                label: Text(context.l.circuit),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Line extends StatelessWidget {
  const _Line(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 4),
    child: SelectableText(
      text,
      style: const TextStyle(fontSize: 14, color: Color(0xFF374151)),
    ),
  );
}

class _Banner extends StatelessWidget {
  const _Banner({required this.ok, required this.text});

  final bool ok;
  final String text;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(
      color: ok ? const Color(0xFFECFDF5) : const Color(0xFFFEF2F2),
      borderRadius: BorderRadius.circular(12),
    ),
    child: Row(
      children: [
        Icon(
          ok ? Icons.check_circle_rounded : Icons.error_outline_rounded,
          color: ok ? const Color(0xFF059669) : const Color(0xFFDC2626),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              color: ok ? const Color(0xFF065F46) : const Color(0xFF991B1B),
              height: 1.4,
            ),
          ),
        ),
      ],
    ),
  );
}

/// Σm, ΠM y formas mínimas de una columna de salida.
class _Forms {
  _Forms._(this.ones, this.dontCares, this.sigma, this.pi, this.sop, this.pos);

  factory _Forms.of(String name, List<String> variables, List<bool?> values) {
    List<int> where(bool? value) => [
      for (var i = 0; i < values.length; i++)
        if (values[i] == value) i,
    ];
    final ones = where(true);
    final zeros = where(false);
    final dontCares = where(null);
    final x = dontCares.isEmpty ? '' : ' + d(${dontCares.join(', ')})';
    return _Forms._(
      ones,
      dontCares,
      '$name = Σm(${ones.join(', ')})$x',
      '$name = ΠM(${zeros.join(', ')})$x',
      BooleanSolver.minimalExpression(
        variables: variables,
        terms: ones,
        dontCares: dontCares,
        form: BooleanForm.sop,
      ),
      BooleanSolver.minimalExpression(
        variables: variables,
        terms: zeros,
        dontCares: dontCares,
        form: BooleanForm.pos,
      ),
    );
  }

  final List<int> ones;
  final List<int> dontCares;
  final String sigma;
  final String pi;
  final String sop;
  final String pos;
}

/// Comparte la tabla y sus formas mínimas como texto o imagen.
class _ShareTableButton extends StatelessWidget {
  const _ShareTableButton({
    required this.variables,
    required this.columns,
    this.definitions = const [],
  });

  final List<String> variables;
  final Map<String, List<bool?>> columns;

  /// Líneas "f1 = expresión" que preceden a la tabla.
  final List<String> definitions;

  List<String> _formLines(AppLocalizations l) => [
    for (final entry in columns.entries) ...[
      _Forms.of(entry.key, variables, entry.value).sigma,
      '${l.sopMinimal}: ${entry.key} = ${_Forms.of(entry.key, variables, entry.value).sop}',
      '${l.posMinimal}: ${entry.key} = ${_Forms.of(entry.key, variables, entry.value).pos}',
    ],
  ];

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    return Align(
      alignment: Alignment.centerRight,
      child: TextButton.icon(
        icon: const Icon(Icons.share_rounded, size: 18),
        label: Text(l.share),
        onPressed: () {
          final table = truthTableText(variables, columns);
          Sharing.show(
            context,
            text: () => [
              l.truthTable,
              ...definitions,
              '',
              table,
              '',
              ..._formLines(l),
            ].join('\n'),
            image: () => renderCard(
              lines: [
                CardLine(l.truthTable, size: 13, muted: true),
                for (final line in definitions)
                  CardLine(line, size: 16, bold: true, gap: 2),
                CardLine(table, size: 14, mono: true, gap: 14),
                for (final line in _formLines(l)) CardLine(line, gap: 4),
              ],
              footer: l.shareFooter,
            ),
            fileName: 'tabla-de-verdad.png',
          );
        },
      ),
    );
  }
}
