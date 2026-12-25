import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:isco_bus/core/localization/app_localizations.dart';

class ScanCameraBox extends StatefulWidget {
  const ScanCameraBox({super.key, required this.onCode});
  final ValueChanged<String> onCode;

  @override
  State<ScanCameraBox> createState() => _ScanCameraBoxState();
}

class _ScanCameraBoxState extends State<ScanCameraBox> {
  final _controller = MobileScannerController();
  bool _done = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: SizedBox(
        height: 320,
        width: double.infinity,
        child: Stack(
          alignment: Alignment.center,
          children: [
            MobileScanner(
              controller: _controller,
              onDetect: (capture) {
                final code = capture.barcodes.firstOrNull?.rawValue;
                if (_done || code == null) return;
                _done = true;
                widget.onCode(code);
              },
              errorBuilder: (context, error) => Center(
                child: Text(context.l10n.cameraError, textAlign: TextAlign.center),
              ),
            ),
            Container(height: 3, width: 220, color: Colors.red),
            Positioned(
              bottom: 12,
              child: IconButton.filled(
                onPressed: _controller.toggleTorch,
                icon: const Icon(Icons.flashlight_on),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
