import 'package:flutter/material.dart';
import 'package:isco_bus/core/localization/app_localizations.dart';
import 'package:isco_bus/core/responsive/inject_responsive_info.dart';

class PackageDetailsCard extends StatelessWidget {
  const PackageDetailsCard({
    super.key,
    required this.startDate,
    required this.cashText,
    required this.totalTripsText,
    required this.endDateText,
    required this.methodText,
    required this.seatText,
  });
  final String endDateText, methodText, seatText;

  final String startDate;
  final String cashText;
  final String totalTripsText;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final l10n = context.l10n;
    final onCard = Theme.of(context).colorScheme.onPrimary;
    final double iconBox = (0.058.w).clamp(20.0, 26.0);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: 0.04.w,
        vertical: 0.014.h,
      ),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF3A3A3A), Color(0xFF0B0B0B)],
        ),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        children: [
          Text(
            l10n.details,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: textTheme.titleSmall!.copyWith(
              color: onCard,
              fontWeight: FontWeight.w700,
              fontSize: (0.036.w).clamp(13.0, 16.0),
            ),
          ),
          SizedBox(height: 0.01.h),

          
          _DetailRow(
            leading: Icon(
              Icons.calendar_today_outlined,
              size: iconBox * 0.8,
              color: onCard,
            ),
            iconBox: iconBox,
            title: Text(
              l10n.subscriptionStartDate,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: _titleStyle(context),
            ),
            subtitle: startDate,
            extra: endDateText,
          ),
          _divider(),

         
          _DetailRow(
            iconBox: iconBox,
            leading: Container(
              width: iconBox,
              height: iconBox * 0.7,
              decoration: BoxDecoration(
                color: const Color(0xFF8BD85F),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Icon(
                Icons.attach_money,
                size: iconBox * 0.5,
                color: Colors.black54,
              ),
            ),
            title: _labelValue(context, cashText),
            extra: methodText,
          ),
          _divider(),

         
          _DetailRow(
            iconBox: iconBox,
            leading: Container(
              width: iconBox * 0.8,
              height: iconBox * 0.8,
              decoration: BoxDecoration(
                color: Colors.grey.shade700,
                borderRadius: BorderRadius.circular(4),
              ),
              child: Icon(
                Icons.add,
                size: iconBox * 0.55,
                color: onCard.withValues(alpha: 0.7),
              ),
            ),
            title: _labelValue(context, totalTripsText),
            extra: seatText,
          ),
        ],
      ),
    );
  }

  TextStyle _titleStyle(BuildContext context) => TextStyle(
        color: Theme.of(context).colorScheme.onPrimary,
        fontWeight: FontWeight.w600,
        fontSize: (0.03.w).clamp(11.0, 13.5),
      );


  Widget _labelValue(BuildContext context, String text) {
    final i = text.indexOf(':');
    if (i == -1) {
      return Text(text, style: _titleStyle(context));
    }
    return RichText(
      text: TextSpan(
        children: [
          TextSpan(text: text.substring(0, i + 1), style: _titleStyle(context)),
          TextSpan(
            text: text.substring(i + 1),
            style: TextStyle(
              color: Colors.grey.shade400,
              fontSize: (0.03.w).clamp(11.0, 13.5),
            ),
          ),
        ],
      ),
    );
  }

  Widget _divider() => Divider(
        color: Colors.white24,
        thickness: 0.6,
        height: (0.02.h).clamp(10.0, 18.0),
      );
}

class _DetailRow extends StatefulWidget {
  const _DetailRow({
    required this.leading,
    required this.title,
    required this.iconBox,
    this.subtitle,
    required this.extra,
  });
  final String extra;

  final Widget leading;
  final Widget title;
  final double iconBox;
  final String? subtitle;

  @override
  State<_DetailRow> createState() => _DetailRowState();
}

class _DetailRowState extends State<_DetailRow> {
  bool _open = false;

  @override
  Widget build(BuildContext context) {
    final _DetailRow(:leading, :title, :iconBox, :subtitle, :extra) = widget;
    return InkWell(
      onTap: () => setState(() => _open = !_open),
      child: Padding(
      padding: EdgeInsets.symmetric(vertical: 0.004.h),
      child: Row(
        children: [
          SizedBox(
            width: iconBox,
            child: Align(alignment: Alignment.centerLeft, child: leading),
          ),
          SizedBox(width: 0.025.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                title,
                if (_open) Text(extra, style: TextStyle(color: Colors.grey.shade400, fontSize: 12)),
                if (subtitle != null) ...[
                  SizedBox(height: 0.003.h),
                  Padding(
                    padding: EdgeInsets.only(left: 0.0.w),
                    child: Text(
                      subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: Colors.grey.shade500,
                        fontSize: (0.027.w).clamp(9.5, 12.0),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
          Icon(
            _open ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
            size: (0.05.w).clamp(18.0, 24.0),
            color: Theme.of(context).colorScheme.onPrimary,
          ),
        ],
      ),
    ),
    );
  }
}


class BusTopViewSection extends StatelessWidget {
  const BusTopViewSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.only(top: 0.01.h, bottom: 0.07.h),
      
      child: Image.asset(
        'assets/images/bus_top_view.png',
        width: double.infinity,
        fit: BoxFit.fitWidth,
        errorBuilder: (context, error, stackTrace) => SizedBox(
          height: (0.2.h).clamp(95.0, 145.0),
          child: Center(
            child: Icon(
              Icons.directions_bus,
              size: 40,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
        ),
      ),
    );
  }
}