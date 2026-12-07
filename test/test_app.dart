import 'package:algebra_boleana/localization.dart';
import 'package:flutter/material.dart';

/// Pantalla dentro de una app con traducciones, en español por defecto.
Widget localizedApp(Widget home, {Locale locale = const Locale('es')}) =>
    MaterialApp(
      locale: locale,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: home,
    );

/// Fija el idioma de la app completa; las pruebas esperan español.
void useSpanish() => LocaleController.instance.value = const Locale('es');
