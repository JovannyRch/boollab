import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:share_plus/share_plus.dart';

import 'localization.dart';

/// Contenido a compartir: texto, una imagen PNG o ambos.
class SharePayload {
  const SharePayload({this.text, this.png, this.fileName = 'algebra.png'});

  final String? text;
  final Uint8List? png;
  final String fileName;
}

typedef ShareHandler = Future<void> Function(SharePayload payload);

class Sharing {
  /// Se reemplaza en pruebas para no depender de la plataforma.
  static ShareHandler handler = _platformShare;

  static Future<void> _platformShare(SharePayload payload) async {
    final png = payload.png;
    await SharePlus.instance.share(
      ShareParams(
        text: payload.text,
        files: png == null
            ? null
            : [XFile.fromData(png, mimeType: 'image/png')],
        fileNameOverrides: png == null ? null : [payload.fileName],
      ),
    );
  }

  /// Muestra las opciones disponibles (texto y/o imagen) y comparte la
  /// elegida. Con una sola opción, comparte directamente.
  static Future<void> show(
    BuildContext context, {
    String Function()? text,
    Future<Uint8List> Function()? image,
    String fileName = 'algebra.png',
  }) async {
    final l = context.l;
    final messenger = ScaffoldMessenger.of(context);
    var choice = text != null && image == null ? 'text' : null;
    if (text == null && image != null) choice = 'image';
    choice ??= await showModalBottomSheet<String>(
      context: context,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.notes_rounded),
              title: Text(l.shareText),
              onTap: () => Navigator.pop(context, 'text'),
            ),
            ListTile(
              leading: const Icon(Icons.image_outlined),
              title: Text(l.shareImage),
              onTap: () => Navigator.pop(context, 'image'),
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
    if (choice == null) return;
    try {
      if (choice == 'text') {
        await handler(SharePayload(text: '${text!()}\n\n${l.shareFooter}'));
      } else {
        await handler(SharePayload(png: await image!(), fileName: fileName));
      }
    } on Object catch (error) {
      debugPrint('No se pudo compartir: $error');
      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(l.shareError)));
    }
  }
}

/// Línea de una tarjeta de texto para compartir como imagen.
class CardLine {
  const CardLine(
    this.text, {
    this.size = 15,
    this.bold = false,
    this.muted = false,
    this.mono = false,
    this.gap = 6,
  });

  final String text;
  final double size;
  final bool bold;
  final bool muted;
  final bool mono;

  /// Espacio antes de la línea.
  final double gap;
}

const _ink = Color(0xFF111111);
const _muted = Color(0xFF6B7280);
const _padding = 28.0;

TextPainter _layoutText(CardLine line, double maxWidth) => TextPainter(
  text: TextSpan(
    text: line.text,
    style: TextStyle(
      fontSize: line.size,
      height: 1.4,
      fontWeight: line.bold ? FontWeight.w700 : FontWeight.w400,
      fontFamily: line.mono ? 'monospace' : null,
      color: line.muted ? _muted : _ink,
    ),
  ),
  textDirection: TextDirection.ltr,
)..layout(maxWidth: maxWidth);

/// Imagen con título, contenido opcional dibujado por [content] y pie.
/// Sirve para resultados en texto, circuitos y tableros.
Future<Uint8List> renderCard({
  required List<CardLine> lines,
  required String footer,
  Size contentSize = Size.zero,
  void Function(Canvas canvas, Size size)? content,
  double width = 420,
  double pixelRatio = 3,
}) async {
  final innerWidth = math.max(width, contentSize.width);
  final texts = [for (final line in lines) _layoutText(line, innerWidth)];
  final footerText = _layoutText(
    CardLine(footer, size: 12, muted: true),
    innerWidth,
  );
  var height = _padding;
  for (var i = 0; i < texts.length; i++) {
    height += (i == 0 ? 0 : lines[i].gap) + texts[i].height;
  }
  if (content != null) height += 16 + contentSize.height;
  height += 20 + footerText.height + _padding;
  final size = Size(innerWidth + _padding * 2, height);

  final recorder = ui.PictureRecorder();
  final canvas = Canvas(recorder)..scale(pixelRatio);
  canvas.drawRect(Offset.zero & size, Paint()..color = Colors.white);
  var y = _padding;
  for (var i = 0; i < texts.length; i++) {
    y += i == 0 ? 0 : lines[i].gap;
    texts[i].paint(canvas, Offset(_padding, y));
    y += texts[i].height;
  }
  if (content != null) {
    y += 16;
    canvas.save();
    canvas.translate(_padding, y);
    content(canvas, contentSize);
    canvas.restore();
    y += contentSize.height;
  }
  y += 20;
  footerText.paint(canvas, Offset(_padding, y));

  final image = await recorder.endRecording().toImage(
    (size.width * pixelRatio).ceil(),
    (size.height * pixelRatio).ceil(),
  );
  final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
  image.dispose();
  return bytes!.buffer.asUint8List();
}

/// Imagen de un widget envuelto en [RepaintBoundary] con la clave [key].
Future<ui.Image> captureImage(GlobalKey key, {double pixelRatio = 3}) {
  final boundary =
      key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
  return boundary.toImage(pixelRatio: pixelRatio);
}

/// Captura un widget envuelto en [RepaintBoundary] con la clave [key].
Future<Uint8List> captureBoundary(
  GlobalKey key, {
  double pixelRatio = 3,
}) async {
  final boundary =
      key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
  final image = await boundary.toImage(pixelRatio: pixelRatio);
  final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
  image.dispose();
  return bytes!.buffer.asUint8List();
}

/// Tabla de verdad en texto alineado, para compartir.
String truthTableText(
  List<String> variables,
  Map<String, List<bool?>> columns,
) {
  final header = [...variables, ...columns.keys];
  final widths = [for (final h in header) math.max(1, h.length)];
  String row(List<String> cells) => [
    for (var i = 0; i < cells.length; i++) cells[i].padRight(widths[i]),
  ].join(' │ ');
  final lines = [
    row(header),
    widths.map((w) => '─' * w).join('─┼─'),
    for (var r = 0; r < 1 << variables.length; r++)
      row([
        for (var i = 0; i < variables.length; i++)
          r & (1 << (variables.length - i - 1)) != 0 ? '1' : '0',
        for (final column in columns.values)
          switch (column[r]) {
            true => '1',
            false => '0',
            null => 'X',
          },
      ]),
  ];
  return lines.join('\n');
}
