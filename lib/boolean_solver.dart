enum BooleanForm { sop, pos }

class BooleanSolution {
  const BooleanSolution({
    required this.input,
    required this.simplified,
    required this.variables,
    required this.rows,
    required this.steps,
    required this.groups,
    required this.dontCares,
    required this.form,
  });

  final String input;
  final String simplified;
  final List<String> variables;
  final List<TruthRow> rows;
  final List<SolutionStep> steps;
  final List<BooleanGroup> groups;
  final List<int> dontCares;
  final BooleanForm form;
}

class TruthRow {
  const TruthRow(this.values, this.output);

  final List<bool> values;
  final bool output;
}

class SolutionStep {
  const SolutionStep(this.title, this.detail);

  final String title;
  final String detail;
}

class BooleanGroup {
  const BooleanGroup(this.expression, this.minterms);

  final String expression;
  final List<int> minterms;
}

class BooleanSolver {
  static BooleanSolution solve(String source) {
    final input = source.replaceAll(RegExp(r'\s+'), '').toUpperCase();
    if (input.isEmpty) throw const FormatException('Escribe una expresión.');

    final parser = _Parser(input);
    final expression = parser.parse();
    final variables = expression.variables.toList()..sort();
    if (variables.length > 5) {
      throw const FormatException('Esta versión admite hasta 5 variables.');
    }

    final rows = <TruthRow>[];
    final minterms = <int>[];
    final combinations = 1 << variables.length;
    for (var index = 0; index < combinations; index++) {
      final values = [
        for (var bit = variables.length - 1; bit >= 0; bit--)
          index & (1 << bit) != 0,
      ];
      final environment = {
        for (var i = 0; i < variables.length; i++) variables[i]: values[i],
      };
      final output = expression.evaluate(environment);
      rows.add(TruthRow(values, output));
      if (output) minterms.add(index);
    }

    return _buildSolution(
      input,
      variables,
      rows,
      minterms,
      const [],
      BooleanForm.sop,
    );
  }

  static BooleanSolution fromMinterms({
    required List<String> variables,
    required List<int> minterms,
    List<int> dontCares = const [],
  }) => fromTerms(
    variables: variables,
    terms: minterms,
    dontCares: dontCares,
    form: BooleanForm.sop,
  );

  static BooleanSolution fromTerms({
    required List<String> variables,
    required List<int> terms,
    required BooleanForm form,
    List<int> dontCares = const [],
  }) {
    final normalizedVariables = variables
        .map((variable) => variable.trim().toUpperCase())
        .toList();
    if (normalizedVariables.length < 2 ||
        normalizedVariables.length > 5 ||
        normalizedVariables.any(
          (variable) =>
              variable.length != 1 || !RegExp(r'[A-Z]').hasMatch(variable),
        ) ||
        normalizedVariables.toSet().length != normalizedVariables.length) {
      throw const FormatException('Usa entre 2 y 5 variables distintas.');
    }

    final combinations = 1 << normalizedVariables.length;
    final targets = terms.toSet().toList()..sort();
    final ignored = dontCares.toSet().toList()..sort();
    if (targets.length != terms.length ||
        ignored.length != dontCares.length ||
        [
          ...targets,
          ...ignored,
        ].any((value) => value < 0 || value >= combinations) ||
        targets.any(ignored.contains)) {
      throw const FormatException(
        'Los minterms deben ser válidos y no repetirse.',
      );
    }

    final rows = [
      for (var index = 0; index < combinations; index++)
        TruthRow(
          [
            for (var bit = normalizedVariables.length - 1; bit >= 0; bit--)
              index & (1 << bit) != 0,
          ],
          form == BooleanForm.sop
              ? targets.contains(index)
              : !targets.contains(index),
        ),
    ];
    final input =
        '${form == BooleanForm.sop ? 'Σm' : 'ΠM'}(${targets.join(', ')})${ignored.isEmpty ? '' : ' + X(${ignored.join(', ')})'}';
    return _buildSolution(
      input,
      normalizedVariables,
      rows,
      targets,
      ignored,
      form,
    );
  }

  static BooleanSolution _buildSolution(
    String input,
    List<String> variables,
    List<TruthRow> rows,
    List<int> terms,
    List<int> dontCares,
    BooleanForm form,
  ) {
    final combinations = 1 << variables.length;
    final minimized = _minimize(terms, variables, dontCares, form);
    final canonical = terms.isEmpty
        ? form == BooleanForm.sop
              ? '0'
              : '1'
        : terms.length == combinations
        ? form == BooleanForm.sop
              ? '1'
              : '0'
        : terms
              .map(
                (term) => form == BooleanForm.sop
                    ? _formatMinterm(term, variables)
                    : _format(
                        term.toRadixString(2).padLeft(variables.length, '0'),
                        variables,
                        form,
                      ),
              )
              .join(form == BooleanForm.sop ? ' + ' : ' · ');
    final steps = <SolutionStep>[
      SolutionStep('Expresión original', 'f = $input'),
      SolutionStep(
        'Evaluar combinaciones',
        'La tabla prueba $combinations combinaciones y conserva las filas cuya salida es ${form == BooleanForm.sop ? 1 : 0}.',
      ),
      SolutionStep('Construir la forma canónica', 'f = $canonical'),
      for (var i = 0; i < minimized.implicants.length; i++)
        if (variables.isNotEmpty)
          SolutionStep(
            'Simplificar el grupo ${i + 1}',
            form == BooleanForm.sop
                ? _explainGroup(minimized.implicants[i], terms, variables)
                : 'El grupo elimina las variables que cambian y conserva ${_format(minimized.implicants[i], variables, form)}.',
          ),
      SolutionStep(
        'Resultado mínimo',
        'f = ${minimized.expression}\nNo quedan grupos redundantes.',
      ),
    ];

    return BooleanSolution(
      input: input,
      simplified: minimized.expression,
      variables: variables,
      rows: rows,
      steps: steps,
      groups: [
        for (final pattern in minimized.implicants)
          BooleanGroup(_format(pattern, variables, form), [
            for (final minterm in {...terms, ...dontCares})
              if (_covers(pattern, minterm, variables.length)) minterm,
          ]),
      ],
      dontCares: List.unmodifiable(dontCares),
      form: form,
    );
  }

  static _Minimized _minimize(
    List<int> terms,
    List<String> variables,
    List<int> dontCares,
    BooleanForm form,
  ) {
    final empty = form == BooleanForm.sop ? '0' : '1';
    final full = form == BooleanForm.sop ? '1' : '0';
    if (terms.isEmpty) return _Minimized(empty, const []);
    if (terms.length + dontCares.length == 1 << variables.length) {
      return _Minimized(full, const []);
    }

    final sourceTerms = {...terms, ...dontCares}.toList()..sort();
    var current = [
      for (final minterm in sourceTerms)
        _Implicant(minterm.toRadixString(2).padLeft(variables.length, '0'), {
          minterm,
        }),
    ];
    final primes = <String, _Implicant>{};

    while (current.isNotEmpty) {
      final used = <String>{};
      final next = <String, _Implicant>{};
      for (var i = 0; i < current.length; i++) {
        for (var j = i + 1; j < current.length; j++) {
          final pattern = _combine(current[i].pattern, current[j].pattern);
          if (pattern == null) continue;
          used.add(current[i].pattern);
          used.add(current[j].pattern);
          next.update(
            pattern,
            (value) => _Implicant(pattern, {
              ...value.minterms,
              ...current[i].minterms,
              ...current[j].minterms,
            }),
            ifAbsent: () => _Implicant(pattern, {
              ...current[i].minterms,
              ...current[j].minterms,
            }),
          );
        }
      }
      for (final implicant in current) {
        if (!used.contains(implicant.pattern)) {
          primes[implicant.pattern] = implicant;
        }
      }
      current = next.values.toList();
    }

    final candidates = primes.values
        .where((item) => item.minterms.any(terms.contains))
        .toList();
    final essentialIndexes = <int>{};
    for (final term in terms) {
      final owners = [
        for (var i = 0; i < candidates.length; i++)
          if (candidates[i].minterms.contains(term)) i,
      ];
      if (owners.length == 1) essentialIndexes.add(owners.single);
    }
    final essential = [for (final index in essentialIndexes) candidates[index]];
    final baseCovered = essential.expand((item) => item.minterms).toSet();
    final remaining = [
      for (var i = 0; i < candidates.length; i++)
        if (!essentialIndexes.contains(i) &&
            candidates[i].minterms.any(
              (term) => terms.contains(term) && !baseCovered.contains(term),
            ))
          candidates[i],
    ];
    final bestSets = <List<_Implicant>>[];
    var bestTerms = 1 << 30;
    var bestLiterals = 1 << 30;

    void search(int at, List<_Implicant> picked, Set<int> covered) {
      final selected = [...essential, ...picked];
      if (selected.length > bestTerms) return;
      if (covered.containsAll(terms)) {
        final literals = selected.fold<int>(
          0,
          (sum, item) => sum + item.pattern.replaceAll('-', '').length,
        );
        if (selected.length < bestTerms ||
            selected.length == bestTerms && literals < bestLiterals) {
          bestSets
            ..clear()
            ..add(selected);
          bestTerms = selected.length;
          bestLiterals = literals;
        } else if (selected.length == bestTerms && literals == bestLiterals) {
          bestSets.add(selected);
        }
        return;
      }
      if (at == remaining.length) return;
      search(at + 1, picked, covered);
      search(
        at + 1,
        [...picked, remaining[at]],
        {...covered, ...remaining[at].minterms},
      );
    }

    search(0, const [], baseCovered);

    bestSets.sort(
      (first, second) => _compareVisual(
        first.map((item) => item.pattern).toList(),
        second.map((item) => item.pattern).toList(),
        variables.length,
        terms,
        dontCares,
      ),
    );
    final patterns = bestSets.first.map((item) => item.pattern).toList()
      ..sort(_comparePattern);
    return _Minimized(
      patterns
          .map((pattern) => _format(pattern, variables, form))
          .join(form == BooleanForm.sop ? ' + ' : ' · '),
      patterns,
    );
  }

  static int _compareVisual(
    List<String> first,
    List<String> second,
    int width,
    List<int> terms,
    List<int> dontCares,
  ) {
    final firstScore = _visualScore(first, width, terms, dontCares);
    final secondScore = _visualScore(second, width, terms, dontCares);
    final wrap = firstScore.wrapPenalty.compareTo(secondScore.wrapPenalty);
    if (wrap != 0) return wrap;
    final area = secondScore.areaScore.compareTo(firstScore.areaScore);
    if (area != 0) return area;
    final normalizedFirst = [...first]..sort(_comparePattern);
    final normalizedSecond = [...second]..sort(_comparePattern);
    return normalizedFirst.join('|').compareTo(normalizedSecond.join('|'));
  }

  static int _comparePattern(String first, String second) {
    final literals = first
        .replaceAll('-', '')
        .length
        .compareTo(second.replaceAll('-', '').length);
    return literals != 0 ? literals : first.compareTo(second);
  }

  static ({int wrapPenalty, int areaScore}) _visualScore(
    List<String> patterns,
    int width,
    List<int> terms,
    List<int> dontCares,
  ) {
    final rowBits = width >= 4 ? 2 : 1;
    final columnBits = width - rowBits;
    final rowCodes = _grayCodes(rowBits);
    final columnCodes = _grayCodes(columnBits);
    final available = {...terms, ...dontCares};
    var wrapPenalty = 0;
    var areaScore = 0;
    for (final pattern in patterns) {
      final cells = [
        for (final term in available)
          if (_covers(pattern, term, width))
            term.toRadixString(2).padLeft(width, '0'),
      ];
      final rows = cells
          .map((bits) => rowCodes.indexOf(bits.substring(columnBits)))
          .toSet();
      final columns = cells
          .map((bits) => columnCodes.indexOf(bits.substring(0, columnBits)))
          .toSet();
      if (rows.contains(0) && rows.contains(rowCodes.length - 1)) {
        wrapPenalty++;
      }
      if (columns.contains(0) && columns.contains(columnCodes.length - 1)) {
        wrapPenalty++;
      }
      areaScore += cells.length * cells.length;
    }
    return (wrapPenalty: wrapPenalty, areaScore: areaScore);
  }

  static List<String> _grayCodes(int width) => [
    for (var i = 0; i < 1 << width; i++)
      (i ^ (i >> 1)).toRadixString(2).padLeft(width, '0'),
  ];

  static String? _combine(String first, String second) {
    var differences = 0;
    final result = StringBuffer();
    for (var i = 0; i < first.length; i++) {
      if (first[i] == second[i]) {
        result.write(first[i]);
      } else {
        if (first[i] == '-' || second[i] == '-' || ++differences > 1) {
          return null;
        }
        result.write('-');
      }
    }
    return differences == 1 ? result.toString() : null;
  }

  static String _format(
    String pattern,
    List<String> variables, [
    BooleanForm form = BooleanForm.sop,
  ]) {
    if (pattern.split('').every((bit) => bit == '-')) {
      return form == BooleanForm.sop ? '1' : '0';
    }
    final literals = [
      for (var i = 0; i < pattern.length; i++)
        if (pattern[i] != '-')
          '${pattern[i] == (form == BooleanForm.sop ? '0' : '1') ? '¬' : ''}${variables[i]}',
    ];
    return form == BooleanForm.sop
        ? literals.join('·')
        : '(${literals.join(' + ')})';
  }

  static String _formatMinterm(int minterm, List<String> variables) {
    return [
      for (var i = 0; i < variables.length; i++)
        '${minterm & (1 << (variables.length - i - 1)) == 0 ? '¬' : ''}${variables[i]}',
    ].join('·');
  }

  static String _explainGroup(
    String pattern,
    List<int> minterms,
    List<String> variables,
  ) {
    final covered = minterms
        .where((minterm) => _covers(pattern, minterm, variables.length))
        .map((minterm) => _formatMinterm(minterm, variables))
        .toList();
    final changing = [
      for (var i = 0; i < pattern.length; i++)
        if (pattern[i] == '-') variables[i],
    ];
    final reduced = _format(pattern, variables);

    if (changing.length == 1 && covered.length == 2) {
      final variable = changing.single;
      if (reduced == '1') {
        return '${covered.join(' + ')}\n= ¬$variable + $variable\n= 1  — Complemento';
      }
      return '${covered.join(' + ')}\n'
          '= $reduced·(¬$variable + $variable)  — Distributiva\n'
          '= $reduced·1  — Complemento\n'
          '= $reduced  — Identidad';
    }
    if (changing.isEmpty) {
      return '${covered.single}\nNo admite otra combinación.';
    }
    return '${covered.join(' + ')}\n'
        '= $reduced  — ${changing.join(', ')} cambian y se eliminan por complemento';
  }

  static bool _covers(String pattern, int minterm, int width) {
    final bits = minterm.toRadixString(2).padLeft(width, '0');
    return [
      for (var i = 0; i < pattern.length; i++)
        pattern[i] == '-' || pattern[i] == bits[i],
    ].every((matches) => matches);
  }
}

class _Parser {
  _Parser(this.source);

  final String source;
  var position = 0;

  _Expression parse() {
    final expression = _parseOr();
    if (position != source.length) {
      throw FormatException('Símbolo inesperado: ${source[position]}.');
    }
    return expression;
  }

  _Expression _parseOr() {
    var left = _parseXor();
    while (_take('+') || _take('|')) {
      left = _Binary(left, _parseXor(), (a, b) => a || b);
    }
    return left;
  }

  _Expression _parseXor() {
    var left = _parseAnd();
    while (_take('⊕') || _take('^')) {
      left = _Binary(left, _parseAnd(), (a, b) => a != b);
    }
    return left;
  }

  _Expression _parseAnd() {
    var left = _parseUnary();
    while (true) {
      if (_take('·') || _take('&') || _take('*')) {
        left = _Binary(left, _parseUnary(), (a, b) => a && b);
      } else if (_startsUnary) {
        left = _Binary(left, _parseUnary(), (a, b) => a && b);
      } else {
        return left;
      }
    }
  }

  _Expression _parseUnary() {
    if (_take('¬') || _take('!')) return _Not(_parseUnary());
    var expression = _parsePrimary();
    while (_take("'")) {
      expression = _Not(expression);
    }
    return expression;
  }

  _Expression _parsePrimary() {
    if (_take('(')) {
      final expression = _parseOr();
      if (!_take(')')) {
        throw const FormatException('Falta cerrar un paréntesis.');
      }
      return expression;
    }
    if (position >= source.length) {
      throw const FormatException('La expresión está incompleta.');
    }
    final token = source[position++];
    if (RegExp(r'[A-Z]').hasMatch(token)) return _Variable(token);
    if (token == '0' || token == '1') return _Constant(token == '1');
    throw FormatException('Símbolo no válido: $token.');
  }

  bool get _startsUnary {
    if (position >= source.length) return false;
    return RegExp(r"[A-Z01(¬!]").hasMatch(source[position]);
  }

  bool _take(String token) {
    if (position >= source.length || source[position] != token) return false;
    position++;
    return true;
  }
}

abstract class _Expression {
  bool evaluate(Map<String, bool> values);
  Set<String> get variables;
}

class _Variable implements _Expression {
  const _Variable(this.name);

  final String name;

  @override
  bool evaluate(Map<String, bool> values) => values[name]!;

  @override
  Set<String> get variables => {name};
}

class _Constant implements _Expression {
  const _Constant(this.value);

  final bool value;

  @override
  bool evaluate(Map<String, bool> values) => value;

  @override
  Set<String> get variables => {};
}

class _Not implements _Expression {
  const _Not(this.child);

  final _Expression child;

  @override
  bool evaluate(Map<String, bool> values) => !child.evaluate(values);

  @override
  Set<String> get variables => child.variables;
}

class _Binary implements _Expression {
  const _Binary(this.left, this.right, this.operation);

  final _Expression left;
  final _Expression right;
  final bool Function(bool, bool) operation;

  @override
  bool evaluate(Map<String, bool> values) =>
      operation(left.evaluate(values), right.evaluate(values));

  @override
  Set<String> get variables => {...left.variables, ...right.variables};
}

class _Implicant {
  const _Implicant(this.pattern, this.minterms);

  final String pattern;
  final Set<int> minterms;
}

class _Minimized {
  const _Minimized(this.expression, this.implicants);

  final String expression;
  final List<String> implicants;
}
