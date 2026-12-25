import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:isco_bus/core/localization/app_localizations.dart';
import 'package:isco_bus/core/network/local/package_store.dart';

// an expired package no longer counts
bool get isSubscribed => PackageStore.all().any((p) => p.end.isAfter(DateTime.now()));

void showNotSubscribed(BuildContext context) {
  final message = context.l10n.notSubscribed;
  showGeneralDialog(
    context: context,
    barrierDismissible: true,
    barrierLabel: message,
    barrierColor: Colors.transparent,
    pageBuilder: (dialogContext, _, _) => GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => Navigator.pop(dialogContext),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 4, sigmaY: 4),
        child: Material(
          color: const Color(0xA3000000),
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset('assets/images/662218 1.png', height: 208),
                const SizedBox(height: 16),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 48),
                  child: Text(
                    message,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 25,
                      height: 1.3,
                      fontWeight: FontWeight.w800,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}
