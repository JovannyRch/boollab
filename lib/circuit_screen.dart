import 'package:flutter/material.dart';

import 'boolean_solver.dart';
import 'circuit.dart';
import 'circuit_view.dart';
import 'expr.dart';
import 'ads.dart';
import 'localization.dart';
import 'sharing.dart';
import 'simulator_screen.dart';

/// Genera el circuito de una expresión y lo simula con interruptores.
class CircuitScreen extends StatefulWidget {
  const CircuitScreen({super.key, required this.source});

  final String source;

  @override
  State<CircuitScreen> createState() => _CircuitScreenState();
}

class _CircuitScreenState extends State<CircuitScreen> {
  late final Expr _original;
  late final List<String> _variables;
  late final Expr _sop;
  late final Expr _pos;
  CircuitKind _kind = CircuitKind.common;
  bool _simplified = true;
  late Map<String, bool> _inputs;
  late CircuitLayout _layout;

  @override
  void initState() {
    super.initState();
    _original = parseExpr(widget.source);
    _variables = _original.vars.toList()..sort();
    final outputs = truthVector(_original, _variables);
    _sop = parseExpr(
      BooleanSolver.minimalExpression(
        variables: _variables,
        terms: [
          for (var i = 0; i < outputs.length; i++)
            if (outputs[i]) i,
        ],
        form: BooleanForm.sop,
      ),
    );
    _pos = parseExpr(
      BooleanSolver.minimalExpression(
        variables: _variables,
        terms: [
          for (var i = 0; i < outputs.length; i++)
            if (!outputs[i]) i,
        ],
        form: BooleanForm.pos,
      ),
    );
    _inputs = {for (final name in _variables) name: false};
    _rebuild();
  }

  Expr get _source => switch (_kind) {
    CircuitKind.common => _simplified ? _sop : _original,
    CircuitKind.nandOnly => _sop,
    CircuitKind.norOnly => _pos,
  };

  void _rebuild() {
    final circuit = switch (_kind) {
      CircuitKind.common => Circuit.common(_source, _variables),
      CircuitKind.nandOnly => Circuit.nandOnly(_source, _variables),
      CircuitKind.norOnly => Circuit.norOnly(_source, _variables),
    };
    _layout = CircuitLayout(circuit);
  }

  String _kindName(AppLocalizations l) => switch (_kind) {
    CircuitKind.common => l.circuitCommon,
    CircuitKind.nandOnly => l.circuitNandOnly,
    CircuitKind.norOnly => l.circuitNorOnly,
  };

  void _toggle(String name) =>
      setState(() => _inputs[name] = !(_inputs[name] ?? false));

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final circuit = _layout.circuit;
    final values = circuit.simulate(_inputs);
    final output = values[circuit.output.id];
    final l = context.l;
    final description = switch (_kind) {
      CircuitKind.common =>
        _simplified
            ? l.circuitCommonSimplifiedDesc
            : l.circuitCommonOriginalDesc,
      CircuitKind.nandOnly => l.circuitNandDesc,
      CircuitKind.norOnly => l.circuitNorDesc,
    };
    final cost =
        '${l.statGates}: ${circuit.gateCount} · ${l.statInputs}: ${circuit.gateInputs}';

    return Scaffold(
      bottomNavigationBar: const AdBanner(),
      appBar: AppBar(
        title: Text(
          l.logicCircuit,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
        surfaceTintColor: Colors.transparent,
        actions: [
          IconButton(
            tooltip: l.share,
            icon: const Icon(Icons.share_rounded),
            onPressed: () => Sharing.show(
              context,
              text: () => [
                '${l.logicCircuit} · ${_kindName(l)}',
                'f = ${show(_source)}',
                cost,
              ].join('\n'),
              image: () => renderCard(
                lines: [
                  CardLine(
                    '${l.logicCircuit} · ${_kindName(l)}',
                    size: 13,
                    muted: true,
                  ),
                  CardLine(
                    'f = ${show(_source)}',
                    size: 18,
                    bold: true,
                    gap: 2,
                  ),
                  CardLine(cost, size: 13, muted: true),
                ],
                contentSize: _layout.size,
                content: (canvas, size) =>
                    CircuitPainter(_layout, values).paint(canvas, size),
                footer: l.shareFooter,
              ),
              fileName: 'circuito.png',
            ),
          ),
        ],
      ),
      body: SafeArea(
        top: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
          children: [
            SegmentedButton<CircuitKind>(
              showSelectedIcon: false,
              segments: [
                ButtonSegment(
                  value: CircuitKind.common,
                  label: Text(l.circuitCommon),
                ),
                ButtonSegment(
                  value: CircuitKind.nandOnly,
                  label: Text(l.circuitNandOnly),
                ),
                ButtonSegment(
                  value: CircuitKind.norOnly,
                  label: Text(l.circuitNorOnly),
                ),
              ],
              selected: {_kind},
              onSelectionChanged: (selection) => setState(() {
                _kind = selection.single;
                _rebuild();
              }),
            ),
            const SizedBox(height: 12),
            if (_kind == CircuitKind.common)
              Wrap(
                spacing: 8,
                children: [
                  ChoiceChip(
                    label: Text(l.circuitSimplified),
                    selected: _simplified,
                    onSelected: (_) => setState(() {
                      _simplified = true;
                      _rebuild();
                    }),
                  ),
                  ChoiceChip(
                    label: Text(l.circuitOriginal),
                    selected: !_simplified,
                    onSelected: (_) => setState(() {
                      _simplified = false;
                      _rebuild();
                    }),
                  ),
                ],
              ),
            const SizedBox(height: 12),
            SelectableText(
              'f = ${show(_source)}',
              style: theme.textTheme.titleMedium,
            ),
            const SizedBox(height: 4),
            Text(description, style: theme.textTheme.bodyMedium),
            const SizedBox(height: 16),
            LayoutBuilder(
              builder: (context, constraints) => Container(
                height: CircuitCanvas.heightFor(_layout, constraints.maxWidth),
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  color: const Color(0xFFF8F9FA),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFFE5E7EB)),
                ),
                child: CircuitCanvas(
                  key: ValueKey(_layout),
                  layout: _layout,
                  values: values,
                  onToggle: _toggle,
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              l.circuitZoomHint,
              style: theme.textTheme.bodySmall?.copyWith(
                color: const Color(0xFF6B7280),
              ),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                _Stat(label: l.statGates, value: '${circuit.gateCount}'),
                const SizedBox(width: 10),
                _Stat(label: l.statInputs, value: '${circuit.gateInputs}'),
                const SizedBox(width: 10),
                _Stat(
                  label: l.statOutput,
                  value: output ? '1' : '0',
                  on: output,
                ),
              ],
            ),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => SimulatorScreen(
                    circuit: circuit,
                    positions: _layout.gatePositions,
                  ),
                ),
              ),
              icon: const Icon(Icons.developer_board_outlined),
              label: Text(l.editInSimulator),
            ),
            const SizedBox(height: 20),
            Text(l.inputs, style: theme.textTheme.titleMedium),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final name in _variables)
                  FilterChip(
                    label: Text('$name = ${_inputs[name]! ? 1 : 0}'),
                    selected: _inputs[name]!,
                    onSelected: (_) => _toggle(name),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({required this.label, required this.value, this.on = false});

  final String label;
  final String value;
  final bool on;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: on ? const Color(0xFFD1FAE5) : const Color(0xFFF5F5F5),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              value,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
            ),
            Text(
              label,
              style: const TextStyle(fontSize: 12, color: Color(0xFF6B7280)),
            ),
          ],
        ),
      ),
    );
  }
}
