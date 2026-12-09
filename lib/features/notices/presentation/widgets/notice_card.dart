import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:notice_101/core/theme/theme_context.dart';
import 'package:notice_101/core/utils/time_format.dart';
import 'package:notice_101/features/notices/domain/entities/notice.dart';
import 'package:notice_101/features/notices/domain/entities/notice_category.dart';

class NoticeCard extends StatelessWidget {
  const NoticeCard({
    super.key,
    required this.notice,
    required this.expanded,
    required this.onTap,
  });

  final Notice notice;
  final bool expanded;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final bool unread = !notice.isRead;
    final ColorScheme scheme = context.colorScheme;
    final borderColor = unread ? scheme.primary : scheme.outlineVariant;
    final borderWidth = unread ? 1.5 : 1.0;
    final titleStyle = unread
        ? context.typography.cardTitleUnread
        : context.typography.cardTitle.copyWith(color: scheme.onSurfaceVariant);
    final bodyColor = unread ? scheme.onSurface : scheme.onSurfaceVariant;
    final localeCode = context.locale.languageCode;
    final title = localeCode == 'bn' ? notice.titleBn : notice.titleEn;
    final body = localeCode == 'bn' ? notice.bodyBn : notice.bodyEn;
    final categoryLabel = switch (notice.category) {
      NoticeCategory.exams => 'categories.exams'.tr(),
      NoticeCategory.classes => 'categories.classes'.tr(),
      NoticeCategory.general => 'categories.general'.tr(),
    };

    return Semantics(
      button: true,
      label: unread
          ? 'semantics.unread_notice'.tr(
              namedArgs: <String, String>{'title': title},
            )
          : 'semantics.read_notice'.tr(
              namedArgs: <String, String>{'title': title},
            ),
      child: Card(
        margin: context.spacing.cardGap,
        shape: RoundedRectangleBorder(
          borderRadius: context.radius.medium,
          side: BorderSide(color: borderColor, width: borderWidth),
        ),
        child: InkWell(
          borderRadius: context.radius.medium,
          onTap: onTap,
          child: Padding(
            padding: context.spacing.cardPadding,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    if (unread)
                      Padding(
                        padding: EdgeInsets.only(
                          top: 6,
                          right: context.spacing.xs,
                        ),
                        child: Icon(
                          Icons.circle,
                          size: 10,
                          color: scheme.primary,
                        ),
                      ),
                    Expanded(child: Text(title, style: titleStyle)),
                    SizedBox(width: context.spacing.xs),
                    if (unread)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: scheme.primary,
                          borderRadius: context.radius.fullyRounded,
                        ),
                        child: Text(
                          'badge.new'.tr(),
                          style: context.typography.badge,
                        ),
                      ),
                    SizedBox(width: context.spacing.xs),
                    Icon(
                      expanded ? Icons.expand_less : Icons.expand_more,
                      color: scheme.onSurfaceVariant,
                      semanticLabel: expanded
                          ? 'semantics.collapse_notice'.tr()
                          : 'semantics.expand_notice'.tr(),
                    ),
                  ],
                ),
                SizedBox(height: context.spacing.xs),
                Row(
                  children: <Widget>[
                    _MetaChip(label: categoryLabel),
                    SizedBox(width: context.spacing.xs),
                    Text(
                      formatNoticeTime(context, notice.publishedAt),
                      style: context.typography.caption,
                    ),
                  ],
                ),
                SizedBox(height: context.spacing.sm),
                AnimatedSize(
                  duration: const Duration(milliseconds: 180),
                  curve: Curves.easeInOut,
                  alignment: Alignment.topCenter,
                  child: Text(
                    body,
                    style: context.typography.body.copyWith(color: bodyColor),
                    maxLines: expanded ? null : 2,
                    overflow: expanded
                        ? TextOverflow.visible
                        : TextOverflow.ellipsis,
                  ),
                ),
                if (expanded && notice.link != null) ...<Widget>[
                  SizedBox(height: context.spacing.sm),
                  _AttachmentChip(label: 'notices.attachment'.tr()),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _MetaChip extends StatelessWidget {
  const _MetaChip({required this.label});
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: context.colorScheme.surfaceContainerHigh,
        borderRadius: context.radius.fullyRounded,
      ),
      child: Text(
        label,
        style: context.typography.caption.copyWith(fontWeight: FontWeight.w600),
      ),
    );
  }
}

class _AttachmentChip extends StatelessWidget {
  const _AttachmentChip({required this.label});
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: context.colorScheme.primaryContainer,
        borderRadius: context.radius.fullyRounded,
        border: Border.all(
          color: context.colorScheme.primary.withValues(alpha: 0.2),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Icon(Icons.attach_file, size: 16, color: context.colorScheme.primary),
          SizedBox(width: context.spacing.xxs),
          Text(
            label,
            style: context.typography.label.copyWith(
              color: context.colorScheme.primary,
            ),
          ),
        ],
      ),
    );
  }
}
