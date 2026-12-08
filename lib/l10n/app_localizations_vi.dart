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
  String logsCountLabel(int count) {
    return '$count lần ghi';
  }

  @override
  String get tapToAddVehiclePhoto => 'Chạm để thêm ảnh xe (Tùy chọn)';

  @override
  String get takePhoto => 'Chụp ảnh mới';

  @override
  String get chooseFromGallery => 'Chọn từ thư viện';

  @override
  String get scanReceiptPhoto => 'Chụp ảnh hóa đơn';

  @override
  String get deleteVehicleConfirm =>
      'Xóa vĩnh viễn xe này cùng toàn bộ lịch sử bảo dưỡng?';

  @override
  String get unitLabel => 'Đơn vị';

  @override
  String get milesUnitLabel => 'Dặm (mi)';

  @override
  String get kmUnitLabel => 'Km (km)';

  @override
  String get proLimitMessage =>
      'Gói miễn phí giới hạn 1 xe. Nâng cấp lên GarageLog Pro để quản lý không giới hạn số xe và xuất báo cáo PDF.';

  @override
  String get categoryLabel => 'Hạng mục';

  @override
  String get serviceTitleLabel => 'Tiêu đề bảo dưỡng';

  @override
  String get odometerLabel => 'Số ODO';

  @override
  String get deleteRecordConfirm => 'Xóa vĩnh viễn lần bảo dưỡng này?';

  @override
  String get noServiceLogsTitle => 'Chưa có lịch sử bảo dưỡng';

  @override
  String get noServiceLogsSubtitle =>
      'Ghi lại các lần thay dầu, đảo lốp và sửa chữa để lưu trữ hồ sơ đầy đủ cho xe.';

  @override
  String serviceRecordsCount(int count) {
    return '$count lần bảo dưỡng';
  }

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
  String get noRemindersTitle => 'Chưa có nhắc nhở nào';

  @override
  String get noRemindersSubtitle =>
      'Đặt lịch nhắc thay dầu, đăng kiểm hoặc bảo dưỡng định kỳ để không bỏ lỡ lịch chăm sóc xe.';

  @override
  String upcomingSection(int count) {
    return 'SẮP TỚI ($count)';
  }

  @override
  String completedSection(int count) {
    return 'ĐÃ HOÀN THÀNH ($count)';
  }

  @override
  String get statusDone => 'Hoàn tất';

  @override
  String statusOverdue(int days) {
    return 'Quá hạn $days ngày';
  }

  @override
  String get statusDueToday => 'Đến hạn hôm nay';

  @override
  String statusInDays(int days) {
    return 'Còn $days ngày';
  }

  @override
  String get appearanceSetting => 'Giao diện';

  @override
  String get themeSystem => 'Theo hệ thống';

  @override
  String get themeLight => 'Sáng';

  @override
  String get themeDark => 'Tối';

  @override
  String get backupSubtitle => 'Xuất dữ liệu nội bộ ra tệp JSON';

  @override
  String get legalTitle => 'Điều khoản & Miễn trừ trách nhiệm';

  @override
  String get legalSection1Title => '1. Lưu trữ dữ liệu hoàn toàn Offline';

  @override
  String get legalSection1Body =>
      'Mọi nhật ký xe, hóa đơn và lịch nhắc đều được lưu cục bộ trên thiết bị của bạn. GarageLog không thu thập hay tải dữ liệu cá nhân lên máy chủ bên ngoài.';

  @override
  String get legalSection2Title => '2. Giới hạn trách nhiệm';

  @override
  String get legalSection2Body =>
      'Ứng dụng được cung cấp theo nguyên trạng nhằm mục đích ghi chép cá nhân. Người dùng tự chịu trách nhiệm kiểm tra lịch bảo dưỡng, số liệu và sao lưu dữ liệu định kỳ.';

  @override
  String get iUnderstandButton => 'Tôi đã hiểu';

  @override
  String get catOilChange => 'Thay dầu & Lọc nhớt';

  @override
  String get catTires => 'Lốp & Cân chỉnh thước lái';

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
  String get catInspection => 'Đăng kiểm & Phí đường bộ';

  @override
  String get catOther => 'Sửa chữa / Nâng cấp khác';
}
