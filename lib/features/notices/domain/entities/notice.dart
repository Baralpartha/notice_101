import 'package:freezed_annotation/freezed_annotation.dart';

part 'notice.freezed.dart';

/// A notice shown on the board, independent of transport and storage concerns.
@freezed
abstract class Notice with _$Notice {
  const factory Notice({
    required String id,
    required String category,
    required String titleEn,
    required String titleBn,
    required String bodyEn,
    required String bodyBn,
    required String publishedAt,
    @Default(false) bool isRead,
    String? link,
  }) = _Notice;
}
