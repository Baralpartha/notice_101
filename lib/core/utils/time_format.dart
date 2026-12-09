import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/widgets.dart';

String formatNoticeTime(BuildContext context, DateTime time) {
  final DateTime now = DateTime.now();
  final Duration diff = now.difference(time);
  final bool isBn = context.locale.languageCode == 'bn';
  String localizeDigits(String input) {
    if (!isBn) return input;
    const Map<String, String> map = <String, String>{
      '0': '০',
      '1': '১',
      '2': '২',
      '3': '৩',
      '4': '৪',
      '5': '৫',
      '6': '৬',
      '7': '৭',
      '8': '৮',
      '9': '৯',
    };
    return input.split('').map((String c) => map[c] ?? c).join();
  }

  if (diff.inMinutes < 1) return 'time.just_now'.tr();
  if (diff.inMinutes < 60) {
    return 'time.minutes_ago'.tr(
      namedArgs: <String, String>{'count': localizeDigits('${diff.inMinutes}')},
    );
  }
  if (diff.inHours < 24 && now.day == time.day) {
    return 'time.hours_ago'.tr(
      namedArgs: <String, String>{'count': localizeDigits('${diff.inHours}')},
    );
  }
  final DateTime yesterday = now.subtract(const Duration(days: 1));
  if (time.year == yesterday.year &&
      time.month == yesterday.month &&
      time.day == yesterday.day) {
    return 'time.yesterday'.tr();
  }
  final DateFormat format = DateFormat('EEE', context.locale.toString());
  return format.format(time);
}
