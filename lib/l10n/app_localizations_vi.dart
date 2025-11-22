// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get appTitle => 'Quản lý sự kiện';

  @override
  String get eventManagement => 'Quản lý sự kiện';

  @override
  String get addEvent => 'Thêm sự kiện';

  @override
  String get editEvent => 'Chỉnh sửa sự kiện';

  @override
  String get deleteEvent => 'Xóa sự kiện';

  @override
  String get eventTitle => 'Tiêu đề sự kiện';

  @override
  String get startTime => 'Thời gian bắt đầu';

  @override
  String get endTime => 'Thời gian kết thúc';

  @override
  String get note => 'Ghi chú';

  @override
  String get allDay => 'Cả ngày';

  @override
  String get save => 'Lưu';

  @override
  String get delete => 'Xóa';

  @override
  String get cancel => 'Hủy';
}
