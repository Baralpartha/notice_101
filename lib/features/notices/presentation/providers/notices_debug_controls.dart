import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

abstract interface class NoticesDebugControls {
  void failNextLoad();
  void failNextSave();
}

final noticesDebugControlsProvider = Provider<NoticesDebugControls?>((ref) {
  if (!kDebugMode) {
    return null;
  }
  return null;
});
