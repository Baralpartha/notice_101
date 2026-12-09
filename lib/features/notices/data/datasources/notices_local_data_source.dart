import 'package:shared_preferences/shared_preferences.dart';

abstract interface class NoticesLocalDataSource {
  Future<Set<String>> readNoticeIds();

  Future<void> saveReadNoticeIds(Set<String> ids);
}

class NoticesLocalDataSourceImpl implements NoticesLocalDataSource {
  NoticesLocalDataSourceImpl(this._prefs);

  final SharedPreferences _prefs;

  static const String _readIdsKey = 'notice_read_ids';

  @override
  Future<Set<String>> readNoticeIds() async {
    final List<String>? ids = _prefs.getStringList(_readIdsKey);
    return ids?.toSet() ?? <String>{};
  }

  @override
  Future<void> saveReadNoticeIds(Set<String> ids) async {
    await _prefs.setStringList(_readIdsKey, ids.toList()..sort());
  }
}
