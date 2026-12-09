import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:notice_101/core/debug/notices_debug_controls.dart';

final noticesDebugControlsProvider = Provider<NoticesDebugControls?>((ref) {
  if (!kDebugMode) {
    return null;
  }
  return null;
});
