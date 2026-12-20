import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../core/app_strings.dart';
import '../providers/app_providers.dart';
import '../theme/app_theme.dart';

class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key});

  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> {
  String? _connectionStatus;

  void _editProfileName(String current) {
    final ctrl = TextEditingController(text: current);
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Edit Explorer Name'),
        content: TextField(
          controller: ctrl,
          decoration: const InputDecoration(labelText: 'Display Name'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              if (ctrl.text.trim().isNotEmpty) {
                await ref
                    .read(settingsProvider.notifier)
                    .setDisplayName(ctrl.text.trim());
              }
              if (ctx.mounted) Navigator.pop(ctx);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  void _editBackendUrl(String current) {
    final ctrl = TextEditingController(text: current);
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('C++ Backend Server URL'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Use http://10.0.2.2:8080 for Android Emulator, or your PC LAN IP (e.g. http://192.168.1.10:8080) for a physical device.',
              style: TextStyle(fontSize: 12),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: ctrl,
              decoration: const InputDecoration(labelText: 'Backend URL'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              final url = ctrl.text.trim();
              if (url.isNotEmpty) {
                await ref.read(settingsProvider.notifier).setBackendUrl(url);
                ref.invalidate(catalogProvider);
              }
              if (ctx.mounted) Navigator.pop(ctx);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final settings = ref.watch(settingsProvider);
    final strings = AppStrings(settings.languageCode);

    return Scaffold(
      appBar: AppBar(title: Text(strings.settings)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: MuseoraColors.heritageBrown,
                child: Icon(Icons.person, color: MuseoraColors.ivoryCream),
              ),
              title: Text(settings.displayName),
              subtitle: Text('ID: ${settings.installationId}'),
              trailing: IconButton(
                icon: const Icon(Icons.edit_outlined),
                onPressed: () => _editProfileName(settings.displayName),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: Column(
              children: [
                SwitchListTile(
                  title: const Text('Dark Mode'),
                  subtitle: const Text('Museum gallery night theme'),
                  value: settings.isDarkMode,
                  onChanged: (v) =>
                      ref.read(settingsProvider.notifier).toggleDarkMode(v),
                ),
                const Divider(height: 1),
                ListTile(
                  title: const Text('Language / மொழி'),
                  subtitle: Text(settings.languageCode == 'ta'
                      ? 'தமிழ் (Tamil)'
                      : 'English'),
                  trailing: SegmentedButton<String>(
                    segments: const [
                      ButtonSegment(value: 'en', label: Text('EN')),
                      ButtonSegment(value: 'ta', label: Text('தமிழ்')),
                    ],
                    selected: {settings.languageCode},
                    onSelectionChanged: (sel) => ref
                        .read(settingsProvider.notifier)
                        .setLanguage(sel.first),
                  ),
                ),
                const Divider(height: 1),
                SwitchListTile(
                  title: const Text('Learning Reminders'),
                  subtitle: const Text('Daily museum activity notifications'),
                  value: settings.notificationsEnabled,
                  onChanged: (v) => ref
                      .read(settingsProvider.notifier)
                      .toggleNotifications(v),
                ),
                const Divider(height: 1),
                SwitchListTile(
                  title: const Text('Offline Mode'),
                  subtitle: const Text('Use bundled SQLite & JSON data only'),
                  value: settings.offlineMode,
                  onChanged: (v) {
                    ref.read(settingsProvider.notifier).toggleOfflineMode(v);
                    ref.invalidate(catalogProvider);
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.dns_outlined),
                  title: const Text('C++ Backend URL'),
                  subtitle: Text(settings.backendUrl),
                  trailing: const Icon(Icons.edit_outlined),
                  onTap: () => _editBackendUrl(settings.backendUrl),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                  child: Row(
                    children: [
                      ElevatedButton.icon(
                        icon: const Icon(Icons.wifi_tethering),
                        label: const Text('Test C++ API'),
                        onPressed: () async {
                          final ok =
                              await ref.read(apiServiceProvider).checkHealth();
                          if (mounted) {
                            setState(() {
                              _connectionStatus = ok
                                  ? 'Connected to C++ Crow REST API'
                                  : 'Backend unreachable (Offline mode active)';
                            });
                          }
                        },
                      ),
                      const SizedBox(width: 12),
                      if (_connectionStatus != null)
                        Expanded(
                          child: Text(
                            _connectionStatus!,
                            style: const TextStyle(fontSize: 12),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.emoji_events_outlined),
                  title: const Text('Progress & Achievements'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => context.push('/progress'),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.restart_alt, color: Colors.red),
                  title: const Text('Reset Learning Progress'),
                  onTap: () async {
                    final confirm = await showDialog<bool>(
                      context: context,
                      builder: (ctx) => AlertDialog(
                        title: const Text('Reset Progress?'),
                        content: const Text(
                            'This will clear completed activities and quiz history.'),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(ctx, false),
                            child: const Text('Cancel'),
                          ),
                          ElevatedButton(
                            onPressed: () => Navigator.pop(ctx, true),
                            child: const Text('Reset'),
                          ),
                        ],
                      ),
                    );
                    if (confirm == true) {
                      final messenger = ScaffoldMessenger.of(context);
                      await ref.read(progressProvider.notifier).resetAll();
                      if (mounted) {
                        messenger.showSnackBar(
                          const SnackBar(
                              content: Text('Learning progress reset.')),
                        );
                      }
                    }
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          const Card(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('About Museora',
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  SizedBox(height: 6),
                  Text(
                    'Museora — Cultural Museum Activity Book\n'
                    'Project ID: 2526J0837 | Class: II B.Sc.IT - A\n'
                    'Version: 1.0.0\n\n'
                    'Privacy: Personal notes, bookmarks, and progress are stored locally on your device and isolated per installation ID when synced to the C++ backend.',
                    style: TextStyle(fontSize: 13, height: 1.45),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
