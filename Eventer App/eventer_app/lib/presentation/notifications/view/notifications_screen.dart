import 'package:flutter/material.dart';
import 'package:eventer_app/core/constants/app_colors.dart';
import 'package:eventer_app/core/constants/app_dimens.dart';
import 'package:eventer_app/core/locale/app_localizations_x.dart';
import 'package:eventer_app/presentation/notifications/view/views/notifications_app_bar.dart';
import 'package:eventer_app/presentation/notifications/view/views/notification_tile.dart';
import 'package:eventer_app/presentation/notifications/viewmodel/notifications_viewmodel.dart';
import 'package:eventer_app/widgets/empty_state.dart';
import 'package:eventer_app/widgets/loading_indicator.dart';

/// Notification screen — Figma-matched layout.
/// Each row: large avatar, bold name + message, timestamp.
/// Some rows have Accept/Reject buttons (invite notifications).
class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  late final NotificationsViewModel _vm;

  @override
  void initState() {
    super.initState();
    _vm = NotificationsViewModel();
  }

  @override
  void dispose() {
    _vm.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: ListenableBuilder(
          listenable: _vm,
          builder: (context, _) {
            return Column(
              children: [
                // ── App bar ─────────────────────────────────────────────
                NotificationsAppBar(
                  onBack: () => Navigator.pop(context),
                ),
                const SizedBox(height: 8),
                // ── List ──────────────────────────────────────────────────
                Expanded(
                  child: _vm.isLoading
                      ? const LoadingIndicator()
                      : _vm.notifications.isEmpty
                          ? EmptyState(
                              title: context.l10n.noNotifications,
                              subtitle: context.l10n.noNotificationsSubtitle,
                            )
                          : ListView.separated(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: AppDimens.pagePadding,
                                  vertical: 8),
                              itemCount: _vm.notifications.length,
                              separatorBuilder: (_, __) =>
                                  const Divider(height: 1),
                              itemBuilder: (_, i) => NotificationTile(
                                  notification: _vm.notifications[i]),
                            ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
