import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:notice_101/core/theme/theme_context.dart';

/// Placeholder notices screen so the app runs during the foundation phase.
class NoticesScreen extends StatelessWidget {
  const NoticesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('notices.title'.tr())),
      body: SafeArea(
        child: Padding(
          padding: context.spacing.screenPadding,
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Container(
                  padding: context.spacing.cardPadding,
                  decoration: BoxDecoration(
                    color: context.colorScheme.primaryContainer,
                    borderRadius: context.radius.large,
                  ),
                  child: Icon(
                    Icons.campaign_outlined,
                    size: context.spacing.xxl,
                    color: context.colorScheme.primary,
                  ),
                ),
                SizedBox(height: context.spacing.lg),
                Text(
                  'notices.placeholder'.tr(),
                  textAlign: TextAlign.center,
                  style: context.typography.body,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
