import 'package:flutter/material.dart';

import 'boolean_solver.dart';
import 'circuit.dart';
import 'circuit_view.dart';
import 'expr.dart';
import 'ads.dart';
import 'localization.dart';
import 'result_screen.dart';

class _GateInfo {
  const _GateInfo(this.name, this.type, this.expression, this.description);

  final String name;
  final GateType type;
  final String expression;
  final String Function(AppLocalizations l) description;
}

class _Law {
  const _Law(this.name, this.forms, this.example);

  final String Function(AppLocalizations l) name;
  final List<String> forms;

  /// Expresión que se puede resolver para ver la ley aplicada.
  final String example;
}

final _gates = [
  _GateInfo('NOT', GateType.not, '¬A', (l) => l.gateNotDesc),
  _GateInfo('AND', GateType.and, 'A·B', (l) => l.gateAndDesc),
  _GateInfo('OR', GateType.or, 'A + B', (l) => l.gateOrDesc),
  _GateInfo('XOR', GateType.xor, 'A ⊕ B', (l) => l.gateXorDesc),
  _GateInfo('NAND', GateType.nand, '¬(A·B)', (l) => l.gateNandDesc),
  _GateInfo('NOR', GateType.nor, '¬(A + B)', (l) => l.gateNorDesc),
  _GateInfo('XNOR', GateType.xnor, '¬(A ⊕ B)', (l) => l.gateXnorDesc),
];

final _laws = [
  _Law((l) => l.lawIdentity, ['A·1 = A', 'A + 0 = A'], 'A·1 + 0'),
  _Law((l) => l.lawAnnulment, ['A·0 = 0', 'A + 1 = 1'], 'A·0 + B·1'),
  _Law((l) => l.lawIdempotence, ['A·A = A', 'A + A = A'], 'A·A + A'),
  _Law((l) => l.lawComplement, ['A·¬A = 0', 'A + ¬A = 1'], 'A·¬A + B'),
  _Law((l) => l.lawDoubleNegation, ['¬¬A = A'], '¬¬A·B'),
  _Law((l) => l.lawCommutative, ['A·B = B·A', 'A + B = B + A'], 'B·A + A·B'),
  _Law((l) => l.lawAssociative, [
    '(A·B)·C = A·(B·C)',
    '(A + B) + C = A + (B + C)',
  ], '(A·B)·C + A·(B·C)'),
  _Law((l) => l.lawDistributive, [
    'A·(B + C) = A·B + A·C',
    'A + B·C = (A + B)·(A + C)',
  ], '(A + B)·(A + ¬B)'),
  _Law((l) => l.lawAbsorption, ['A + A·B = A', 'A·(A + B) = A'], 'A + A·B'),
  _Law((l) => l.lawSimplification, [
    'A + ¬A·B = A + B',
    'A·(¬A + B) = A·B',
  ], 'A + ¬A·B'),
  _Law((l) => l.lawDeMorgan, [
    '¬(A·B) = ¬A + ¬B',
    '¬(A + B) = ¬A·¬B',
  ], '¬(¬A + ¬B)'),
  _Law((l) => l.lawConsensus, [
    'A·B + ¬A·C + B·C = A·B + ¬A·C',
  ], 'A·B + ¬A·C + B·C'),
];

class LearnScreen extends StatelessWidget {
  const LearnScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l = context.l;
    return Scaffold(
      bottomNavigationBar: const AdBanner(),
      appBar: AppBar(
        title: Text(
          l.learn,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
        surfaceTintColor: Colors.transparent,
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
        children: [
          Text(l.logicGates, style: theme.textTheme.titleLarge),
          const SizedBox(height: 6),
          Text(l.gatesHint, style: theme.textTheme.bodyMedium),
          const SizedBox(height: 14),
          for (final gate in _gates) _GateTile(gate: gate),
          const SizedBox(height: 28),
          Text(l.booleanLaws, style: theme.textTheme.titleLarge),
          const SizedBox(height: 6),
          Text(l.lawsHint, style: theme.textTheme.bodyMedium),
          const SizedBox(height: 14),
          for (final law in _laws) _LawTile(law: law),
          const SizedBox(height: 28),
          Text(l.notation, style: theme.textTheme.titleLarge),
          const SizedBox(height: 10),
          const _NotationTable(),
        ],
      ),
    );
  }
}

class _GateTile extends StatelessWidget {
  const _GateTile({required this.gate});

  final _GateInfo gate;

  @override
  Widget build(BuildContext context) {
    final expression = parseExpr(gate.expression);
    final variables = expression.vars.toList()..sort();
    final circuit = Circuit.single(gate.type);
    final layout = CircuitLayout(circuit);
    final outputs = truthVector(expression, variables);

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F5F5),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          shape: const RoundedRectangleBorder(),
          title: Text(
            gate.name,
            style: const TextStyle(fontWeight: FontWeight.w700),
          ),
          subtitle: Text(
            'f = ${gate.expression}  ·  ${gate.description(context.l)}',
          ),
          childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          children: [
            SizedBox(
              height: 120,
              child: FittedBox(
                child: CustomPaint(
                  size: layout.size,
                  painter: CircuitPainter(
                    layout,
                    List.filled(circuit.gates.length, false),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),
            TruthTableView(variables: variables, columns: {'f': outputs}),
          ],
        ),
      ),
    );
  }
}

class _LawTile extends StatelessWidget {
  const _LawTile({required this.law});

  final _Law law;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.fromLTRB(16, 14, 8, 14),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F5F5),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  law.name(context.l),
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                for (final form in law.forms)
                  Text(
                    form,
                    style: const TextStyle(
                      fontSize: 15,
                      color: Color(0xFF374151),
                    ),
                  ),
              ],
            ),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) =>
                    ResultScreen(solution: BooleanSolver.solve(law.example)),
              ),
            ),
            child: Text(context.l.tryIt),
          ),
        ],
      ),
    );
  }
}

class _NotationTable extends StatelessWidget {
  const _NotationTable();

  static const _rows = [
    ('NOT', "¬A   !A   ~A   A'"),
    ('AND', 'A·B   AB   A*B   A&B   A.B   A∧B'),
    ('OR', 'A + B   A|B   A∨B'),
    ('XOR', 'A ⊕ B   A^B'),
    ('', '0   1'),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF8F9FA),
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Column(
        children: [
          for (final (name, forms) in _rows)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 96,
                    child: Text(
                      name.isEmpty ? context.l.constants : name,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ),
                  Expanded(child: Text(forms)),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
