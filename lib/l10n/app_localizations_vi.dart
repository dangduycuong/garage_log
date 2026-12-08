// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get appTitle => 'GarageLog';

  @override
  String get garageTitle => 'Nhà xe của tôi';

  @override
  String get addVehicle => 'Thêm xe mới';

  @override
  String get editVehicle => 'Sửa thông tin xe';

  @override
  String get vehicleName => 'Tên xe / Dòng xe';

  @override
  String get vehicleYear => 'Năm sản xuất';

  @override
  String get licensePlate => 'Biển số xe (Tùy chọn)';

  @override
  String get currentOdometer => 'Số ODO hiện tại';

  @override
  String get serviceHistory => 'Lịch sử bảo dưỡng';

  @override
  String get addServiceRecord => 'Thêm lần bảo dưỡng';

  @override
  String get serviceDate => 'Ngày bảo dưỡng';

  @override
  String get serviceCost => 'Tổng chi phí';

  @override
  String get serviceNotes => 'Ghi chú & Phụ tùng đã thay';

  @override
  String get attachReceipt => 'Đính kèm ảnh hóa đơn';

  @override
  String get remindersTitle => 'Nhắc lịch bảo dưỡng';

  @override
  String get addReminder => 'Tạo nhắc nhở';

  @override
  String get settingsTitle => 'Cài đặt';

  @override
  String get languageSetting => 'Ngôn ngữ';

  @override
  String get exportPdfReport => 'Xuất báo cáo PDF';

  @override
  String get backupData => 'Sao lưu & Khôi phục dữ liệu';

  @override
  String get upgradePro => 'Nâng cấp bản Pro';

  @override
  String get saveButton => 'Lưu lại';

  @override
  String get cancelButton => 'Hủy';

  @override
  String get deleteButton => 'Xóa';

  @override
  String get noVehiclesTitle => 'Chưa có xe nào';

  @override
  String get noVehiclesSubtitle =>
      'Thêm chiếc xe đầu tiên để bắt đầu theo dõi lịch sử bảo dưỡng và chi phí.';
}
