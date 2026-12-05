import 'package:flutter/material.dart';

import 'boolean_solver.dart';
import 'circuit_screen.dart';
import 'expr.dart';
import 'karnaugh_screen.dart';
import 'result_screen.dart';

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
          title: const Text(
            'Tabla de verdad',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
          surfaceTintColor: Colors.transparent,
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Expresiones'),
              Tab(text: 'Tabla editable'),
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
  String? _error;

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
        throw const FormatException('Escribe al menos una expresión.');
      }
      final variables = {
        for (final expression in expressions) ...expression.vars,
      }.toList()..sort();
      if (variables.length > _maxVariables) {
        throw const FormatException(
          'La tabla admite hasta $_maxVariables variables.',
        );
      }
      setState(() {
        _expressions = expressions;
        _variables = variables;
        _error = null;
      });
    } on FormatException catch (error) {
      setState(() => _error = error.message);
    }
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final theme = Theme.of(context);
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
            controller: _fields[i],
            textCapitalization: TextCapitalization.characters,
            decoration: InputDecoration(
              labelText: _fields.length > 1 ? 'Salida f${i + 1}' : 'Expresión',
              hintText: i == 0 ? "A·B + ¬C" : "(A + B)'·C",
              errorText: i == 0 ? _error : null,
              suffixIcon: _fields.length > 1
                  ? IconButton(
                      tooltip: 'Quitar salida',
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
                label: const Text('Agregar salida'),
              ),
            const Spacer(),
            FilledButton(onPressed: _calculate, child: const Text('Calcular')),
          ],
        ),
        if (_expressions.isNotEmpty) ...[
          const SizedBox(height: 20),
          if (columns.length > 1) ...[
            _Banner(
              ok: equivalent,
              text: equivalent
                  ? 'Las ${columns.length} salidas son equivalentes: coinciden en todas las filas.'
                  : 'Las salidas no son equivalentes. Las filas resaltadas son donde difieren.',
            ),
            const SizedBox(height: 12),
          ],
          TruthTableView(
            variables: _variables,
            columns: columns,
            highlightDifferences: columns.length > 1,
          ),
          const SizedBox(height: 24),
          Text('Formas mínimas', style: theme.textTheme.titleLarge),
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
        Text('Variables', style: theme.textTheme.titleMedium),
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
        Text(
          'Toca un valor de f para alternar entre 0, 1 y X (no importa).',
          style: theme.textTheme.bodyMedium,
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          children: [
            ActionChip(
              label: const Text('Todo en 0'),
              onPressed: () =>
                  setState(() => _values = List.filled(1 << _count, false)),
            ),
            ActionChip(
              label: const Text('Todo en 1'),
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
    final ones = [
      for (var i = 0; i < values.length; i++)
        if (values[i] == true) i,
    ];
    final zeros = [
      for (var i = 0; i < values.length; i++)
        if (values[i] == false) i,
    ];
    final dontCares = [
      for (var i = 0; i < values.length; i++)
        if (values[i] == null) i,
    ];
    final x = dontCares.isEmpty ? '' : ' + d(${dontCares.join(', ')})';
    final sop = BooleanSolver.minimalExpression(
      variables: variables,
      terms: ones,
      dontCares: dontCares,
      form: BooleanForm.sop,
    );
    final pos = BooleanSolver.minimalExpression(
      variables: variables,
      terms: zeros,
      dontCares: dontCares,
      form: BooleanForm.pos,
    );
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
          _Line('$name = Σm(${ones.join(', ')})$x'),
          _Line('$name = ΠM(${zeros.join(', ')})$x'),
          const SizedBox(height: 10),
          const Text(
            'SOP mínima',
            style: TextStyle(fontSize: 12, color: Color(0xFF6B7280)),
          ),
          SelectableText(
            '$name = $sop',
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),
          const Text(
            'POS mínima',
            style: TextStyle(fontSize: 12, color: Color(0xFF6B7280)),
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
                  label: const Text('Mapa K'),
                ),
              OutlinedButton.icon(
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => CircuitScreen(source: sop),
                  ),
                ),
                icon: const Icon(Icons.account_tree_outlined, size: 18),
                label: const Text('Circuito'),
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
