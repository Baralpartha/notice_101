/// Local source contract for persisted read state.
abstract interface class NoticesLocalDataSource {
  Future<Set<String>> readNoticeIds();

  Future<void> saveReadNoticeIds(Set<String> ids);
}
