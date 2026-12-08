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

  @override
  String get vehiclesStatLabel => 'Số xe';

  @override
  String get servicesStatLabel => 'Lần bảo dưỡng';

  @override
  String get totalSpentStatLabel => 'Tổng chi phí';

  @override
  String get logsCountSuffix => 'lần';

  @override
  String get editTooltip => 'Chỉnh sửa';

  @override
  String get tapToAddVehiclePhoto => 'Chạm để thêm ảnh xe (Tùy chọn)';

  @override
  String get takePhoto => 'Chụp ảnh mới';

  @override
  String get chooseFromGallery => 'Chọn từ thư viện';

  @override
  String get deleteVehicleConfirm =>
      'Xóa vĩnh viễn xe này và toàn bộ lịch sử bảo dưỡng liên quan?';

  @override
  String get unitLabel => 'Đơn vị';

  @override
  String get milesUnit => 'Dặm (mi)';

  @override
  String get kmUnit => 'Km (km)';

  @override
  String get freePlanLimitMessage =>
      'Bản miễn phí giới hạn 1 xe. Nâng cấp GarageLog Pro để quản lý không giới hạn xe và xuất báo cáo PDF.';

  @override
  String get appearanceSetting => 'Giao diện';

  @override
  String get themeSystem => 'Theo hệ thống';

  @override
  String get themeLight => 'Sáng';

  @override
  String get themeDark => 'Tối';

  @override
  String get exportBackupTitle => 'Xuất sao lưu (JSON)';

  @override
  String get exportBackupSubtitle => 'Lưu toàn bộ dữ liệu ra tệp JSON';

  @override
  String get restoreBackupTitle => 'Khôi phục dữ liệu (JSON)';

  @override
  String get restoreBackupSubtitle => 'Nhập dữ liệu từ tệp sao lưu GarageLog';

  @override
  String get termsDisclaimerTitle => 'Điều khoản & Miễn trừ trách nhiệm';

  @override
  String get iUnderstandButton => 'Tôi đã hiểu';

  @override
  String get categoryLabel => 'Hạng mục';

  @override
  String get serviceTitleLabel => 'Tên hạng mục bảo dưỡng';

  @override
  String get odometerLabel => 'Số ODO';

  @override
  String get noServiceLogsTitle => 'Chưa có lịch sử bảo dưỡng';

  @override
  String get noServiceLogsSubtitle =>
      'Ghi lại các lần thay dầu, đảo lốp và sửa chữa để lưu trữ hồ sơ xe đầy đủ.';

  @override
  String get deleteRecordConfirm => 'Xóa vĩnh viễn lần bảo dưỡng này?';

  @override
  String get serviceRecordsSuffix => 'lần bảo dưỡng';

  @override
  String get noRemindersTitle => 'Chưa có nhắc lịch bảo dưỡng';

  @override
  String get noRemindersSubtitle =>
      'Đặt lịch nhắc thay dầu, đăng kiểm hoặc đảo lốp sắp tới để không bao giờ bỏ lỡ.';

  @override
  String get upcomingSection => 'SẮP TỚI';

  @override
  String get completedSection => 'ĐÃ HOÀN THÀNH';

  @override
  String get vehicleLabel => 'Chọn xe';

  @override
  String get reminderTitleLabel => 'Nội dung nhắc nhở';

  @override
  String get dueDateLabel => 'Ngày đến hạn';

  @override
  String get targetOdometerOptional => 'Mốc ODO dự kiến (Tùy chọn)';

  @override
  String get addVehicleFirstWarning =>
      'Vui lòng thêm ít nhất một xe trong Nhà xe trước.';

  @override
  String get doneStatus => 'Hoàn thành';

  @override
  String get dueTodayStatus => 'Đến hạn hôm nay';

  @override
  String get catOilChange => 'Thay dầu & Lọc nhớt';

  @override
  String get catTires => 'Lốp xe & Cân chỉnh thước lái';

  @override
  String get catBrakes => 'Má phanh & Đĩa phanh';

  @override
  String get catBattery => 'Ắc quy & Hệ thống điện';

  @override
  String get catFluids => 'Nước làm mát & Dung dịch';

  @override
  String get catFilters => 'Lọc gió động cơ & Điều hòa';

  @override
  String get catEngine => 'Động cơ & Hộp số';

  @override
  String get catInspection => 'Đăng kiểm & Bảo hiểm';

  @override
  String get catOther => 'Sửa chữa / Nâng cấp khác';
}
