import 'package:flutter/material.dart';

const kRed = Color(0xFFFF0D05);
const kDarkRed = Color(0xFF2E0000);

BoxDecoration softCard(BuildContext context, [double r = 14]) {
  final scheme = Theme.of(context).colorScheme;
  final isDark = Theme.of(context).brightness == Brightness.dark;
  return BoxDecoration(
    color: scheme.surface,
    borderRadius: BorderRadius.circular(r),
    boxShadow: [
      BoxShadow(
        color: Colors.black.withValues(alpha: isDark ? 0.35 : 0.06),
        blurRadius: 16,
      ),
    ],
  );
}

class ContourPainter extends CustomPainter {
  const ContourPainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..color = color;
    canvas.clipRect(Offset.zero & size);
    for (int i = 1; i <= 16; i++) {
      final d = i * size.width * 0.065;
      canvas.drawPath(
        Path()
          ..moveTo(size.width - d * 1.5, 0)
          ..cubicTo(size.width - d, d * 0.5, size.width - d * 0.4, d * 0.4, size.width, d),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant ContourPainter oldDelegate) =>
      oldDelegate.color != color;
}

class CodeField extends StatefulWidget {
  const CodeField({super.key, required this.label, this.controller, this.value, this.onSubmitted});

  final String label;
  final TextEditingController? controller;
  final String? value;
  final ValueChanged<String>? onSubmitted;

  @override
  State<CodeField> createState() => _CodeFieldState();
}

class _CodeFieldState extends State<CodeField> {
  bool hidden = true;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final style = TextStyle(color: scheme.onSurface, fontSize: 13);
    final eye = IconButton(
      onPressed: () => setState(() => hidden = !hidden),
      icon: Icon(
        hidden ? Icons.visibility_outlined : Icons.visibility_off_outlined,
        size: 18,
        color: scheme.onSurface,
      ),
    );

    return Container(
      height: 50,
      padding: const EdgeInsetsDirectional.only(start: 14),
      decoration: softCard(context),
      child: widget.controller != null
          ? TextField(
              controller: widget.controller,
              obscureText: hidden,
              onSubmitted: widget.onSubmitted,
              textInputAction: TextInputAction.done,
              style: style,
              decoration: InputDecoration(
                hintText: widget.label,
                hintStyle: style,
                border: InputBorder.none,
                suffixIcon: eye,
              ),
            )
          : Row(
              children: [
                Flexible(
                  child: Text(
                    widget.label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: style,
                  ),
                ),
                const Spacer(),
                Text(hidden ? '••••••' : widget.value ?? '', style: style),
                eye,
              ],
            ),
    );
  }
}

class ActionCard extends StatelessWidget {
  const ActionCard({super.key, required this.icon, required this.label, required this.onTap});

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: softCard(context),
          child: Column(
            children: [
              Icon(icon, color: kRed, size: 20),
              const SizedBox(height: 6),
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(color: scheme.onSurface, fontSize: 12),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
