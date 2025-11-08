import 'package:flutter/material.dart';
import 'package:agenda_ai/generated/app_localizations.dart';

class NotificationSettingsScreen extends StatelessWidget {
  const NotificationSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(AppLocalizations.of(context)!.notificationSettingsTitle)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            SwitchListTile(
              title: Text(AppLocalizations.of(context)!.generalNotifications),
              subtitle: Text(AppLocalizations.of(context)!.enableAllNotificationsSubtitle),
              value: true,
              onChanged: (value) {
                // Implementar lógica
              },
            ),
            // Más opciones de configuración...
          ],
        ),
      ),
    );
  }
}
