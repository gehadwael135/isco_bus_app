import 'dart:ui' as ui;
import 'package:gal/gal.dart';
import 'package:qr_flutter/qr_flutter.dart';

Future<void> saveQrToGallery(String payload) async {
  const size = 1024.0, margin = 80.0;
  final recorder = ui.PictureRecorder();
  final canvas = ui.Canvas(recorder);
  canvas.drawRect(const ui.Rect.fromLTWH(0, 0, size, size), ui.Paint()..color = const ui.Color(0xFFFFFFFF));
  canvas.translate(margin, margin);
  QrPainter(data: payload, version: QrVersions.auto, gapless: true)
      .paint(canvas, const ui.Size.square(size - margin * 2));
  final image = await recorder.endRecording().toImage(size.toInt(), size.toInt());
  final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
  await Gal.putImageBytes(bytes!.buffer.asUint8List(), name: 'iscobus_qr');
}
