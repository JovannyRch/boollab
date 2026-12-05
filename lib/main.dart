import 'package:flutter/material.dart';

import 'boolean_solver.dart';

void main() => runApp(const BooleanApp());

class BooleanApp extends StatelessWidget {
  const BooleanApp({super.key});

  @override
  Widget build(BuildContext context) {
    const ink = Color(0xFF111111);
    const canvas = Color(0xFFFFFFFF);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Álgebra Booleana',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: canvas,
        colorScheme: ColorScheme.fromSeed(
          seedColor: ink,
          primary: ink,
          surface: canvas,
        ),
        textTheme: const TextTheme(
          headlineLarge: TextStyle(
            fontSize: 36,
            height: 1.08,
            fontWeight: FontWeight.w600,
            letterSpacing: -1.2,
            color: ink,
          ),
          titleLarge: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w600,
            letterSpacing: -0.3,
          ),
          titleMedium: TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
          bodyLarge: TextStyle(
            fontSize: 16,
            height: 1.5,
            color: Color(0xFF374151),
          ),
          bodyMedium: TextStyle(
            fontSize: 14,
            height: 1.45,
            color: Color(0xFF5F6670),
          ),
          labelLarge: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
        ),
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            minimumSize: const Size(48, 52),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: canvas,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 16,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: ink, width: 1.5),
          ),
        ),
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _expression = TextEditingController();
  String? _error;

  static const _tools = [
    _Tool(
      'Simplificar expresiones',
      'Resultado explicado paso a paso',
      Icons.auto_awesome_outlined,
      available: true,
    ),
    _Tool(
      'Mapa de Karnaugh',
      'Agrupa y minimiza de 2 a 5 variables',
      Icons.grid_view_rounded,
      available: true,
    ),
    _Tool(
      'Tabla de verdad independiente',
      'Calcula combinaciones sin simplificar',
      Icons.table_chart_outlined,
    ),
    _Tool(
      'Circuitos lógicos',
      'Diseña y simula compuertas',
      Icons.account_tree_outlined,
    ),
    _Tool(
      'Conversor de bases',
      'Binario, octal, decimal y hexadecimal',
      Icons.calculate_outlined,
    ),
  ];

  @override
  void dispose() {
    _expression.dispose();
    super.dispose();
  }

  void _comingSoon([String? feature]) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            '${feature ?? 'El solucionador'} estará disponible en la siguiente etapa.',
          ),
        ),
      );
  }

  BooleanSolution? _readSolution({bool forKarnaugh = false}) {
    try {
      final solution = BooleanSolver.solve(_expression.text);
      if (forKarnaugh && solution.variables.length < 2) {
        throw const FormatException(
          'El mapa de Karnaugh requiere entre 2 y 5 variables.',
        );
      }
      setState(() => _error = null);
      return solution;
    } on FormatException catch (error) {
      setState(() => _error = error.message);
      return null;
    }
  }

  void _solve() {
    final solution = _readSolution();
    if (solution == null) return;
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => ResultScreen(solution: solution)),
    );
  }

  Future<void> _openKarnaugh() async {
    if (_expression.text.trim().isEmpty) {
      final count = await showModalBottomSheet<int>(
        context: context,
        builder: (context) => SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'Crear mapa vacío',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Elige cuántas variables tendrá la función.',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 20),
                  for (final variables in [2, 3, 4, 5]) ...[
                    FilledButton.tonal(
                      onPressed: () => Navigator.pop(context, variables),
                      child: Text('$variables variables'),
                    ),
                    if (variables != 5) const SizedBox(height: 8),
                  ],
                ],
              ),
            ),
          ),
        ),
      );
      if (!mounted || count == null) return;
      final solution = BooleanSolver.fromMinterms(
        variables: 'ABCDE'.substring(0, count).split(''),
        minterms: const [],
      );
      Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => KarnaughScreen(solution: solution),
        ),
      );
      return;
    }

    final solution = _readSolution(forKarnaugh: true);
    if (solution == null) return;
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => KarnaughScreen(solution: solution),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 72,
        surfaceTintColor: Colors.transparent,
        titleSpacing: 20,
        title: const Row(
          children: [
            _Mark(),
            SizedBox(width: 12),
            Flexible(
              child: Text(
                'Álgebra Booleana',
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  letterSpacing: -0.3,
                ),
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Configuración',
            onPressed: () => _comingSoon('Configuración'),
            icon: const Icon(Icons.tune_rounded),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        top: false,
        child: CustomScrollView(
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 28, 20, 12),
              sliver: SliverList.list(
                children: [
                  Text(
                    'Resuelve lógica sin\nsaltarte los pasos.',
                    style: Theme.of(context).textTheme.headlineLarge,
                  ),
                  const SizedBox(height: 14),
                  Text(
                    'Escribe una expresión y conviértela en una explicación que sí puedas estudiar.',
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                  const SizedBox(height: 28),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF5F5F5),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        TextField(
                          controller: _expression,
                          textCapitalization: TextCapitalization.characters,
                          decoration: const InputDecoration(
                            labelText: 'Expresión booleana',
                            hintText: 'A·B + ¬C',
                            prefixText: 'f =  ',
                          ).copyWith(errorText: _error),
                          textInputAction: TextInputAction.done,
                          onChanged: (_) {
                            if (_error != null) setState(() => _error = null);
                          },
                          onSubmitted: (_) => _solve(),
                        ),
                        const SizedBox(height: 10),
                        Wrap(
                          spacing: 4,
                          runSpacing: 4,
                          children:
                              {
                                    '¬': 'Negación',
                                    '·': 'AND',
                                    '+': 'OR',
                                    '⊕': 'XOR',
                                    '(': 'Abrir paréntesis',
                                    ')': 'Cerrar paréntesis',
                                  }.entries
                                  .map(
                                    (operator) => Semantics(
                                      label: operator.value,
                                      button: true,
                                      excludeSemantics: true,
                                      child: ActionChip(
                                        label: Text(operator.key),
                                        onPressed: () {
                                          final value = _expression.value;
                                          final start = value.selection.isValid
                                              ? value.selection.start
                                              : value.text.length;
                                          final end = value.selection.isValid
                                              ? value.selection.end
                                              : value.text.length;
                                          final next = value.text.replaceRange(
                                            start,
                                            end,
                                            operator.key,
                                          );
                                          _expression.value = TextEditingValue(
                                            text: next,
                                            selection: TextSelection.collapsed(
                                              offset:
                                                  start + operator.key.length,
                                            ),
                                          );
                                        },
                                      ),
                                    ),
                                  )
                                  .toList(),
                        ),
                        const SizedBox(height: 12),
                        FilledButton.icon(
                          onPressed: _solve,
                          icon: const Icon(Icons.arrow_forward_rounded),
                          label: const Text('Resolver paso a paso'),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 40),
                  Text(
                    'Herramientas',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Todo lo que necesitas para practicar y comprobar tus ejercicios.',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 32),
              sliver: SliverList.separated(
                itemCount: _tools.length,
                separatorBuilder: (_, _) => const SizedBox(height: 10),
                itemBuilder: (context, index) => _ToolTile(
                  tool: _tools[index],
                  onTap: index == 0
                      ? _solve
                      : index == 1
                      ? _openKarnaugh
                      : () => _comingSoon(_tools[index].title),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key, required this.solution});

  final BooleanSolution solution;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Solución',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
        surfaceTintColor: Colors.transparent,
      ),
      body: SafeArea(
        top: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
          children: [
            Text('Tu expresión', style: Theme.of(context).textTheme.bodyMedium),
            const SizedBox(height: 6),
            SelectableText(
              'f = ${solution.input}',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFFF5F5F5),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFF3B82F6).withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: const Text(
                      'Suma de productos mínima (SOP)',
                      style: TextStyle(
                        color: Color(0xFF2563EB),
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  SelectableText(
                    'f = ${solution.simplified}',
                    style: const TextStyle(
                      fontSize: 28,
                      height: 1.2,
                      fontWeight: FontWeight.w600,
                      letterSpacing: -0.5,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 36),
            Text(
              'Cómo llegamos al resultado',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 18),
            for (var i = 0; i < solution.steps.length; i++)
              _StepRow(number: i + 1, step: solution.steps[i]),
            const SizedBox(height: 24),
            Text(
              'Tabla de verdad',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            Container(
              decoration: BoxDecoration(
                color: const Color(0xFFF8F9FA),
                borderRadius: BorderRadius.circular(12),
              ),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: DataTable(
                  headingTextStyle: const TextStyle(
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF111111),
                  ),
                  dataTextStyle: const TextStyle(color: Color(0xFF374151)),
                  columns: [
                    for (final variable in solution.variables)
                      DataColumn(label: Text(variable)),
                    const DataColumn(label: Text('f')),
                  ],
                  rows: [
                    for (final row in solution.rows)
                      DataRow(
                        cells: [
                          for (final value in row.values)
                            DataCell(Text(value ? '1' : '0')),
                          DataCell(
                            Text(
                              row.output ? '1' : '0',
                              style: TextStyle(
                                fontWeight: FontWeight.w700,
                                color: row.output
                                    ? const Color(0xFF2563EB)
                                    : const Color(0xFF111111),
                              ),
                            ),
                          ),
                        ],
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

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

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Mapa de Karnaugh',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
        surfaceTintColor: Colors.transparent,
      ),
      body: SafeArea(
        top: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
          children: [
            Text('Tu expresión', style: Theme.of(context).textTheme.bodyMedium),
            const SizedBox(height: 6),
            SelectableText(
              'f = ${_solution.input}',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 16),
            SegmentedButton<BooleanForm>(
              segments: const [
                ButtonSegment(
                  value: BooleanForm.sop,
                  label: Text('SOP · unos'),
                ),
                ButtonSegment(
                  value: BooleanForm.pos,
                  label: Text('POS · ceros'),
                ),
              ],
              selected: {_solution.form},
              onSelectionChanged: (selection) => _recalculate(selection.single),
            ),
            const SizedBox(height: 24),
            Text('Orden Gray', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 6),
            Text(
              'Toca una celda para alternar 0, 1 y X (no importa). Los bordes opuestos también son vecinos.',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 18),
            Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 340),
                child: Column(
                  children: [
                    Text(
                      'Filas $rowVariables · Columnas $columnVariables',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    if (_solution.variables.length == 5) ...[
                      const SizedBox(height: 6),
                      const Row(
                        children: [
                          Icon(Icons.swap_horiz_rounded, size: 18),
                          SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              'Desliza para ver las 32 celdas',
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ],
                      ),
                    ],
                    const SizedBox(height: 8),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: SizedBox(
                        width: _solution.variables.length == 5 ? 418 : 340,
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
                    const SizedBox(height: 8),
                    Text(
                      'El mismo color en bordes opuestos indica que el grupo continúa al otro lado.',
                      style: Theme.of(context).textTheme.bodyMedium,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 32),
            Text(
              'Grupos mínimos de ${_solution.form == BooleanForm.sop ? 'unos' : 'ceros'}',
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
                  'No se requieren grupos. La función simplificada es ${_solution.simplified}.',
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
                  Text(
                    'Resultado',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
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
      hint: 'Cambiar a $nextValue',
      label:
          'Minterm $minterm, $assignment, valor ${value == 'X' ? 'X, no importa' : value}${groups.isEmpty ? '' : ', grupos ${groups.map((group) => group + 1).join(', ')}'}',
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

class _StepRow extends StatelessWidget {
  const _StepRow({required this.number, required this.step});

  final int number;
  final SolutionStep step;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 32,
            height: 32,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: const Color(0xFF111111),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              '$number',
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  step.title,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 3),
                Text(
                  step.detail,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Mark extends StatelessWidget {
  const _Mark();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 38,
      height: 38,
      decoration: BoxDecoration(
        color: const Color(0xFF111111),
        borderRadius: BorderRadius.circular(10),
      ),
      child: const Icon(Icons.schema_rounded, color: Colors.white, size: 21),
    );
  }
}

class _ToolTile extends StatelessWidget {
  const _ToolTile({required this.tool, required this.onTap});

  final _Tool tool;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: const Color(0xFFF5F5F5),
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: const Color(0xFF3B82F6).withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  tool.icon,
                  color: const Color(0xFF3B82F6),
                  size: 24,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      tool.title,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      tool.subtitle,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              if (tool.available)
                const Icon(
                  Icons.chevron_right_rounded,
                  color: Color(0xFF5F6670),
                )
              else
                const Text(
                  'Próximamente',
                  style: TextStyle(
                    color: Color(0xFF5F6670),
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Tool {
  const _Tool(this.title, this.subtitle, this.icon, {this.available = false});

  final String title;
  final String subtitle;
  final IconData icon;
  final bool available;
}
