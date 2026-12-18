import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'localization.dart';
import 'number_base.dart';
import 'sharing.dart';

class BaseCalculatorScreen extends StatelessWidget {
  const BaseCalculatorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            context.l.numberSystems,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
          surfaceTintColor: Colors.transparent,
          bottom: TabBar(
            tabs: [
              Tab(text: context.l.tabConvert),
              Tab(text: context.l.tabOperate),
            ],
          ),
        ),
        body: const TabBarView(children: [_ConvertTab(), _OperateTab()]),
      ),
    );
  }
}

Widget _baseSelector(NumberBase selected, ValueChanged<NumberBase> onChanged) =>
    SegmentedButton<NumberBase>(
      showSelectedIcon: false,
      segments: [
        for (final base in NumberBase.values)
          ButtonSegment(value: base, label: Text(base.short)),
      ],
      selected: {selected},
      onSelectionChanged: (selection) => onChanged(selection.single),
    );

TextInputFormatter _digitsFor(NumberBase base) =>
    FilteringTextInputFormatter.allow(
      RegExp('[-${base.digits}${base.digits.toLowerCase()}]'),
    );

class _ConvertTab extends StatefulWidget {
  const _ConvertTab();

  @override
  State<_ConvertTab> createState() => _ConvertTabState();
}

class _ConvertTabState extends State<_ConvertTab>
    with AutomaticKeepAliveClientMixin {
  final _input = TextEditingController(text: '45');
  var _base = NumberBase.decimal;
  var _bits = 8;

  @override
  bool get wantKeepAlive => true;

  @override
  void dispose() {
    _input.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final theme = Theme.of(context);
    final l = context.l;
    BigInt? value;
    String? error;
    if (_input.text.trim().isNotEmpty) {
      try {
        value = _base.parse(_input.text);
      } on FormatException catch (e) {
        error = errorText(context.l, e);
      }
    }

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
      children: [
        _baseSelector(_base, (base) {
          // Conserva el número al cambiar de base de entrada.
          final current = value;
          setState(() {
            _base = base;
            if (current != null) _input.text = base.format(current);
          });
        }),
        const SizedBox(height: 14),
        TextField(
          // Fórmulas y números se escriben de izquierda a derecha.
          textDirection: TextDirection.ltr,
          controller: _input,
          inputFormatters: [_digitsFor(_base)],
          textCapitalization: TextCapitalization.characters,
          keyboardType: _base == NumberBase.hex
              ? TextInputType.text
              : TextInputType.number,
          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
          decoration: InputDecoration(
            labelText: l.numberIn(baseName(l, _base).toLowerCase()),
            errorText: error,
          ),
          onChanged: (_) => setState(() {}),
        ),
        if (value != null) ...[
          const SizedBox(height: 20),
          for (final base in NumberBase.values)
            _ValueRow(
              base: base,
              text: groupDigits(
                base.format(value),
                base == NumberBase.binary ? 4 : 3,
              ),
              raw: base.format(value),
              highlighted: base == _base,
            ),
          const SizedBox(height: 24),
          _ShareValues(
            title: '${_base.format(value)} (${_base.short})',
            value: value,
          ),
          const SizedBox(height: 16),
          Text(l.procedure, style: theme.textTheme.titleLarge),
          const SizedBox(height: 12),
          if (_base != NumberBase.decimal &&
              _base.format(value).length <= 32) ...[
            Text(
              l.toDecimal(baseName(l, _base), _base.radix),
              style: theme.textTheme.titleMedium,
            ),
            const SizedBox(height: 6),
            _Mono(
              '${_base.format(value)}₍${_base.radix}₎ = '
              '${positionalExpansion(_base.format(value), _base.radix)}\n'
              '= ${value.toString()}₍₁₀₎',
            ),
            const SizedBox(height: 16),
          ],
          if (value.abs() < BigInt.from(1) << 64)
            for (final target in NumberBase.values)
              if (target != NumberBase.decimal && target != _base) ...[
                Text(
                  l.fromDecimal(
                    baseName(l, target).toLowerCase(),
                    target.radix,
                  ),
                  style: theme.textTheme.titleMedium,
                ),
                const SizedBox(height: 6),
                _DivisionTable(value: value, radix: target.radix),
                const SizedBox(height: 16),
              ],
          Text(l.twosComplement, style: theme.textTheme.titleLarge),
          const SizedBox(height: 8),
          SegmentedButton<int>(
            showSelectedIcon: false,
            segments: [
              for (final bits in [8, 16, 32])
                ButtonSegment(value: bits, label: Text(l.bitsCount(bits))),
            ],
            selected: {_bits},
            onSelectionChanged: (s) => setState(() => _bits = s.single),
          ),
          const SizedBox(height: 10),
          switch (twosComplement(value, _bits)) {
            final bits? => _Mono(
              '${groupDigits(bits, 4)}\n'
              '${value.isNegative ? l.twosNegative(value.abs()) : l.twosPositive}',
            ),
            null => Text(
              l.twosOutOfRange(
                _bits,
                -(BigInt.one << (_bits - 1)),
                (BigInt.one << (_bits - 1)) - BigInt.one,
              ),
              style: theme.textTheme.bodyMedium,
            ),
          },
        ],
      ],
    );
  }
}

class _OperateTab extends StatefulWidget {
  const _OperateTab();

  @override
  State<_OperateTab> createState() => _OperateTabState();
}

class _OperateTabState extends State<_OperateTab>
    with AutomaticKeepAliveClientMixin {
  final _a = TextEditingController(text: '1100');
  final _b = TextEditingController(text: '1010');
  var _base = NumberBase.binary;
  var _operation = BaseOperation.add;

  @override
  bool get wantKeepAlive => true;

  @override
  void dispose() {
    _a.dispose();
    _b.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final theme = Theme.of(context);
    final l = context.l;
    OperationResult? result;
    String? error;
    try {
      if (_a.text.trim().isNotEmpty && _b.text.trim().isNotEmpty) {
        final a = _base.parse(_a.text);
        final b =
            _operation == BaseOperation.shiftLeft ||
                _operation == BaseOperation.shiftRight
            ? NumberBase.decimal.parse(_b.text)
            : _base.parse(_b.text);
        result = operate(a, b, _operation);
      }
    } on FormatException catch (e) {
      error = errorText(context.l, e);
    }
    final shift =
        _operation == BaseOperation.shiftLeft ||
        _operation == BaseOperation.shiftRight;

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
      children: [
        _baseSelector(_base, (base) {
          setState(() {
            // Convierte los operandos a la nueva base.
            for (final field in [_a, if (!shift) _b]) {
              try {
                field.text = base.format(_base.parse(field.text));
              } on FormatException {
                field.clear();
              }
            }
            _base = base;
          });
        }),
        const SizedBox(height: 14),
        TextField(
          // Fórmulas y números se escriben de izquierda a derecha.
          textDirection: TextDirection.ltr,
          controller: _a,
          inputFormatters: [_digitsFor(_base)],
          textCapitalization: TextCapitalization.characters,
          decoration: InputDecoration(labelText: l.firstNumber),
          onChanged: (_) => setState(() {}),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 6,
          runSpacing: 6,
          children: [
            for (final operation in BaseOperation.values)
              ChoiceChip(
                label: Text(operation.symbol),
                tooltip: operationName(l, operation),
                selected: _operation == operation,
                onSelected: (_) => setState(() => _operation = operation),
              ),
          ],
        ),
        const SizedBox(height: 12),
        TextField(
          // Fórmulas y números se escriben de izquierda a derecha.
          textDirection: TextDirection.ltr,
          controller: _b,
          inputFormatters: [_digitsFor(shift ? NumberBase.decimal : _base)],
          textCapitalization: TextCapitalization.characters,
          decoration: InputDecoration(
            labelText: shift ? l.shiftPositions : l.secondNumber,
            errorText: error,
          ),
          onChanged: (_) => setState(() {}),
        ),
        if (result != null) ...[
          const SizedBox(height: 20),
          Text(operationName(l, _operation), style: theme.textTheme.bodyMedium),
          const SizedBox(height: 8),
          for (final base in NumberBase.values)
            _ValueRow(
              base: base,
              text: groupDigits(
                base.format(result.value),
                base == NumberBase.binary ? 4 : 3,
              ),
              raw: base.format(result.value),
              highlighted: base == _base,
            ),
          _ShareValues(
            title:
                '${_a.text.toUpperCase()} ${_operation.symbol} ${_b.text.toUpperCase()}'
                ' (${_base.short})'
                '${result.remainder == null ? '' : '\n${l.remainderLine(_base.format(result.remainder!))}'}',
            value: result.value,
          ),
          if (result.remainder != null) ...[
            const SizedBox(height: 8),
            _Mono(
              l.remainderLine(
                '${_base.format(result.remainder!)}₍${_base.radix}₎'
                ' = ${result.remainder}₍₁₀₎',
              ),
            ),
          ],
          if (_operation.isBitwise && !shift) ...[
            const SizedBox(height: 16),
            Text(l.bitwise, style: theme.textTheme.titleMedium),
            const SizedBox(height: 6),
            _BitwiseView(
              a: _base.parse(_a.text),
              b: _base.parse(_b.text),
              result: result.value,
              symbol: _operation.symbol,
            ),
          ],
        ],
      ],
    );
  }
}

class _ValueRow extends StatelessWidget {
  const _ValueRow({
    required this.base,
    required this.text,
    required this.raw,
    required this.highlighted,
  });

  final NumberBase base;
  final String text;
  final String raw;
  final bool highlighted;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.fromLTRB(14, 10, 4, 10),
      decoration: BoxDecoration(
        color: highlighted ? const Color(0xFFEFF6FF) : const Color(0xFFF5F5F5),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 44,
            child: Text(
              base.short,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: Color(0xFF6B7280),
              ),
            ),
          ),
          Expanded(
            child: SelectableText(
              text,
              // Dígitos y operaciones de izquierda a derecha, también en hebreo.
              textDirection: TextDirection.ltr,
              // Junto a su etiqueta: a la derecha si la interfaz es RTL.
              textAlign: Directionality.of(context) == TextDirection.rtl
                  ? TextAlign.right
                  : TextAlign.left,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                fontFeatures: [FontFeature.tabularFigures()],
              ),
            ),
          ),
          IconButton(
            tooltip: context.l.copyValue(
              baseName(context.l, base).toLowerCase(),
            ),
            icon: const Icon(Icons.copy_rounded, size: 18),
            onPressed: () {
              Clipboard.setData(ClipboardData(text: raw));
              ScaffoldMessenger.of(context)
                ..hideCurrentSnackBar()
                ..showSnackBar(
                  SnackBar(
                    content: Text(
                      context.l.valueCopied(baseName(context.l, base)),
                    ),
                  ),
                );
            },
          ),
        ],
      ),
    );
  }
}

class _Mono extends StatelessWidget {
  const _Mono(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(
      color: const Color(0xFFF8F9FA),
      borderRadius: BorderRadius.circular(12),
    ),
    child: SelectableText(
      text,
      // Dígitos y operaciones de izquierda a derecha, también en hebreo.
      textDirection: TextDirection.ltr,
      style: const TextStyle(
        fontFamily: 'monospace',
        fontSize: 14,
        height: 1.6,
        color: Color(0xFF111111),
      ),
    ),
  );
}

class _DivisionTable extends StatelessWidget {
  const _DivisionTable({required this.value, required this.radix});

  final BigInt value;
  final int radix;

  @override
  Widget build(BuildContext context) {
    final steps = successiveDivisions(value, radix);
    final digits = steps.reversed
        .map((s) => s.remainder.toRadixString(16).toUpperCase())
        .join();
    final lines = [
      for (final step in steps)
        context.l.divisionLine(
          step.dividend,
          radix,
          step.quotient,
          step.remainder.toRadixString(16).toUpperCase(),
        ),
      context.l.remaindersUp('${value.isNegative ? '-' : ''}$digits₍$radix₎'),
    ];
    return _Mono(lines.join('\n'));
  }
}

class _BitwiseView extends StatelessWidget {
  const _BitwiseView({
    required this.a,
    required this.b,
    required this.result,
    required this.symbol,
  });

  final BigInt a;
  final BigInt b;
  final BigInt result;
  final String symbol;

  @override
  Widget build(BuildContext context) {
    final width = [
      a,
      b,
      result,
    ].map((v) => v.toRadixString(2).length).reduce((x, y) => x > y ? x : y);
    String bits(BigInt v) => v.toRadixString(2).padLeft(width, '0');
    final label = symbol.padRight(5);
    return _Mono(
      '      ${bits(a)}\n'
      '$label ${bits(b)}\n'
      '      ${'─' * width}\n'
      '      ${bits(result)}',
    );
  }
}

/// Comparte un valor en las cuatro bases.
class _ShareValues extends StatelessWidget {
  const _ShareValues({required this.title, required this.value});

  final String title;
  final BigInt value;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerRight,
      child: TextButton.icon(
        icon: const Icon(Icons.share_rounded, size: 18),
        label: Text(context.l.share),
        onPressed: () => Sharing.show(
          context,
          text: () => [
            title,
            for (final base in NumberBase.values)
              '${base.short}: ${base.format(value)}',
          ].join('\n'),
        ),
      ),
    );
  }
}
