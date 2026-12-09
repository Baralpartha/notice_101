enum NoticeCategory {
  exams,
  classes,
  general;

  static NoticeCategory fromApi(String value) {
    return NoticeCategory.values.firstWhere(
      (category) => category.name == value,
      orElse: () => NoticeCategory.general,
    );
  }
}

enum NoticeFilter { all, unread }
