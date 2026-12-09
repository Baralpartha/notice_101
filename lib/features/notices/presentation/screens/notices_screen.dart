import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:notice_101/core/errors/app_failure.dart';
import 'package:notice_101/core/theme/theme_context.dart';
import 'package:notice_101/features/notices/domain/entities/notice.dart';
import 'package:notice_101/features/notices/domain/entities/notice_category.dart';
import 'package:notice_101/features/notices/presentation/providers/notices_controller.dart';
import 'package:notice_101/features/notices/presentation/providers/notices_debug_controls.dart';
import 'package:notice_101/features/notices/presentation/widgets/notice_card.dart';
import 'package:notice_101/features/notices/presentation/widgets/notice_skeleton.dart';

class NoticesScreen extends ConsumerWidget {
  const NoticesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AsyncValue<NoticesState> state = ref.watch(noticesControllerProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text('notices.title'.tr()),
        actions: <Widget>[
          TextButton(
            onPressed: () async {
              final AppFailure? failure = await ref
                  .read(noticesControllerProvider.notifier)
                  .markAllRead();
              if (failure != null && context.mounted) {
                _showSaveFailed(
                  context,
                  ref,
                  () => ref
                      .read(noticesControllerProvider.notifier)
                      .markAllRead(),
                );
              }
            },
            child: Text('actions.markAllRead'.tr()),
          ),
          _LanguageToggle(),
          if (kDebugMode) _DebugMenu(),
          SizedBox(width: context.spacing.xs),
        ],
      ),
      body: SafeArea(
        child: state.when(
          loading: () => const NoticeSkeletonList(),
          error: (Object error, StackTrace stackTrace) => _ErrorState(
            onRetry: () =>
                ref.read(noticesControllerProvider.notifier).refresh(),
          ),
          data: (NoticesState data) => _NoticesBody(data: data),
        ),
      ),
    );
  }

  static void _showSaveFailed(
    BuildContext context,
    WidgetRef ref,
    Future<AppFailure?> Function() retry,
  ) {
    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(
        content: Text('snackbar.saveFailed'.tr()),
        action: SnackBarAction(
          label: 'snackbar.retry'.tr(),
          onPressed: () async {
            final AppFailure? result = await retry();
            if (result != null && context.mounted) {
              _showSaveFailed(context, ref, retry);
            }
          },
        ),
      ),
    );
  }
}

class _NoticesBody extends ConsumerWidget {
  const _NoticesBody({required this.data});
  final NoticesState data;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final List<Notice> filtered = _filtered(data);
    final int unreadCount = data.notices.where((Notice n) => !n.isRead).length;
    return RefreshIndicator(
      onRefresh: () => ref.read(noticesControllerProvider.notifier).refresh(),
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: context.spacing.screenPadding,
        children: <Widget>[
          _FilterRow(unreadCount: unreadCount, data: data),
          SizedBox(height: context.spacing.sm),
          _CategoryRow(selected: data.category),
          SizedBox(height: context.spacing.md),
          if (filtered.isEmpty)
            _EmptyState(
              isUnreadFilter:
                  data.filter == NoticeFilter.unread || data.category != null,
            )
          else
            ...filtered.map(
              (Notice notice) => Dismissible(
                key: ValueKey<String>(notice.id),
                direction: DismissDirection.endToStart,
                confirmDismiss: (DismissDirection direction) async {
                  final bool makeRead = !notice.isRead;
                  final AppFailure? failure = await ref
                      .read(noticesControllerProvider.notifier)
                      .setRead(notice.id, makeRead);
                  if (context.mounted) {
                    if (failure != null) {
                      NoticesScreen._showSaveFailed(
                        context,
                        ref,
                        () => ref
                            .read(noticesControllerProvider.notifier)
                            .setRead(notice.id, makeRead),
                      );
                    } else {
                      final messenger = ScaffoldMessenger.of(context);
                      messenger.hideCurrentSnackBar();
                      messenger.showSnackBar(
                        SnackBar(
                          content: Text(
                            makeRead
                                ? 'snackbar.marked_read'.tr()
                                : 'snackbar.marked_unread'.tr(),
                          ),
                          action: SnackBarAction(
                            label: 'snackbar.undo'.tr(),
                            onPressed: () => ref
                                .read(noticesControllerProvider.notifier)
                                .setRead(notice.id, !makeRead),
                          ),
                        ),
                      );
                    }
                  }
                  return false;
                },
                background: Container(
                  alignment: Alignment.centerRight,
                  padding: EdgeInsets.symmetric(horizontal: context.spacing.lg),
                  decoration: BoxDecoration(
                    color: context.colorScheme.primaryContainer,
                    borderRadius: context.radius.medium,
                  ),
                  child: Icon(
                    notice.isRead
                        ? Icons.mark_email_unread_outlined
                        : Icons.mark_email_read_outlined,
                    color: context.colorScheme.primary,
                  ),
                ),
                child: NoticeCard(
                  notice: notice,
                  expanded: data.expandedId == notice.id,
                  onTap: () async {
                    final AppFailure? failure = await ref
                        .read(noticesControllerProvider.notifier)
                        .toggleExpanded(notice.id);
                    if (failure != null && context.mounted) {
                      NoticesScreen._showSaveFailed(
                        context,
                        ref,
                        () => ref
                            .read(noticesControllerProvider.notifier)
                            .markRead(notice.id),
                      );
                    }
                  },
                ),
              ),
            ),
        ],
      ),
    );
  }

  List<Notice> _filtered(NoticesState data) {
    return data.notices.where((Notice n) {
      if (data.filter == NoticeFilter.unread && n.isRead) return false;
      if (data.category != null && n.category != data.category) return false;
      return true;
    }).toList();
  }
}

class _FilterRow extends ConsumerWidget {
  const _FilterRow({required this.unreadCount, required this.data});
  final int unreadCount;
  final NoticesState data;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final String unreadLabel = unreadCount > 99 ? '99+' : '$unreadCount';
    return Wrap(
      spacing: context.spacing.xs,
      runSpacing: context.spacing.xs,
      children: <Widget>[
        ChoiceChip(
          label: Text('filters.all'.tr()),
          selected: data.filter == NoticeFilter.all,
          onSelected: (_) => ref
              .read(noticesControllerProvider.notifier)
              .setFilter(NoticeFilter.all),
          showCheckmark: true,
        ),
        ChoiceChip(
          label: Row(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Text('filters.unread'.tr()),
              if (unreadCount > 0) ...<Widget>[
                SizedBox(width: context.spacing.xxs),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: context.colorScheme.primary,
                    borderRadius: context.radius.fullyRounded,
                  ),
                  child: Text(unreadLabel, style: context.typography.badge),
                ),
              ],
            ],
          ),
          selected: data.filter == NoticeFilter.unread,
          onSelected: (_) => ref
              .read(noticesControllerProvider.notifier)
              .setFilter(NoticeFilter.unread),
          showCheckmark: true,
        ),
      ],
    );
  }
}

class _CategoryRow extends ConsumerWidget {
  const _CategoryRow({required this.selected});
  final NoticeCategory? selected;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    Widget chip(String label, NoticeCategory? value) {
      final bool isSelected = selected == value;
      return Padding(
        padding: EdgeInsets.only(right: context.spacing.xs),
        child: ChoiceChip(
          label: Text(label),
          selected: isSelected,
          onSelected: (_) => ref
              .read(noticesControllerProvider.notifier)
              .setCategory(isSelected ? null : value),
          showCheckmark: true,
        ),
      );
    }

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: <Widget>[
          chip('categories.all'.tr(), null),
          chip('categories.exams'.tr(), NoticeCategory.exams),
          chip('categories.classes'.tr(), NoticeCategory.classes),
          chip('categories.general'.tr(), NoticeCategory.general),
        ],
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({required this.isUnreadFilter});
  final bool isUnreadFilter;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: context.spacing.xxl),
      child: Column(
        children: <Widget>[
          Icon(
            Icons.inbox_outlined,
            size: 56,
            color: context.colorScheme.primary,
          ),
          SizedBox(height: context.spacing.lg),
          Text(
            isUnreadFilter
                ? 'notices.all_caught_up_title'.tr()
                : 'notices.empty_title'.tr(),
            style: context.typography.sectionTitle,
            textAlign: TextAlign.center,
          ),
          SizedBox(height: context.spacing.xs),
          Text(
            isUnreadFilter
                ? 'notices.all_caught_up_body'.tr()
                : 'notices.empty_body'.tr(),
            style: context.typography.body.copyWith(
              color: context.colorScheme.onSurfaceVariant,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class _ErrorState extends StatelessWidget {
  const _ErrorState({required this.onRetry});
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: context.spacing.screenPadding,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Icon(
              Icons.cloud_off_outlined,
              size: 56,
              color: context.colorScheme.error,
            ),
            SizedBox(height: context.spacing.lg),
            Text(
              'error.title'.tr(),
              style: context.typography.sectionTitle,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: context.spacing.xs),
            Text(
              'error.load_body'.tr(),
              style: context.typography.body.copyWith(
                color: context.colorScheme.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: context.spacing.lg),
            FilledButton(onPressed: onRetry, child: Text('error.retry'.tr())),
          ],
        ),
      ),
    );
  }
}

class _LanguageToggle extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final bool isBn = context.locale.languageCode == 'bn';
    return TextButton(
      onPressed: () async {
        final Locale next = isBn ? const Locale('en') : const Locale('bn');
        await context.setLocale(next);
      },
      child: Text(isBn ? 'language.english'.tr() : 'language.bangla'.tr()),
    );
  }
}

class _DebugMenu extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controls = ref.watch(noticesDebugControlsProvider);
    if (controls == null) return const SizedBox.shrink();
    return PopupMenuButton<String>(
      icon: const Icon(Icons.bug_report_outlined),
      tooltip: 'notices.debug'.tr(),
      onSelected: (String value) {
        if (value == 'load') controls.failNextLoad();
        if (value == 'save') controls.failNextSave();
      },
      itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
        PopupMenuItem<String>(
          value: 'load',
          child: Text('notices.fail_next_load'.tr()),
        ),
        PopupMenuItem<String>(
          value: 'save',
          child: Text('notices.fail_next_save'.tr()),
        ),
      ],
    );
  }
}
