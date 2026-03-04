import 'package:flutter/material.dart';
import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/model/auto_send_config.dart';
import 'package:localsend_app/model/auto_send_log.dart';
import 'package:localsend_app/model/persistence/favorite_device.dart';
import 'package:localsend_app/services/auto_send_service.dart';   // ← POPRAWIONY IMPORT (services, nie provider)
import 'package:localsend_app/provider/favorites_provider.dart';
import 'package:localsend_app/provider/settings_provider.dart';
import 'package:refena_flutter/refena_flutter.dart';
import 'package:file_picker/file_picker.dart';

class AutoSendTab extends StatelessWidget {
  const AutoSendTab({super.key});

  @override
  Widget build(BuildContext context) {
    final autoSend = context.watch(settingsProvider.select((s) => s.autoSendConfig));
    final service = context.watch(autoSendServiceProvider);
    final favorites = context.watch(favoritesProvider);

    final hasFavorites = favorites.isNotEmpty;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text('Silent Auto-Send', style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 8),
        Text('Automatyczne wysyłanie plików bez żadnych popupów', style: Theme.of(context).textTheme.bodyMedium),
        const SizedBox(height: 24),

        Card(
          child: SwitchListTile(
            title: const Text('Włącz Silent Auto-Send'),
            subtitle: const Text('Pliki z folderu będą wysyłane automatycznie do wybranego urządzenia'),
            value: autoSend.enabled,
            onChanged: (value) {
              context.notifier(settingsProvider).setAutoSendConfig(autoSend.copyWith(enabled: value));
            },
          ),
        ),

        const Divider(height: 32),

        Card(
          child: ListTile(
            title: const Text('Domyślny odbiorca'),
            subtitle: Text(autoSend.defaultRecipientAlias ?? (hasFavorites ? 'Wybierz z listy ulubionych' : 'Najpierw dodaj urządzenie do ulubionych')),
            trailing: const Icon(Icons.chevron_right),
            enabled: hasFavorites && autoSend.enabled,
            onTap: !hasFavorites || !autoSend.enabled ? null : () => _showRecipientDialog(context, favorites, autoSend),
          ),
        ),

        const Divider(),

        Card(
          child: Column(
            children: [
              ListTile(
                title: const Text('Folder do monitorowania (AutoSend)'),
                subtitle: Text(autoSend.sourceFolder, maxLines: 2, overflow: TextOverflow.ellipsis),
                trailing: const Icon(Icons.folder_open),
                onTap: () => _pickFolder(context, autoSend, isSource: true),
              ),
              const Divider(height: 1),
              ListTile(
                title: const Text('Folder Sent (wysłane pliki)'),
                subtitle: Text(autoSend.sentFolder, maxLines: 2, overflow: TextOverflow.ellipsis),
                trailing: const Icon(Icons.folder_open),
                onTap: () => _pickFolder(context, autoSend, isSource: false),
              ),
            ],
          ),
        ),

        const SizedBox(height: 32),

        if (autoSend.enabled && autoSend.defaultRecipientAlias != null)
          Card(
            color: Colors.green.withValues(alpha: 0.1),
            child: const ListTile(
              leading: Icon(Icons.check_circle, color: Colors.green),
              title: Text('Auto-Send aktywny'),
              subtitle: Text('Oczekuje na pojawienie się wybranego urządzenia w sieci...'),
            ),
          ),

        const Divider(height: 40),

        Text('Logi Auto-Send', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        Container(
          height: 240,
          decoration: BoxDecoration(
            color: Colors.black.withValues(alpha: 0.06),
            borderRadius: BorderRadius.circular(12),
          ),
          child: service.logs.isEmpty
              ? const Center(child: Text('Wrzuć plik do folderu AutoSend – zobaczysz tu logi'))
              : ListView.builder(
                  itemCount: service.logs.length,
                  itemBuilder: (context, i) {
                    final log = service.logs[i];
                    return ListTile(
                      dense: true,
                      leading: Icon(log.isError ? Icons.error : Icons.check_circle, color: log.isError ? Colors.red : Colors.green),
                      title: Text(log.message),
                      subtitle: Text(log.formattedTime),
                    );
                  },
                ),
        ),
      ],
    );
  }

  Future<void> _pickFolder(BuildContext context, AutoSendConfig current, {required bool isSource}) async {
    final result = await FilePicker.platform.getDirectoryPath(
      initialDirectory: isSource ? current.sourceFolder : current.sentFolder,
    );
    if (result != null) {
      final newConfig = isSource
          ? current.copyWith(sourceFolder: result)
          : current.copyWith(sentFolder: result);
      context.notifier(settingsProvider).setAutoSendConfig(newConfig);
    }
  }

  void _showRecipientDialog(BuildContext context, List<FavoriteDevice> favorites, AutoSendConfig current) {
    showDialog(
      context: context,
      builder: (context) => SimpleDialog(
        title: const Text('Wybierz domyślnego odbiorcę'),
        children: favorites.map((device) {
          final isSelected = device.fingerprint == current.defaultRecipientFingerprint;
          return SimpleDialogOption(
            onPressed: () {
              context.notifier(settingsProvider).setAutoSendConfig(
                current.copyWith(
                  defaultRecipientFingerprint: device.fingerprint,
                  defaultRecipientAlias: device.alias,
                ),
              );
              Navigator.pop(context);
            },
            child: ListTile(
              leading: isSelected ? const Icon(Icons.check_circle, color: Colors.green) : const Icon(Icons.person),
              title: Text(device.alias),
              subtitle: Text(device.ip),
            ),
          );
        }).toList(),
      ),
    );
  }
}