import 'package:qr_flutter/qr_flutter.dart';
import 'package:flutter/material.dart';
import 'package:isco_bus/core/responsive/inject_responsive_info.dart';

class QrMatrixBox extends StatelessWidget {
  const QrMatrixBox({super.key, required this.payload, this.sizeFactor = 0.46});

  final String payload;
  final double sizeFactor;

  @override
  Widget build(BuildContext context) {
    final double size = (sizeFactor.w).clamp(150.0, 250.0);

    return Container(
      width: size,
      height: size,
      color: Colors.white,
      padding: const EdgeInsets.all(8),
      child: QrImageView(data: payload, padding: EdgeInsets.zero, backgroundColor: Colors.white),
    );
  }
}
