import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app_error.dart';
import 'boolean_solver.dart';
import 'circuit.dart';
import 'l10n/app_localizations.dart';
import 'laws.dart';
import 'number_base.dart';

export 'l10n/app_localizations.dart';

extension LocalizationContext on BuildContext {
  AppLocalizations get l => AppLocalizations.of(this);
}

/// Idioma elegido en la app; null sigue al idioma del sistema.
class LocaleController extends ValueNotifier<Locale?> {
  LocaleController._() : super(null);

  static final instance = LocaleController._();
  static const _key = 'locale';
  static List<String> get supported => names.keys.toList();

  /// Nombre de cada idioma en su propio idioma.
  static const names = {
    'es': 'Español',
    'en': 'English',
    'pt': 'Português',
    'fr': 'Français',
    'de': 'Deutsch',
    'it': 'Italiano',
    'ru': 'Русский',
    'zh': '中文',
    'ja': '日本語',
    'ko': '한국어',
    'hi': 'हिन्दी',
    'he': 'עברית',
    'cs': 'Čeština',
    'sk': 'Slovenčina',
    'da': 'Dansk',
    'fi': 'Suomi',
  };

  Future<void> load() async {
    try {
      final code = (await SharedPreferences.getInstance()).getString(_key);
      if (supported.contains(code)) value = Locale(code!);
    } on Object {
      // Sin preferencias guardadas se usa el idioma del sistema.
    }
  }

  Future<void> set(String? code) async {
    value = code == null ? null : Locale(code);
    try {
      final prefs = await SharedPreferences.getInstance();
      if (code == null) {
        await prefs.remove(_key);
      } else {
        await prefs.setString(_key, code);
      }
    } on Object {
      // El cambio sigue aplicado aunque no se pueda guardar.
    }
  }
}

/// Texto de un error de entrada en el idioma actual.
String errorText(AppLocalizations l, Object error) {
  if (error is! AppError) {
    return error is FormatException ? error.message : '$error';
  }
  return switch (error.code) {
    AppErrorCode.emptyExpression => l.errorEmptyExpression,
    AppErrorCode.atLeastOneExpression => l.errorAtLeastOneExpression,
    AppErrorCode.tooManyVariables => l.errorTooManyVariables(error.limit),
    AppErrorCode.unexpectedSymbol => l.errorUnexpectedSymbol(error.detail),
    AppErrorCode.invalidSymbol => l.errorInvalidSymbol(error.detail),
    AppErrorCode.missingParenthesis => l.errorMissingParenthesis,
    AppErrorCode.incompleteExpression => l.errorIncompleteExpression,
    AppErrorCode.mapVariables => l.errorMapVariables,
    AppErrorCode.invalidTerms => l.errorInvalidTerms,
    AppErrorCode.emptyNumber => l.errorEmptyNumber,
    AppErrorCode.invalidDigit => l.errorInvalidDigit(error.detail),
    AppErrorCode.bitwiseNegative => l.errorBitwiseNegative,
    AppErrorCode.divisionByZero => l.errorDivisionByZero,
    AppErrorCode.shiftTooLarge => l.errorShiftTooLarge,
  };
}

String lawName(AppLocalizations l, LawName name) => switch (name) {
  LawName.constantNegation => l.lawConstantNegation,
  LawName.annulment => l.lawAnnulment,
  LawName.identity => l.lawIdentity,
  LawName.xorConstant => l.lawXorConstant,
  LawName.doubleNegation => l.lawDoubleNegation,
  LawName.idempotence => l.lawIdempotence,
  LawName.xorSelf => l.lawXorSelf,
  LawName.complement => l.lawComplement,
  LawName.absorption => l.lawAbsorption,
  LawName.simplification => l.lawSimplification,
  LawName.adjacency => l.lawAdjacency,
  LawName.consensus => l.lawConsensus,
  LawName.deMorgan => l.lawDeMorgan,
  LawName.xorNegation => l.lawXorNegation,
  LawName.xorDefinition => l.lawXorDefinition,
  LawName.distributive => l.lawDistributive,
  LawName.minimalCover => l.lawMinimalCover,
};

/// "Nombre: fórmula", por ejemplo "Absorción: X + X·Y = X".
String lawLabel(AppLocalizations l, Law law) {
  final name = lawName(l, law.kind);
  return law.formula.isEmpty ? name : '$name: ${law.formula}';
}

String stepTitle(AppLocalizations l, SolutionStep step) => switch (step.kind) {
  StepKind.original => l.stepOriginal,
  StepKind.evaluate => l.stepEvaluate,
  StepKind.canonical => l.stepCanonical,
  StepKind.group => l.stepGroup(step.index),
  StepKind.minimal => l.stepMinimal,
};

String stepDetail(AppLocalizations l, SolutionStep step, BooleanForm form) =>
    switch (step.kind) {
      StepKind.original || StepKind.canonical => 'f = ${step.expression}',
      StepKind.evaluate => l.stepEvaluateDetail(
        step.count,
        form == BooleanForm.sop ? 1 : 0,
      ),
      StepKind.minimal => 'f = ${step.expression}\n${l.stepNoRedundant}',
      StepKind.group =>
        step.lines.isEmpty
            ? l.stepPosGroup(step.expression)
            : step.lines.map((line) => _stepLine(l, line)).join('\n'),
    };

String _stepLine(AppLocalizations l, StepLine line) => switch (line.note) {
  StepNote.none => line.math,
  StepNote.distributive => '${line.math}  — ${l.noteDistributive}',
  StepNote.complement => '${line.math}  — ${l.noteComplement}',
  StepNote.identity => '${line.math}  — ${l.noteIdentity}',
  StepNote.eliminated => '${line.math}  — ${l.noteEliminated(line.variables)}',
  StepNote.unique => '${line.math}\n${l.noteUnique}',
};

String baseName(AppLocalizations l, NumberBase base) => switch (base) {
  NumberBase.binary => l.baseBinary,
  NumberBase.octal => l.baseOctal,
  NumberBase.decimal => l.baseDecimal,
  NumberBase.hex => l.baseHex,
};

String operationName(AppLocalizations l, BaseOperation operation) =>
    switch (operation) {
      BaseOperation.add => l.opAdd,
      BaseOperation.subtract => l.opSubtract,
      BaseOperation.multiply => l.opMultiply,
      BaseOperation.divide => l.opDivide,
      BaseOperation.shiftLeft => l.opShiftLeft,
      BaseOperation.shiftRight => l.opShiftRight,
      _ => l.opBitwise(operation.symbol),
    };

String partName(AppLocalizations l, GateType type) => switch (type) {
  GateType.input => l.partSwitch,
  GateType.output => l.partLed,
  GateType.constant => l.partConstant,
  _ => l.partGate(type.name.toUpperCase()),
};

/// Aísla una fórmula como texto de izquierda a derecha (U+2066…U+2069), para
/// que en hebreo no se inviertan el «=» inicial ni los paréntesis.
String ltrMath(String text) => '\u2066$text\u2069';
