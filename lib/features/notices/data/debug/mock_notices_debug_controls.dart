import 'package:notice_101/features/notices/data/datasources/mock_notices_api.dart';
import 'package:notice_101/features/notices/presentation/providers/notices_debug_controls.dart';

class MockNoticesDebugControls implements NoticesDebugControls {
  MockNoticesDebugControls(this._api);

  final MockNoticesApi _api;

  @override
  void failNextLoad() {
    _api.failNextLoad = true;
  }

  @override
  void failNextSave() {
    _api.failNextSave = true;
  }
}
