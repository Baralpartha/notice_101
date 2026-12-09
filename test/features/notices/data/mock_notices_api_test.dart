import 'package:flutter_test/flutter_test.dart';
import 'package:notice_101/features/notices/data/datasources/mock_notices_api.dart';
import 'package:notice_101/features/notices/domain/entities/notice_category.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('MockNoticesApi', () {
    test(
      'loads notices and resolves published_at to DateTime strings',
      () async {
        final api = MockNoticesApi();
        await api.ensureInitialized();
        final notices = api.fetchNotices();
        expect(notices.length, 12);
        expect(DateTime.tryParse(notices.first.publishedAt), isNotNull);
        expect(notices.first.id, 'n_001');
      },
    );

    test('filters unread notices', () async {
      final api = MockNoticesApi();
      await api.ensureInitialized();
      final unread = api.fetchNotices(filter: NoticeFilter.unread);
      expect(unread.every((n) => !n.isRead), isTrue);
      expect(unread.length, lessThan(12));
    });

    test('markRead and markAllRead update memory state', () async {
      final api = MockNoticesApi();
      await api.ensureInitialized();
      api.markRead('n_001');
      expect(api.readIds().contains('n_001'), isTrue);
      final updated = api.markAllRead();
      expect(updated, greaterThanOrEqualTo(0));
      expect(api.fetchNotices(filter: NoticeFilter.unread), isEmpty);
    });

    test('seeded read ids override initial state', () async {
      final api = MockNoticesApi();
      await api.ensureInitialized(seededReadIds: {'n_001', 'n_003'});
      final notices = api.fetchNotices();
      final n1 = notices.firstWhere((n) => n.id == 'n_001');
      final n3 = notices.firstWhere((n) => n.id == 'n_003');
      expect(n1.isRead, isTrue);
      expect(n3.isRead, isTrue);
    });
  });
}
