import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:isco_bus/core/localization/app_localizations.dart';
import 'package:isco_bus/core/widgets/grediant_button.dart';
import 'package:isco_bus/features/qr_view/presentation/component/qr_widgets.dart';
import 'package:isco_bus/features/supervisor/domain/entities/passenger.dart';

class ReviewScanCard extends StatelessWidget {
  const ReviewScanCard({
    super.key,
    required this.passenger,
    required this.onAccept,
    required this.onReject,
  });

  final Passenger passenger;
  final VoidCallback onAccept;
  final VoidCallback onReject;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final onPrimary = scheme.onPrimary;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Center(
          child: Text(
            l10n.reviewScan,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: kRed,
              fontSize: 15,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        Text(
          l10n.imageCard,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(fontSize: 11, color: scheme.onSurface),
        ),
        const SizedBox(height: 4),
        AspectRatio(
          aspectRatio: 1.9,
          child: passenger['card'].isEmpty
              ? ColoredBox(
                  color: scheme.surfaceContainerHighest,
                  child: Icon(Icons.badge_outlined, size: 48, color: scheme.onSurfaceVariant),
                )
              : Image.memory(base64Decode(passenger['card']), fit: BoxFit.cover),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            CircleAvatar(
              radius: 40,
              backgroundImage: passenger['photo'].isEmpty
                  ? const AssetImage('assets/images/profile_placeholder.png')
                  : MemoryImage(base64Decode(passenger['photo'])) as ImageProvider,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.personalData,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: kRed,
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    passenger.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.bold,
                      color: scheme.onSurface,
                    ),
                  ),
                  Text(
                    passenger['email'],
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 11.5,
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        _field(context, l10n.university, 'university'),
        _pair(
          _field(context, l10n.academicYear, 'year'),
          _field(context, l10n.city, 'city'),
          inset: 24,
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: _field(context, l10n.place, 'place'),
        ),
        _pair(
          _field(context, l10n.remainingDays, 'remainingDays'),
          _field(context, l10n.remainingAmount, 'remainingAmount'),
        ),
        const SizedBox(height: 16),
        _pair(
          GrediantButton(
            height: 40,
            borderRadius: 20,
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            onTap: onAccept,
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                l10n.accept,
                maxLines: 1,
                style: TextStyle(
                  color: onPrimary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          SizedBox(
            height: 40,
            child: TextButton(
              onPressed: onReject,
              style: TextButton.styleFrom(
                backgroundColor: scheme.surfaceContainerHighest,
                foregroundColor: scheme.onSurface,
              ),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(l10n.reject, maxLines: 1),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _pair(Widget a, Widget b, {double inset = 0}) => Padding(
        padding: EdgeInsets.symmetric(horizontal: inset),
        child: Row(
          children: [
            Expanded(child: a),
            const SizedBox(width: 20),
            Expanded(child: b),
          ],
        ),
      );

  String _value(BuildContext context, String key) {
    final value = passenger[key];
    return value.isEmpty ? '—' : value;
  }

  Widget _field(BuildContext context, String label, String key) {
    final scheme = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 8),
        Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(fontSize: 11, color: scheme.onSurface),
        ),
        const SizedBox(height: 4),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            border: Border.all(color: scheme.outline),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            _value(context, key),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(fontSize: 11.5, color: scheme.onSurfaceVariant),
          ),
        ),
      ],
    );
  }
}
