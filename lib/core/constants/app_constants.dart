class AppConstants {
  AppConstants._();

  static const String appName = 'GarageLog';
  static const String databaseName = 'garage_log.db';
  static const int databaseVersion = 1;

  // Giới hạn gói miễn phí (Monetization - cho phép tối đa 3 xe miễn phí)
  static const int freeVehicleLimit = 3;

  // Giá tham khảo hiển thị mặc định (sẽ đồng bộ với Store khi tích hợp IAP)
  static const String defaultLifetimePrice = '\$14.99';
  static const String defaultYearlyPrice = '\$9.99';

  // Thư mục lưu ảnh hóa đơn nội bộ
  static const String receiptFolderName = 'receipts';
  static const String vehicleImageFolderName = 'vehicles';

  // Định dạng ngày tháng & đơn vị mặc định (thị trường Mỹ/Quốc tế)
  static const String defaultCurrencySymbol = '\$';
  static const String defaultDistanceUnit = 'mi';
  static const String metricDistanceUnit = 'km';
}
