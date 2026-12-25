import 'package:flutter/material.dart';
import 'package:isco_bus/core/widgets/grediant_button.dart';

class AppPage extends StatelessWidget {
  const AppPage({super.key, required this.title, required this.children});
  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: ListView(padding: const EdgeInsets.all(20), children: [
              Text(title, textAlign: TextAlign.center, style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 20),
              ...children,
            ]),
          ),
        ),
      ),
    );
  }
}

class PrimaryButton extends StatelessWidget {
  const PrimaryButton({super.key, required this.label, required this.onTap});
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(top: 20),
        child: GrediantButton(
          width: double.infinity,
          height: 52,
          borderRadius: 16,
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          onTap: onTap,
          child: Text(label, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        ),
      );
}

class InfoCard extends StatelessWidget {
  const InfoCard({super.key, required this.title, this.subtitle, this.icon, this.onTap});
  final String title;
  final String? subtitle;
  final IconData? icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => Card(
        margin: const EdgeInsets.only(bottom: 12),
        child: ListTile(
          leading: icon == null ? null : Icon(icon, color: Theme.of(context).colorScheme.primary),
          title: Text(title),
          subtitle: subtitle == null ? null : Text(subtitle!),
          onTap: onTap,
        ),
      );
}

class SuccessView extends StatelessWidget {
  const SuccessView({super.key, required this.title, required this.subtitle, required this.button, required this.onTap});
  final String title, subtitle, button;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Scaffold(
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.check_circle, size: 110, color: Theme.of(context).colorScheme.primary),
                const SizedBox(height: 20),
                Text(title, textAlign: TextAlign.center, style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 8),
                Text(subtitle, textAlign: TextAlign.center),
                PrimaryButton(label: button, onTap: onTap),
              ],
            ),
          ),
        ),
      );
}
