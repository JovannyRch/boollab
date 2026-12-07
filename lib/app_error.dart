/// Errores de entrada con código, para que la interfaz los muestre en el
/// idioma elegido. Siguen siendo [FormatException].
enum AppErrorCode {
  emptyExpression,
  atLeastOneExpression,
  tooManyVariables,
  unexpectedSymbol,
  invalidSymbol,
  missingParenthesis,
  incompleteExpression,
  mapVariables,
  invalidTerms,
  emptyNumber,
  invalidDigit,
  bitwiseNegative,
  divisionByZero,
  shiftTooLarge,
}

class AppError extends FormatException {
  const AppError(this.code, {this.detail = '', this.limit = 0}) : super('');

  final AppErrorCode code;

  /// Símbolo o dígito que causó el error, si aplica.
  final String detail;

  /// Límite que se superó (por ejemplo, número de variables), si aplica.
  final int limit;

  @override
  String get message => '${code.name}${detail.isEmpty ? '' : ': $detail'}';

  @override
  String toString() => 'AppError($message)';
}
