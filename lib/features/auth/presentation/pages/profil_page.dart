import 'dart:async';

import 'package:eatik_app/core/config/app_config.dart';
import 'package:eatik_app/core/di/firebase_dependencies.dart';
import 'package:eatik_app/features/auth/presentation/providers/auth_provider.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ProfilPage extends ConsumerWidget {
  const ProfilPage({super.key});

  Future<void> _kirimVerifikasi(BuildContext context, WidgetRef ref) async {
    final messenger = ScaffoldMessenger.of(context);
    final failure = await ref
        .read(authControllerProvider.notifier)
        .kirimVerifikasi();

    messenger.showSnackBar(
      SnackBar(
        content: Text(
          failure?.message ??
              'Email verifikasi dikirim. Periksa kotak masuk kamu.',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scheme = Theme.of(context).colorScheme;
    final sesi = ref.watch(authStateProvider).value;
    final terverifikasi = sesi?.emailTerverifikasi ?? false;
    final token = ref.watch(fcmTokenProvider).value;

    return Scaffold(
      appBar: AppBar(title: const Text('Profil')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card.outlined(
            margin: EdgeInsets.zero,
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.person_outline_rounded),
                  title: Text(sesi?.nama ?? '-'),
                  subtitle: Text(sesi?.email ?? '-'),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: Icon(
                    terverifikasi
                        ? Icons.verified_rounded
                        : Icons.mark_email_unread_outlined,
                    color: terverifikasi ? Colors.green : scheme.error,
                  ),
                  title: Text(
                    terverifikasi
                        ? 'Email terverifikasi'
                        : 'Email belum terverifikasi',
                  ),
                ),
                const Divider(height: 1),
                const ListTile(
                  leading: Icon(Icons.tune_rounded),
                  title: Text('Environment'),
                  subtitle: Text(AppConfig.env),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.notifications_active_outlined),
                  title: const Text('Token FCM'),
                  subtitle: Text(
                    token ?? 'Memuat...',
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  trailing: IconButton(
                    tooltip: 'Salin token',
                    icon: const Icon(Icons.copy_rounded),
                    onPressed: token == null
                        ? null
                        : () => unawaited(
                            Clipboard.setData(ClipboardData(text: token)),
                          ),
                  ),
                ),
              ],
            ),
          ),
          if (!terverifikasi) ...[
            const SizedBox(height: 16),
            OutlinedButton.icon(
              onPressed: () => unawaited(_kirimVerifikasi(context, ref)),
              icon: const Icon(Icons.send_rounded),
              label: const Text('Kirim ulang email verifikasi'),
            ),
            TextButton(
              onPressed: () => unawaited(
                ref.read(authControllerProvider.notifier).segarkan(),
              ),
              child: const Text('Saya sudah verifikasi'),
            ),
          ],
          if (kDebugMode) ...[
            const SizedBox(height: 24),
            Text(
              'Uji Crashlytics (hanya mode debug)',
              style: Theme.of(context).textTheme.labelLarge,
            ),
            const SizedBox(height: 8),
            OutlinedButton.icon(
              onPressed: () => unawaited(
                ref
                    .read(appMonitorProvider)
                    .rekamError(
                      Exception('Uji error non-fatal dari Profil'),
                      StackTrace.current,
                      alasan: 'uji manual',
                    ),
              ),
              icon: const Icon(Icons.bug_report_outlined),
              label: const Text('Catat error non-fatal'),
            ),
            const SizedBox(height: 8),
            OutlinedButton.icon(
              onPressed: ref.read(appMonitorProvider).picuCrash,
              icon: const Icon(Icons.warning_amber_rounded),
              label: const Text('Picu crash fatal'),
            ),
          ],

          const SizedBox(height: 24),
          FilledButton.tonalIcon(
            onPressed: () =>
                unawaited(ref.read(authControllerProvider.notifier).keluar()),
            icon: const Icon(Icons.logout_rounded),
            label: const Text('Keluar'),
            style: FilledButton.styleFrom(
              minimumSize: const Size.fromHeight(52),
              foregroundColor: scheme.error,
            ),
          ),
        ],
      ),
    );
  }
}
