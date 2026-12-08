import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_pt.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('es'),
    Locale('pt'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In es, this message translates to:
  /// **'BoolLab'**
  String get appTitle;

  /// No description provided for @homeHeadline.
  ///
  /// In es, this message translates to:
  /// **'Resuelve lógica sin\nsaltarte los pasos.'**
  String get homeHeadline;

  /// No description provided for @homeIntro.
  ///
  /// In es, this message translates to:
  /// **'Escribe una expresión y conviértela en una explicación que sí puedas estudiar.'**
  String get homeIntro;

  /// No description provided for @expressionLabel.
  ///
  /// In es, this message translates to:
  /// **'Expresión booleana'**
  String get expressionLabel;

  /// No description provided for @opNegation.
  ///
  /// In es, this message translates to:
  /// **'Negación'**
  String get opNegation;

  /// No description provided for @opOpenParen.
  ///
  /// In es, this message translates to:
  /// **'Abrir paréntesis'**
  String get opOpenParen;

  /// No description provided for @opCloseParen.
  ///
  /// In es, this message translates to:
  /// **'Cerrar paréntesis'**
  String get opCloseParen;

  /// No description provided for @solveStepByStep.
  ///
  /// In es, this message translates to:
  /// **'Resolver paso a paso'**
  String get solveStepByStep;

  /// No description provided for @recent.
  ///
  /// In es, this message translates to:
  /// **'Recientes'**
  String get recent;

  /// No description provided for @tools.
  ///
  /// In es, this message translates to:
  /// **'Herramientas'**
  String get tools;

  /// No description provided for @toolsIntro.
  ///
  /// In es, this message translates to:
  /// **'Todo lo que necesitas para practicar y comprobar tus ejercicios.'**
  String get toolsIntro;

  /// No description provided for @toolSimplify.
  ///
  /// In es, this message translates to:
  /// **'Simplificar expresiones'**
  String get toolSimplify;

  /// No description provided for @toolSimplifyDesc.
  ///
  /// In es, this message translates to:
  /// **'Leyes paso a paso, SOP y POS mínimas'**
  String get toolSimplifyDesc;

  /// No description provided for @toolKarnaugh.
  ///
  /// In es, this message translates to:
  /// **'Mapa de Karnaugh'**
  String get toolKarnaugh;

  /// No description provided for @toolKarnaughDesc.
  ///
  /// In es, this message translates to:
  /// **'Agrupa y minimiza de 2 a 5 variables'**
  String get toolKarnaughDesc;

  /// No description provided for @toolTruthTable.
  ///
  /// In es, this message translates to:
  /// **'Tabla de verdad'**
  String get toolTruthTable;

  /// No description provided for @toolTruthTableDesc.
  ///
  /// In es, this message translates to:
  /// **'Varias salidas, equivalencias y tabla editable'**
  String get toolTruthTableDesc;

  /// No description provided for @toolCircuits.
  ///
  /// In es, this message translates to:
  /// **'Circuitos lógicos'**
  String get toolCircuits;

  /// No description provided for @toolCircuitsDesc.
  ///
  /// In es, this message translates to:
  /// **'Común, solo NAND o solo NOR, con simulación'**
  String get toolCircuitsDesc;

  /// No description provided for @toolSimulator.
  ///
  /// In es, this message translates to:
  /// **'Simulador de circuitos'**
  String get toolSimulator;

  /// No description provided for @toolSimulatorDesc.
  ///
  /// In es, this message translates to:
  /// **'Arma tu circuito con interruptores, compuertas y LEDs'**
  String get toolSimulatorDesc;

  /// No description provided for @toolNumbers.
  ///
  /// In es, this message translates to:
  /// **'Sistemas numéricos'**
  String get toolNumbers;

  /// No description provided for @toolNumbersDesc.
  ///
  /// In es, this message translates to:
  /// **'Binario, octal, decimal, hexadecimal y operaciones'**
  String get toolNumbersDesc;

  /// No description provided for @toolLearn.
  ///
  /// In es, this message translates to:
  /// **'Aprender'**
  String get toolLearn;

  /// No description provided for @toolLearnDesc.
  ///
  /// In es, this message translates to:
  /// **'Compuertas, leyes y notación'**
  String get toolLearnDesc;

  /// No description provided for @history.
  ///
  /// In es, this message translates to:
  /// **'Historial'**
  String get history;

  /// No description provided for @language.
  ///
  /// In es, this message translates to:
  /// **'Idioma'**
  String get language;

  /// No description provided for @languageSystem.
  ///
  /// In es, this message translates to:
  /// **'Idioma del sistema'**
  String get languageSystem;

  /// No description provided for @emptyMapTitle.
  ///
  /// In es, this message translates to:
  /// **'Crear mapa vacío'**
  String get emptyMapTitle;

  /// No description provided for @emptyMapBody.
  ///
  /// In es, this message translates to:
  /// **'Elige cuántas variables tendrá la función.'**
  String get emptyMapBody;

  /// No description provided for @variablesCount.
  ///
  /// In es, this message translates to:
  /// **'{count} variables'**
  String variablesCount(Object count);

  /// No description provided for @errorEmptyExpression.
  ///
  /// In es, this message translates to:
  /// **'Escribe una expresión.'**
  String get errorEmptyExpression;

  /// No description provided for @errorTooManyVariables.
  ///
  /// In es, this message translates to:
  /// **'Admite hasta {limit} variables.'**
  String errorTooManyVariables(Object limit);

  /// No description provided for @errorUnexpectedSymbol.
  ///
  /// In es, this message translates to:
  /// **'Símbolo inesperado: {symbol}.'**
  String errorUnexpectedSymbol(Object symbol);

  /// No description provided for @errorInvalidSymbol.
  ///
  /// In es, this message translates to:
  /// **'Símbolo no válido: {symbol}.'**
  String errorInvalidSymbol(Object symbol);

  /// No description provided for @errorMissingParenthesis.
  ///
  /// In es, this message translates to:
  /// **'Falta cerrar un paréntesis.'**
  String get errorMissingParenthesis;

  /// No description provided for @errorIncompleteExpression.
  ///
  /// In es, this message translates to:
  /// **'La expresión está incompleta.'**
  String get errorIncompleteExpression;

  /// No description provided for @errorMapVariables.
  ///
  /// In es, this message translates to:
  /// **'El mapa de Karnaugh requiere entre 2 y 5 variables.'**
  String get errorMapVariables;

  /// No description provided for @errorInvalidTerms.
  ///
  /// In es, this message translates to:
  /// **'Los minterms deben ser válidos y no repetirse.'**
  String get errorInvalidTerms;

  /// No description provided for @errorEmptyNumber.
  ///
  /// In es, this message translates to:
  /// **'Escribe un número.'**
  String get errorEmptyNumber;

  /// No description provided for @errorInvalidDigit.
  ///
  /// In es, this message translates to:
  /// **'“{digit}” no es un dígito válido en esta base.'**
  String errorInvalidDigit(Object digit);

  /// No description provided for @errorBitwiseNegative.
  ///
  /// In es, this message translates to:
  /// **'Las operaciones bit a bit usan números no negativos.'**
  String get errorBitwiseNegative;

  /// No description provided for @errorDivisionByZero.
  ///
  /// In es, this message translates to:
  /// **'No se puede dividir entre cero.'**
  String get errorDivisionByZero;

  /// No description provided for @errorShiftTooLarge.
  ///
  /// In es, this message translates to:
  /// **'Desplazamiento demasiado grande.'**
  String get errorShiftTooLarge;

  /// No description provided for @errorAtLeastOneExpression.
  ///
  /// In es, this message translates to:
  /// **'Escribe al menos una expresión.'**
  String get errorAtLeastOneExpression;

  /// No description provided for @solution.
  ///
  /// In es, this message translates to:
  /// **'Solución'**
  String get solution;

  /// No description provided for @copyResult.
  ///
  /// In es, this message translates to:
  /// **'Copiar resultado'**
  String get copyResult;

  /// No description provided for @resultCopied.
  ///
  /// In es, this message translates to:
  /// **'Resultado copiado'**
  String get resultCopied;

  /// No description provided for @yourExpression.
  ///
  /// In es, this message translates to:
  /// **'Tu expresión'**
  String get yourExpression;

  /// No description provided for @minimalSop.
  ///
  /// In es, this message translates to:
  /// **'Suma de productos mínima (SOP)'**
  String get minimalSop;

  /// No description provided for @minimalPos.
  ///
  /// In es, this message translates to:
  /// **'Producto de sumas mínimo (POS)'**
  String get minimalPos;

  /// No description provided for @viewCircuit.
  ///
  /// In es, this message translates to:
  /// **'Ver circuito lógico'**
  String get viewCircuit;

  /// No description provided for @lawSimplification.
  ///
  /// In es, this message translates to:
  /// **'Simplificación'**
  String get lawSimplification;

  /// No description provided for @lawsNone.
  ///
  /// In es, this message translates to:
  /// **'La expresión ya no admite simplificación con las leyes del álgebra de Boole.'**
  String get lawsNone;

  /// No description provided for @lawsIntro.
  ///
  /// In es, this message translates to:
  /// **'Cada paso aplica una ley y muestra la parte que cambia.'**
  String get lawsIntro;

  /// No description provided for @tabularMethod.
  ///
  /// In es, this message translates to:
  /// **'Método tabular (Quine–McCluskey)'**
  String get tabularMethod;

  /// No description provided for @tabularIntro.
  ///
  /// In es, this message translates to:
  /// **'Comprueba el resultado con la forma canónica y los grupos.'**
  String get tabularIntro;

  /// No description provided for @truthTable.
  ///
  /// In es, this message translates to:
  /// **'Tabla de verdad'**
  String get truthTable;

  /// No description provided for @verified.
  ///
  /// In es, this message translates to:
  /// **'Comprobado: f = {result} coincide con tu expresión en las {count} combinaciones.'**
  String verified(Object result, Object count);

  /// No description provided for @stepOriginal.
  ///
  /// In es, this message translates to:
  /// **'Expresión original'**
  String get stepOriginal;

  /// No description provided for @stepEvaluate.
  ///
  /// In es, this message translates to:
  /// **'Evaluar combinaciones'**
  String get stepEvaluate;

  /// No description provided for @stepEvaluateDetail.
  ///
  /// In es, this message translates to:
  /// **'La tabla prueba {count} combinaciones y conserva las filas cuya salida es {value}.'**
  String stepEvaluateDetail(Object count, Object value);

  /// No description provided for @stepCanonical.
  ///
  /// In es, this message translates to:
  /// **'Construir la forma canónica'**
  String get stepCanonical;

  /// No description provided for @stepGroup.
  ///
  /// In es, this message translates to:
  /// **'Simplificar el grupo {index}'**
  String stepGroup(Object index);

  /// No description provided for @stepMinimal.
  ///
  /// In es, this message translates to:
  /// **'Resultado mínimo'**
  String get stepMinimal;

  /// No description provided for @stepNoRedundant.
  ///
  /// In es, this message translates to:
  /// **'No quedan grupos redundantes.'**
  String get stepNoRedundant;

  /// No description provided for @stepPosGroup.
  ///
  /// In es, this message translates to:
  /// **'El grupo elimina las variables que cambian y conserva {term}.'**
  String stepPosGroup(Object term);

  /// No description provided for @noteDistributive.
  ///
  /// In es, this message translates to:
  /// **'Distributiva'**
  String get noteDistributive;

  /// No description provided for @noteComplement.
  ///
  /// In es, this message translates to:
  /// **'Complemento'**
  String get noteComplement;

  /// No description provided for @noteIdentity.
  ///
  /// In es, this message translates to:
  /// **'Identidad'**
  String get noteIdentity;

  /// No description provided for @noteEliminated.
  ///
  /// In es, this message translates to:
  /// **'{variables} cambian y se eliminan por complemento'**
  String noteEliminated(Object variables);

  /// No description provided for @noteUnique.
  ///
  /// In es, this message translates to:
  /// **'No admite otra combinación.'**
  String get noteUnique;

  /// No description provided for @lawConstantNegation.
  ///
  /// In es, this message translates to:
  /// **'Negación de constante'**
  String get lawConstantNegation;

  /// No description provided for @lawAnnulment.
  ///
  /// In es, this message translates to:
  /// **'Anulación'**
  String get lawAnnulment;

  /// No description provided for @lawIdentity.
  ///
  /// In es, this message translates to:
  /// **'Identidad'**
  String get lawIdentity;

  /// No description provided for @lawXorConstant.
  ///
  /// In es, this message translates to:
  /// **'XOR con constante'**
  String get lawXorConstant;

  /// No description provided for @lawDoubleNegation.
  ///
  /// In es, this message translates to:
  /// **'Doble negación'**
  String get lawDoubleNegation;

  /// No description provided for @lawIdempotence.
  ///
  /// In es, this message translates to:
  /// **'Idempotencia'**
  String get lawIdempotence;

  /// No description provided for @lawXorSelf.
  ///
  /// In es, this message translates to:
  /// **'XOR consigo mismo'**
  String get lawXorSelf;

  /// No description provided for @lawComplement.
  ///
  /// In es, this message translates to:
  /// **'Complemento'**
  String get lawComplement;

  /// No description provided for @lawAbsorption.
  ///
  /// In es, this message translates to:
  /// **'Absorción'**
  String get lawAbsorption;

  /// No description provided for @lawAdjacency.
  ///
  /// In es, this message translates to:
  /// **'Distributiva y complemento'**
  String get lawAdjacency;

  /// No description provided for @lawConsensus.
  ///
  /// In es, this message translates to:
  /// **'Consenso'**
  String get lawConsensus;

  /// No description provided for @lawDeMorgan.
  ///
  /// In es, this message translates to:
  /// **'De Morgan'**
  String get lawDeMorgan;

  /// No description provided for @lawXorNegation.
  ///
  /// In es, this message translates to:
  /// **'Negación de XOR'**
  String get lawXorNegation;

  /// No description provided for @lawXorDefinition.
  ///
  /// In es, this message translates to:
  /// **'Definición de XOR'**
  String get lawXorDefinition;

  /// No description provided for @lawDistributive.
  ///
  /// In es, this message translates to:
  /// **'Distributiva'**
  String get lawDistributive;

  /// No description provided for @lawMinimalCover.
  ///
  /// In es, this message translates to:
  /// **'Cobertura mínima (consenso / implicantes primos)'**
  String get lawMinimalCover;

  /// No description provided for @lawCommutative.
  ///
  /// In es, this message translates to:
  /// **'Conmutativa'**
  String get lawCommutative;

  /// No description provided for @lawAssociative.
  ///
  /// In es, this message translates to:
  /// **'Asociativa'**
  String get lawAssociative;

  /// No description provided for @karnaughMap.
  ///
  /// In es, this message translates to:
  /// **'Mapa de Karnaugh'**
  String get karnaughMap;

  /// No description provided for @sopOnes.
  ///
  /// In es, this message translates to:
  /// **'SOP · unos'**
  String get sopOnes;

  /// No description provided for @posZeros.
  ///
  /// In es, this message translates to:
  /// **'POS · ceros'**
  String get posZeros;

  /// No description provided for @grayOrder.
  ///
  /// In es, this message translates to:
  /// **'Orden Gray'**
  String get grayOrder;

  /// No description provided for @kmapHint.
  ///
  /// In es, this message translates to:
  /// **'Toca una celda para alternar 0, 1 y X (no importa). Los bordes opuestos también son vecinos.'**
  String get kmapHint;

  /// No description provided for @kmapAxes.
  ///
  /// In es, this message translates to:
  /// **'Filas {rows} · Columnas {columns}'**
  String kmapAxes(Object rows, Object columns);

  /// No description provided for @kmapSwipe.
  ///
  /// In es, this message translates to:
  /// **'Desliza para ver las 32 celdas'**
  String get kmapSwipe;

  /// No description provided for @kmapWrapHint.
  ///
  /// In es, this message translates to:
  /// **'El mismo color en bordes opuestos indica que el grupo continúa al otro lado.'**
  String get kmapWrapHint;

  /// No description provided for @kmapGroupsOnes.
  ///
  /// In es, this message translates to:
  /// **'Grupos mínimos de unos'**
  String get kmapGroupsOnes;

  /// No description provided for @kmapGroupsZeros.
  ///
  /// In es, this message translates to:
  /// **'Grupos mínimos de ceros'**
  String get kmapGroupsZeros;

  /// No description provided for @kmapNoGroups.
  ///
  /// In es, this message translates to:
  /// **'No se requieren grupos. La función simplificada es {result}.'**
  String kmapNoGroups(Object result);

  /// No description provided for @result.
  ///
  /// In es, this message translates to:
  /// **'Resultado'**
  String get result;

  /// No description provided for @kmapCellHint.
  ///
  /// In es, this message translates to:
  /// **'Cambiar a {value}'**
  String kmapCellHint(Object value);

  /// No description provided for @kmapCellLabel.
  ///
  /// In es, this message translates to:
  /// **'Minterm {minterm}, {assignment}, valor {value}'**
  String kmapCellLabel(Object minterm, Object assignment, Object value);

  /// No description provided for @kmapDontCare.
  ///
  /// In es, this message translates to:
  /// **'X, no importa'**
  String get kmapDontCare;

  /// No description provided for @kmapCellGroups.
  ///
  /// In es, this message translates to:
  /// **'grupos {groups}'**
  String kmapCellGroups(Object groups);

  /// No description provided for @logicCircuit.
  ///
  /// In es, this message translates to:
  /// **'Circuito lógico'**
  String get logicCircuit;

  /// No description provided for @circuitCommon.
  ///
  /// In es, this message translates to:
  /// **'Común'**
  String get circuitCommon;

  /// No description provided for @circuitNandOnly.
  ///
  /// In es, this message translates to:
  /// **'Solo NAND'**
  String get circuitNandOnly;

  /// No description provided for @circuitNorOnly.
  ///
  /// In es, this message translates to:
  /// **'Solo NOR'**
  String get circuitNorOnly;

  /// No description provided for @circuitSimplified.
  ///
  /// In es, this message translates to:
  /// **'Simplificada'**
  String get circuitSimplified;

  /// No description provided for @circuitOriginal.
  ///
  /// In es, this message translates to:
  /// **'Original'**
  String get circuitOriginal;

  /// No description provided for @circuitCommonSimplifiedDesc.
  ///
  /// In es, this message translates to:
  /// **'Suma de productos mínima con AND, OR y NOT.'**
  String get circuitCommonSimplifiedDesc;

  /// No description provided for @circuitCommonOriginalDesc.
  ///
  /// In es, this message translates to:
  /// **'Sigue la estructura de la expresión tal como la escribiste.'**
  String get circuitCommonOriginalDesc;

  /// No description provided for @circuitNandDesc.
  ///
  /// In es, this message translates to:
  /// **'Forma NAND–NAND: la suma de productos mínima con una sola clase de compuerta.'**
  String get circuitNandDesc;

  /// No description provided for @circuitNorDesc.
  ///
  /// In es, this message translates to:
  /// **'Forma NOR–NOR: el producto de sumas mínimo con una sola clase de compuerta.'**
  String get circuitNorDesc;

  /// No description provided for @circuitZoomHint.
  ///
  /// In es, this message translates to:
  /// **'Pellizca para hacer zoom. Toca una entrada para cambiar su valor.'**
  String get circuitZoomHint;

  /// No description provided for @statGates.
  ///
  /// In es, this message translates to:
  /// **'Compuertas'**
  String get statGates;

  /// No description provided for @statInputs.
  ///
  /// In es, this message translates to:
  /// **'Entradas'**
  String get statInputs;

  /// No description provided for @statOutput.
  ///
  /// In es, this message translates to:
  /// **'Salida'**
  String get statOutput;

  /// No description provided for @editInSimulator.
  ///
  /// In es, this message translates to:
  /// **'Editar en el simulador'**
  String get editInSimulator;

  /// No description provided for @inputs.
  ///
  /// In es, this message translates to:
  /// **'Entradas'**
  String get inputs;

  /// No description provided for @tabExpressions.
  ///
  /// In es, this message translates to:
  /// **'Expresiones'**
  String get tabExpressions;

  /// No description provided for @tabEditable.
  ///
  /// In es, this message translates to:
  /// **'Tabla editable'**
  String get tabEditable;

  /// No description provided for @outputLabel.
  ///
  /// In es, this message translates to:
  /// **'Salida f{index}'**
  String outputLabel(Object index);

  /// No description provided for @expression.
  ///
  /// In es, this message translates to:
  /// **'Expresión'**
  String get expression;

  /// No description provided for @removeOutput.
  ///
  /// In es, this message translates to:
  /// **'Quitar salida'**
  String get removeOutput;

  /// No description provided for @addOutput.
  ///
  /// In es, this message translates to:
  /// **'Agregar salida'**
  String get addOutput;

  /// No description provided for @calculate.
  ///
  /// In es, this message translates to:
  /// **'Calcular'**
  String get calculate;

  /// No description provided for @outputsEquivalent.
  ///
  /// In es, this message translates to:
  /// **'Las {count} salidas son equivalentes: coinciden en todas las filas.'**
  String outputsEquivalent(Object count);

  /// No description provided for @outputsDiffer.
  ///
  /// In es, this message translates to:
  /// **'Las salidas no son equivalentes. Las filas resaltadas son donde difieren.'**
  String get outputsDiffer;

  /// No description provided for @minimalForms.
  ///
  /// In es, this message translates to:
  /// **'Formas mínimas'**
  String get minimalForms;

  /// No description provided for @variables.
  ///
  /// In es, this message translates to:
  /// **'Variables'**
  String get variables;

  /// No description provided for @editableHint.
  ///
  /// In es, this message translates to:
  /// **'Toca un valor de f para alternar entre 0, 1 y X (no importa).'**
  String get editableHint;

  /// No description provided for @allZero.
  ///
  /// In es, this message translates to:
  /// **'Todo en 0'**
  String get allZero;

  /// No description provided for @allOne.
  ///
  /// In es, this message translates to:
  /// **'Todo en 1'**
  String get allOne;

  /// No description provided for @sopMinimal.
  ///
  /// In es, this message translates to:
  /// **'SOP mínima'**
  String get sopMinimal;

  /// No description provided for @posMinimal.
  ///
  /// In es, this message translates to:
  /// **'POS mínima'**
  String get posMinimal;

  /// No description provided for @kmapShort.
  ///
  /// In es, this message translates to:
  /// **'Mapa K'**
  String get kmapShort;

  /// No description provided for @circuit.
  ///
  /// In es, this message translates to:
  /// **'Circuito'**
  String get circuit;

  /// No description provided for @numberSystems.
  ///
  /// In es, this message translates to:
  /// **'Sistemas numéricos'**
  String get numberSystems;

  /// No description provided for @tabConvert.
  ///
  /// In es, this message translates to:
  /// **'Convertir'**
  String get tabConvert;

  /// No description provided for @tabOperate.
  ///
  /// In es, this message translates to:
  /// **'Operar'**
  String get tabOperate;

  /// No description provided for @baseBinary.
  ///
  /// In es, this message translates to:
  /// **'Binario'**
  String get baseBinary;

  /// No description provided for @baseOctal.
  ///
  /// In es, this message translates to:
  /// **'Octal'**
  String get baseOctal;

  /// No description provided for @baseDecimal.
  ///
  /// In es, this message translates to:
  /// **'Decimal'**
  String get baseDecimal;

  /// No description provided for @baseHex.
  ///
  /// In es, this message translates to:
  /// **'Hexadecimal'**
  String get baseHex;

  /// No description provided for @numberIn.
  ///
  /// In es, this message translates to:
  /// **'Número en {base}'**
  String numberIn(Object base);

  /// No description provided for @procedure.
  ///
  /// In es, this message translates to:
  /// **'Procedimiento'**
  String get procedure;

  /// No description provided for @toDecimal.
  ///
  /// In es, this message translates to:
  /// **'{base} → decimal (potencias de {radix})'**
  String toDecimal(Object base, Object radix);

  /// No description provided for @fromDecimal.
  ///
  /// In es, this message translates to:
  /// **'Decimal → {base} (divisiones entre {radix})'**
  String fromDecimal(Object base, Object radix);

  /// No description provided for @twosComplement.
  ///
  /// In es, this message translates to:
  /// **'Complemento a 2'**
  String get twosComplement;

  /// No description provided for @bitsCount.
  ///
  /// In es, this message translates to:
  /// **'{count} bits'**
  String bitsCount(Object count);

  /// No description provided for @twosNegative.
  ///
  /// In es, this message translates to:
  /// **'Se invierten los bits de {value} y se suma 1.'**
  String twosNegative(Object value);

  /// No description provided for @twosPositive.
  ///
  /// In es, this message translates to:
  /// **'Positivo: el bit de signo es 0.'**
  String get twosPositive;

  /// No description provided for @twosOutOfRange.
  ///
  /// In es, this message translates to:
  /// **'No cabe en {bits} bits (rango {min} a {max}).'**
  String twosOutOfRange(Object bits, Object min, Object max);

  /// No description provided for @firstNumber.
  ///
  /// In es, this message translates to:
  /// **'Primer número'**
  String get firstNumber;

  /// No description provided for @secondNumber.
  ///
  /// In es, this message translates to:
  /// **'Segundo número'**
  String get secondNumber;

  /// No description provided for @shiftPositions.
  ///
  /// In es, this message translates to:
  /// **'Posiciones (decimal)'**
  String get shiftPositions;

  /// No description provided for @remainderLine.
  ///
  /// In es, this message translates to:
  /// **'Residuo: {value}'**
  String remainderLine(Object value);

  /// No description provided for @bitwise.
  ///
  /// In es, this message translates to:
  /// **'Bit a bit'**
  String get bitwise;

  /// No description provided for @copyValue.
  ///
  /// In es, this message translates to:
  /// **'Copiar {base}'**
  String copyValue(Object base);

  /// No description provided for @valueCopied.
  ///
  /// In es, this message translates to:
  /// **'{base} copiado'**
  String valueCopied(Object base);

  /// No description provided for @divisionLine.
  ///
  /// In es, this message translates to:
  /// **'{dividend} ÷ {radix} = {quotient}   residuo {remainder}'**
  String divisionLine(
    Object dividend,
    Object radix,
    Object quotient,
    Object remainder,
  );

  /// No description provided for @remaindersUp.
  ///
  /// In es, this message translates to:
  /// **'Residuos de abajo hacia arriba: {digits}'**
  String remaindersUp(Object digits);

  /// No description provided for @opAdd.
  ///
  /// In es, this message translates to:
  /// **'Suma'**
  String get opAdd;

  /// No description provided for @opSubtract.
  ///
  /// In es, this message translates to:
  /// **'Resta'**
  String get opSubtract;

  /// No description provided for @opMultiply.
  ///
  /// In es, this message translates to:
  /// **'Multiplicación'**
  String get opMultiply;

  /// No description provided for @opDivide.
  ///
  /// In es, this message translates to:
  /// **'División entera'**
  String get opDivide;

  /// No description provided for @opBitwise.
  ///
  /// In es, this message translates to:
  /// **'{name} bit a bit'**
  String opBitwise(Object name);

  /// No description provided for @opShiftLeft.
  ///
  /// In es, this message translates to:
  /// **'Desplazar a la izquierda'**
  String get opShiftLeft;

  /// No description provided for @opShiftRight.
  ///
  /// In es, this message translates to:
  /// **'Desplazar a la derecha'**
  String get opShiftRight;

  /// No description provided for @historyClearTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Borrar todo el historial?'**
  String get historyClearTitle;

  /// No description provided for @cannotUndo.
  ///
  /// In es, this message translates to:
  /// **'Esta acción no se puede deshacer.'**
  String get cannotUndo;

  /// No description provided for @cancel.
  ///
  /// In es, this message translates to:
  /// **'Cancelar'**
  String get cancel;

  /// No description provided for @delete.
  ///
  /// In es, this message translates to:
  /// **'Borrar'**
  String get delete;

  /// No description provided for @clearAll.
  ///
  /// In es, this message translates to:
  /// **'Borrar todo'**
  String get clearAll;

  /// No description provided for @historyEmpty.
  ///
  /// In es, this message translates to:
  /// **'Aquí aparecerán las expresiones que resuelvas. Se guardan automáticamente en tu teléfono.'**
  String get historyEmpty;

  /// No description provided for @learn.
  ///
  /// In es, this message translates to:
  /// **'Aprender'**
  String get learn;

  /// No description provided for @logicGates.
  ///
  /// In es, this message translates to:
  /// **'Compuertas lógicas'**
  String get logicGates;

  /// No description provided for @gatesHint.
  ///
  /// In es, this message translates to:
  /// **'Toca una compuerta para ver su tabla de verdad.'**
  String get gatesHint;

  /// No description provided for @booleanLaws.
  ///
  /// In es, this message translates to:
  /// **'Leyes del álgebra de Boole'**
  String get booleanLaws;

  /// No description provided for @lawsHint.
  ///
  /// In es, this message translates to:
  /// **'Cada ley trae un ejemplo que puedes resolver paso a paso.'**
  String get lawsHint;

  /// No description provided for @notation.
  ///
  /// In es, this message translates to:
  /// **'Notación aceptada'**
  String get notation;

  /// No description provided for @tryIt.
  ///
  /// In es, this message translates to:
  /// **'Probar'**
  String get tryIt;

  /// No description provided for @constants.
  ///
  /// In es, this message translates to:
  /// **'Constantes'**
  String get constants;

  /// No description provided for @gateNotDesc.
  ///
  /// In es, this message translates to:
  /// **'Invierte la entrada: 1 se vuelve 0 y 0 se vuelve 1.'**
  String get gateNotDesc;

  /// No description provided for @gateAndDesc.
  ///
  /// In es, this message translates to:
  /// **'Vale 1 solo si todas sus entradas valen 1.'**
  String get gateAndDesc;

  /// No description provided for @gateOrDesc.
  ///
  /// In es, this message translates to:
  /// **'Vale 1 si al menos una entrada vale 1.'**
  String get gateOrDesc;

  /// No description provided for @gateXorDesc.
  ///
  /// In es, this message translates to:
  /// **'Vale 1 cuando las entradas son distintas.'**
  String get gateXorDesc;

  /// No description provided for @gateNandDesc.
  ///
  /// In es, this message translates to:
  /// **'AND negada. Es universal: con ella se construye cualquier circuito.'**
  String get gateNandDesc;

  /// No description provided for @gateNorDesc.
  ///
  /// In es, this message translates to:
  /// **'OR negada. También es universal.'**
  String get gateNorDesc;

  /// No description provided for @gateXnorDesc.
  ///
  /// In es, this message translates to:
  /// **'XOR negada: vale 1 cuando las entradas son iguales.'**
  String get gateXnorDesc;

  /// No description provided for @simulator.
  ///
  /// In es, this message translates to:
  /// **'Simulador'**
  String get simulator;

  /// No description provided for @replaceBoardTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Reemplazar el tablero?'**
  String get replaceBoardTitle;

  /// No description provided for @replaceBoardBody.
  ///
  /// In es, this message translates to:
  /// **'El simulador tiene un circuito guardado. Si cargas el nuevo, se perderá.'**
  String get replaceBoardBody;

  /// No description provided for @keep.
  ///
  /// In es, this message translates to:
  /// **'Conservar'**
  String get keep;

  /// No description provided for @replace.
  ///
  /// In es, this message translates to:
  /// **'Reemplazar'**
  String get replace;

  /// No description provided for @removeConnections.
  ///
  /// In es, this message translates to:
  /// **'Quitar sus conexiones'**
  String get removeConnections;

  /// No description provided for @deletePart.
  ///
  /// In es, this message translates to:
  /// **'Eliminar pieza'**
  String get deletePart;

  /// No description provided for @clearBoardTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Vaciar el tablero?'**
  String get clearBoardTitle;

  /// No description provided for @clearBoardBody.
  ///
  /// In es, this message translates to:
  /// **'Se quitarán todas las piezas.'**
  String get clearBoardBody;

  /// No description provided for @clear.
  ///
  /// In es, this message translates to:
  /// **'Vaciar'**
  String get clear;

  /// No description provided for @partSwitch.
  ///
  /// In es, this message translates to:
  /// **'Interruptor'**
  String get partSwitch;

  /// No description provided for @partLed.
  ///
  /// In es, this message translates to:
  /// **'LED'**
  String get partLed;

  /// No description provided for @partConstant.
  ///
  /// In es, this message translates to:
  /// **'Constante'**
  String get partConstant;

  /// No description provided for @partGate.
  ///
  /// In es, this message translates to:
  /// **'Compuerta {name}'**
  String partGate(Object name);

  /// No description provided for @howToUse.
  ///
  /// In es, this message translates to:
  /// **'Cómo usarlo'**
  String get howToUse;

  /// No description provided for @howToUseTitle.
  ///
  /// In es, this message translates to:
  /// **'Cómo usar el simulador'**
  String get howToUseTitle;

  /// No description provided for @howToUseBody.
  ///
  /// In es, this message translates to:
  /// **'• Agrega piezas desde la barra inferior.\n• Arrastra una pieza para moverla.\n• Toca la salida de una pieza (derecha) y luego una entrada (izquierda) para conectarlas.\n• Toca una entrada conectada para soltar su cable.\n• Toca un interruptor para cambiar su valor.\n• Mantén presionada una pieza para cambiar sus entradas o eliminarla.\n• Pellizca para hacer zoom y arrastra el fondo para moverte.\n\nEl tablero se guarda automáticamente.'**
  String get howToUseBody;

  /// No description provided for @gotIt.
  ///
  /// In es, this message translates to:
  /// **'Entendido'**
  String get gotIt;

  /// No description provided for @clearBoard.
  ///
  /// In es, this message translates to:
  /// **'Vaciar tablero'**
  String get clearBoard;

  /// No description provided for @wireHint.
  ///
  /// In es, this message translates to:
  /// **'Toca la entrada a la que quieres conectar el cable.'**
  String get wireHint;

  /// No description provided for @simulatorEmpty.
  ///
  /// In es, this message translates to:
  /// **'Agrega interruptores, compuertas y un LED desde la barra inferior para empezar.'**
  String get simulatorEmpty;

  /// No description provided for @addPart.
  ///
  /// In es, this message translates to:
  /// **'Agregar {name}'**
  String addPart(Object name);

  /// No description provided for @share.
  ///
  /// In es, this message translates to:
  /// **'Compartir'**
  String get share;

  /// No description provided for @shareText.
  ///
  /// In es, this message translates to:
  /// **'Compartir como texto'**
  String get shareText;

  /// No description provided for @shareImage.
  ///
  /// In es, this message translates to:
  /// **'Compartir como imagen'**
  String get shareImage;

  /// No description provided for @shareFooter.
  ///
  /// In es, this message translates to:
  /// **'Resuelto con BoolLab'**
  String get shareFooter;

  /// No description provided for @shareError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo compartir.'**
  String get shareError;

  /// No description provided for @stepsHeading.
  ///
  /// In es, this message translates to:
  /// **'Pasos'**
  String get stepsHeading;

  /// No description provided for @pro.
  ///
  /// In es, this message translates to:
  /// **'BoolLab Pro'**
  String get pro;

  /// No description provided for @proTitle.
  ///
  /// In es, this message translates to:
  /// **'Estudia sin anuncios'**
  String get proTitle;

  /// No description provided for @proSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Un solo pago y BoolLab queda sin anuncios para siempre.'**
  String get proSubtitle;

  /// No description provided for @proBenefitNoAds.
  ///
  /// In es, this message translates to:
  /// **'Sin banners ni anuncios a pantalla completa'**
  String get proBenefitNoAds;

  /// No description provided for @proBenefitOnce.
  ///
  /// In es, this message translates to:
  /// **'Pago único, sin suscripción'**
  String get proBenefitOnce;

  /// No description provided for @proBenefitRestore.
  ///
  /// In es, this message translates to:
  /// **'Se restaura al reinstalar con la misma cuenta de Google'**
  String get proBenefitRestore;

  /// No description provided for @proBenefitSupport.
  ///
  /// In es, this message translates to:
  /// **'Apoyas el desarrollo de nuevas herramientas'**
  String get proBenefitSupport;

  /// No description provided for @proBuy.
  ///
  /// In es, this message translates to:
  /// **'Comprar por {price}'**
  String proBuy(String price);

  /// No description provided for @proBuyNoPrice.
  ///
  /// In es, this message translates to:
  /// **'Comprar BoolLab Pro'**
  String get proBuyNoPrice;

  /// No description provided for @proRestore.
  ///
  /// In es, this message translates to:
  /// **'Restaurar compra'**
  String get proRestore;

  /// No description provided for @proActive.
  ///
  /// In es, this message translates to:
  /// **'Ya tienes BoolLab Pro'**
  String get proActive;

  /// No description provided for @proActiveBody.
  ///
  /// In es, this message translates to:
  /// **'Gracias por tu apoyo. No verás anuncios en la app.'**
  String get proActiveBody;

  /// No description provided for @proStoreUnavailable.
  ///
  /// In es, this message translates to:
  /// **'Google Play no está disponible en este momento. Revisa tu conexión.'**
  String get proStoreUnavailable;

  /// No description provided for @proPending.
  ///
  /// In es, this message translates to:
  /// **'Procesando la compra…'**
  String get proPending;

  /// No description provided for @proPurchased.
  ///
  /// In es, this message translates to:
  /// **'¡Gracias! Ya tienes BoolLab Pro.'**
  String get proPurchased;

  /// No description provided for @proRestored.
  ///
  /// In es, this message translates to:
  /// **'Compra restaurada.'**
  String get proRestored;

  /// No description provided for @proError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo completar la compra. Intenta de nuevo.'**
  String get proError;

  /// No description provided for @proNotFound.
  ///
  /// In es, this message translates to:
  /// **'No encontramos una compra de BoolLab Pro en esta cuenta.'**
  String get proNotFound;

  /// No description provided for @moreOptions.
  ///
  /// In es, this message translates to:
  /// **'Más opciones'**
  String get moreOptions;

  /// No description provided for @privacyPolicy.
  ///
  /// In es, this message translates to:
  /// **'Política de privacidad'**
  String get privacyPolicy;

  /// No description provided for @adPrivacy.
  ///
  /// In es, this message translates to:
  /// **'Privacidad de anuncios'**
  String get adPrivacy;

  /// No description provided for @linkError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo abrir el enlace.'**
  String get linkError;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'es', 'pt'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'pt':
      return AppLocalizationsPt();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
