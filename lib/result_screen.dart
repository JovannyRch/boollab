import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'boolean_solver.dart';
import 'circuit_screen.dart';
import 'laws.dart';
import 'localization.dart';
import 'sharing.dart';

/// Solución de una expresión: leyes paso a paso, formas mínimas, método
/// tabular, tabla de verdad y acceso al circuito.
class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key, required this.solution});

  final BooleanSolution solution;

  String _shareText(AppLocalizations l, LawSimplification laws, String pos) {
    final buffer = StringBuffer()
      ..writeln('f = ${laws.original}')
      ..writeln()
      ..writeln('${l.minimalSop}: f = ${solution.simplified}')
      ..writeln('${l.minimalPos}: f = $pos');
    if (laws.steps.isNotEmpty) {
      buffer
        ..writeln()
        ..writeln('${l.lawSimplification}:');
      for (var i = 0; i < laws.steps.length; i++) {
        final step = laws.steps[i];
        buffer
          ..writeln('${i + 1}. ${lawLabel(l, step.law)}')
          ..writeln('   ${step.before}  →  ${step.after}')
          ..writeln('   = ${step.result}');
      }
    }
    if (laws.verified) {
      buffer
        ..writeln()
        ..writeln('✓ ${l.verified(laws.result, laws.combinations)}');
    }
    buffer
      ..writeln()
      ..writeln('${l.truthTable}:')
      ..write(
        truthTableText(solution.variables, {
          'f': [for (final row in solution.rows) row.output],
        }),
      );
    return buffer.toString();
  }

  Future<Uint8List> _shareImage(
    AppLocalizations l,
    LawSimplification laws,
    String pos,
  ) => renderCard(
    lines: [
      CardLine(l.yourExpression, size: 13, muted: true),
      CardLine('f = ${laws.original}', size: 17, bold: true, gap: 2),
      CardLine(l.minimalSop, size: 13, muted: true, gap: 18),
      CardLine('f = ${solution.simplified}', size: 24, bold: true, gap: 2),
      CardLine(l.minimalPos, size: 13, muted: true, gap: 10),
      CardLine('f = $pos', size: 17, bold: true, gap: 2),
      if (laws.steps.isNotEmpty)
        CardLine(l.lawSimplification, size: 16, bold: true, gap: 22),
      for (var i = 0; i < laws.steps.length; i++) ...[
        CardLine('${i + 1}. ${lawLabel(l, laws.steps[i].law)}', bold: true),
        CardLine('= ${laws.steps[i].result}', muted: true, gap: 2),
      ],
      if (laws.verified)
        CardLine('✓ ${l.verified(laws.result, laws.combinations)}', gap: 16),
    ],
    footer: l.shareFooter,
  );

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l = context.l;
    final laws = LawSimplifier.simplify(solution.input);
    final pos = BooleanSolver.minimalExpression(
      variables: solution.variables,
      terms: [
        for (var i = 0; i < solution.rows.length; i++)
          if (!solution.rows[i].output) i,
      ],
      form: BooleanForm.pos,
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(
          l.solution,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
        surfaceTintColor: Colors.transparent,
        actions: [
          IconButton(
            tooltip: l.copyResult,
            icon: const Icon(Icons.copy_rounded),
            onPressed: () {
              Clipboard.setData(ClipboardData(text: solution.simplified));
              ScaffoldMessenger.of(context)
                ..hideCurrentSnackBar()
                ..showSnackBar(SnackBar(content: Text(l.resultCopied)));
            },
          ),
          IconButton(
            tooltip: l.share,
            icon: const Icon(Icons.share_rounded),
            onPressed: () => Sharing.show(
              context,
              text: () => _shareText(l, laws, pos),
              image: () => _shareImage(l, laws, pos),
              fileName: 'solucion.png',
            ),
          ),
        ],
      ),
      body: SafeArea(
        top: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
          children: [
            Text(l.yourExpression, style: theme.textTheme.bodyMedium),
            const SizedBox(height: 6),
            SelectableText(
              'f = ${laws.original}',
              style: theme.textTheme.titleMedium,
            ),
            const SizedBox(height: 24),
            _ResultCard(
              badge: l.minimalSop,
              expression: solution.simplified,
              secondaryLabel: l.minimalPos,
              secondary: pos,
            ),
            const SizedBox(height: 12),
            FilledButton.tonalIcon(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => CircuitScreen(source: solution.input),
                ),
              ),
              icon: const Icon(Icons.account_tree_outlined),
              label: Text(l.viewCircuit),
            ),
            const SizedBox(height: 36),
            Text(l.lawSimplification, style: theme.textTheme.titleLarge),
            const SizedBox(height: 6),
            Text(
              laws.steps.isEmpty ? l.lawsNone : l.lawsIntro,
              style: theme.textTheme.bodyMedium,
            ),
            const SizedBox(height: 18),
            for (var i = 0; i < laws.steps.length; i++)
              _LawRow(number: i + 1, step: laws.steps[i]),
            if (laws.verified)
              _Verified(combinations: laws.combinations, result: laws.result),
            const SizedBox(height: 16),
            Theme(
              data: theme.copyWith(dividerColor: Colors.transparent),
              child: ExpansionTile(
                tilePadding: EdgeInsets.zero,
                childrenPadding: const EdgeInsets.only(top: 8),
                title: Text(
                  l.tabularMethod,
                  style: theme.textTheme.titleMedium,
                ),
                subtitle: Text(
                  l.tabularIntro,
                  style: theme.textTheme.bodyMedium,
                ),
                children: [
                  for (var i = 0; i < solution.steps.length; i++)
                    _StepRow(
                      number: i + 1,
                      step: solution.steps[i],
                      form: solution.form,
                    ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Text(l.truthTable, style: theme.textTheme.titleLarge),
            const SizedBox(height: 12),
            TruthTableView(
              variables: solution.variables,
              columns: {
                'f': [for (final row in solution.rows) row.output],
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _ResultCard extends StatelessWidget {
  const _ResultCard({
    required this.badge,
    required this.expression,
    required this.secondaryLabel,
    required this.secondary,
  });

  final String badge;
  final String expression;
  final String secondaryLabel;
  final String secondary;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F5F5),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: const Color(0xFF3B82F6).withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(999),
            ),
            child: Text(
              badge,
              style: const TextStyle(
                color: Color(0xFF2563EB),
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(height: 14),
          SelectableText(
            'f = $expression',
            style: const TextStyle(
              fontSize: 28,
              height: 1.2,
              fontWeight: FontWeight.w600,
              letterSpacing: -0.5,
            ),
          ),
          const SizedBox(height: 16),
          const Divider(height: 1, color: Color(0xFFE5E7EB)),
          const SizedBox(height: 12),
          Text(
            secondaryLabel,
            style: const TextStyle(fontSize: 12, color: Color(0xFF6B7280)),
          ),
          const SizedBox(height: 4),
          SelectableText(
            'f = $secondary',
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}

class _NumberBadge extends StatelessWidget {
  const _NumberBadge(this.number);

  final int number;

  @override
  Widget build(BuildContext context) => Container(
    width: 32,
    height: 32,
    alignment: Alignment.center,
    decoration: BoxDecoration(
      color: const Color(0xFF111111),
      borderRadius: BorderRadius.circular(8),
    ),
    child: Text(
      '$number',
      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
    ),
  );
}

class _LawRow extends StatelessWidget {
  const _LawRow({required this.number, required this.step});

  final int number;
  final LawStep step;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _NumberBadge(number),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  lawLabel(context.l, step.law),
                  style: theme.textTheme.titleMedium,
                ),
                const SizedBox(height: 4),
                Text(
                  '${step.before}  →  ${step.after}',
                  style: theme.textTheme.bodyMedium,
                ),
                const SizedBox(height: 4),
                SelectableText(
                  ltrMath('= ${step.result}'),
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF111111),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Verified extends StatelessWidget {
  const _Verified({required this.combinations, required this.result});

  final int combinations;
  final String result;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFECFDF5),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          const Icon(Icons.verified_rounded, color: Color(0xFF059669)),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              context.l.verified(result, combinations),
              style: const TextStyle(color: Color(0xFF065F46), height: 1.4),
            ),
          ),
        ],
      ),
    );
  }
}

class _StepRow extends StatelessWidget {
  const _StepRow({
    required this.number,
    required this.step,
    required this.form,
  });

  final int number;
  final SolutionStep step;
  final BooleanForm form;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _NumberBadge(number),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  stepTitle(context.l, step),
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 3),
                Text(
                  stepDetail(context.l, step, form),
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

/// Tabla de verdad con una o varias columnas de salida.
class TruthTableView extends StatelessWidget {
  const TruthTableView({
    super.key,
    required this.variables,
    required this.columns,
    this.onTapOutput,
    this.highlightDifferences = false,
  });

  final List<String> variables;

  /// Nombre de cada salida y sus valores por fila.
  final Map<String, List<bool?>> columns;

  /// Si se indica, tocar una salida la alterna (fila, nombre de columna).
  final void Function(int row, String column)? onTapOutput;

  /// Resalta las filas donde las salidas no coinciden.
  final bool highlightDifferences;

  @override
  Widget build(BuildContext context) {
    final rows = 1 << variables.length;
    bool differs(int row) {
      final values = columns.values.map((c) => c[row]).toSet();
      return values.length > 1;
    }

    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF8F9FA),
        borderRadius: BorderRadius.circular(12),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Directionality(
          // Tablas y mapas siempre de izquierda a derecha, también en hebreo.
          textDirection: TextDirection.ltr,
          child: DataTable(
            columnSpacing: 22,
            headingRowHeight: 42,
            dataRowMinHeight: 36,
            dataRowMaxHeight: 40,
            headingTextStyle: const TextStyle(
              fontWeight: FontWeight.w600,
              color: Color(0xFF111111),
            ),
            dataTextStyle: const TextStyle(color: Color(0xFF374151)),
            columns: [
              const DataColumn(label: Text('#')),
              for (final variable in variables)
                DataColumn(label: Text(variable)),
              for (final name in columns.keys) DataColumn(label: Text(name)),
            ],
            rows: [
              for (var row = 0; row < rows; row++)
                DataRow(
                  color: highlightDifferences && differs(row)
                      ? const WidgetStatePropertyAll(Color(0xFFFEF2F2))
                      : null,
                  cells: [
                    DataCell(
                      Text(
                        '$row',
                        style: const TextStyle(color: Color(0xFF9CA3AF)),
                      ),
                    ),
                    for (var i = 0; i < variables.length; i++)
                      DataCell(
                        Text(
                          row & (1 << (variables.length - i - 1)) != 0
                              ? '1'
                              : '0',
                        ),
                      ),
                    for (final entry in columns.entries)
                      DataCell(
                        Text(
                          switch (entry.value[row]) {
                            true => '1',
                            false => '0',
                            null => 'X',
                          },
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            color: entry.value[row] == true
                                ? const Color(0xFF2563EB)
                                : const Color(0xFF111111),
                          ),
                        ),
                        onTap: onTapOutput == null
                            ? null
                            : () => onTapOutput!(row, entry.key),
                      ),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}
