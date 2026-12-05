import 'package:algebra_boleana/number_base.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('convierte entre bases', () {
    final value = NumberBase.hex.parse('ff');
    expect(NumberBase.decimal.format(value), '255');
    expect(NumberBase.binary.format(value), '11111111');
    expect(NumberBase.octal.format(value), '377');
    expect(NumberBase.binary.parse('-101'), BigInt.from(-5));
  });

  test('rechaza dígitos inválidos', () {
    expect(() => NumberBase.binary.parse('102'), throwsFormatException);
    expect(() => NumberBase.octal.parse('8'), throwsFormatException);
    expect(() => NumberBase.decimal.parse(''), throwsFormatException);
  });

  test('divisiones sucesivas', () {
    final steps = successiveDivisions(BigInt.from(13), 2);
    expect(steps.map((s) => s.remainder).toList().reversed.join(), '1101');
  });

  test('desarrollo posicional', () {
    expect(positionalExpansion('1011', 2), '1·2³ + 0·2² + 1·2¹ + 1·2⁰');
  });

  test('complemento a 2', () {
    expect(twosComplement(BigInt.from(-5), 8), '11111011');
    expect(twosComplement(BigInt.from(5), 8), '00000101');
    expect(twosComplement(BigInt.from(128), 8), isNull);
    expect(twosComplement(BigInt.from(-128), 8), '10000000');
  });

  test('operaciones', () {
    final a = BigInt.from(12);
    final b = BigInt.from(10);
    expect(operate(a, b, BaseOperation.add).value, BigInt.from(22));
    expect(operate(a, b, BaseOperation.subtract).value, BigInt.from(2));
    expect(operate(a, b, BaseOperation.and).value, BigInt.from(8));
    expect(operate(a, b, BaseOperation.xor).value, BigInt.from(6));
    expect(operate(a, b, BaseOperation.nand).value, BigInt.from(7));
    expect(operate(a, b, BaseOperation.nor).value, BigInt.from(1));
    final division = operate(a, BigInt.from(5), BaseOperation.divide);
    expect(division.value, BigInt.from(2));
    expect(division.remainder, BigInt.from(2));
    expect(
      () => operate(a, BigInt.zero, BaseOperation.divide),
      throwsFormatException,
    );
  });

  test('agrupa dígitos', () {
    expect(groupDigits('11111011', 4), '1111 1011');
    expect(groupDigits('1011011', 4), '101 1011');
  });
}
