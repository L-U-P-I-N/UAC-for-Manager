import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:printing/printing.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'dart:io';
import 'package:open_file/open_file.dart';
import 'package:excel/excel.dart';

class ReportsController extends GetxController {
  final RxBool isLoading = false.obs;
  final RxBool isExporting = false.obs;
  final RxBool hasActiveFilters = false.obs;

  final SupabaseClient _supabase = Supabase.instance.client;
  final Rx<DateTimeRange?> selectedDateRange = Rx<DateTimeRange?>(null);

  // البيانات الأساسية
  final RxInt totalEmployees = 0.obs;
  final RxInt totalTasks = 0.obs;
  final RxInt totalVehicles = 0.obs;
  final RxInt completedTasks = 0.obs;
  final RxInt pendingTasks = 0.obs;
  final RxInt activeEmployees = 0.obs;
  final RxInt availableVehicles = 0.obs;

  // المقاييس
  final RxDouble taskCompletionRate = 0.0.obs;
  final RxDouble employeeEfficiency = 0.0.obs;
  final RxDouble vehicleUtilization = 0.0.obs;
  final RxDouble overallPerformance = 0.0.obs;

  // الفلاتر
  final RxString selectedPeriod = 'هذا الشهر'.obs;
  final RxString selectedDepartment = 'جميع الأقسام'.obs;
  final RxString selectedReportType = 'جميع التقارير'.obs;
  final RxList<Map<String, dynamic>> recentActivities =
      <Map<String, dynamic>>[].obs;

  final List<String> periodOptions = [
    'هذا الشهر',
    'الأسبوع الحالي',
    'اليوم',
    'الفترة الماضية',
    'مخصص',
  ];

  final List<String> departmentOptions = [
    'جميع الأقسام',
    'النقل',
    'الصيانة',
    'الإدارة',
    'المشاريع',
  ];

  final List<String> reportTypeOptions = [
    'جميع التقارير',
    'تقرير المهام',
    'تقرير المركبات',
    'تقرير الموظفين',
    'تقرير الصيانة',
  ];

  @override
  void onInit() {
    super.onInit();
    _initializeDefaultDateRange();
    _loadReportsData();
  }

  void _initializeDefaultDateRange() {
    final now = DateTime.now();
    selectedDateRange.value = DateTimeRange(
      start: DateTime(now.year, now.month, 1),
      end: DateTime(now.year, now.month + 1, 0),
    );
  }

  Future<void> _loadReportsData() async {
    isLoading.value = true;

    try {
      await Future.wait([
        _loadTasksData(),
        _loadEmployeesData(),
        _loadVehiclesData(),
        _loadRecentActivities(),
      ]);
      _updateMetrics();
    } catch (e) {
      _handleError('حدث خطأ أثناء تحميل البيانات', e);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> _loadTasksData() async {
    try {
      final response = await _supabase
          .from('tasks')
          .select('id, status')
          .gte(
            'created_at',
            (selectedDateRange.value?.start ?? DateTime.now())
                .toIso8601String(),
          )
          .lte(
            'created_at',
            selectedDateRange.value?.end.toIso8601String() ??
                DateTime.now().toIso8601String(),
          );

      totalTasks.value = response.length;
      completedTasks.value =
          response.where((task) => task['status'] == 'completed').length;
      pendingTasks.value = totalTasks.value - completedTasks.value;
    } catch (e) {
      throw Exception('فشل في تحميل بيانات المهام: ${e.toString()}');
    }
  }

  Future<void> _loadEmployeesData() async {
    try {
      final response = await _supabase.from('drivers').select('id, status');

      totalEmployees.value = response.length;
      activeEmployees.value =
          response.where((emp) => emp['status'] == 'active').length;
    } catch (e) {
      throw Exception('فشل في تحميل بيانات الموظفين: ${e.toString()}');
    }
  }

  Future<void> _loadVehiclesData() async {
    try {
      final response = await _supabase.from('vehicles').select('id, status');

      totalVehicles.value = response.length;
      availableVehicles.value =
          response.where((v) => v['status'] == 'available').length;
    } catch (e) {
      throw Exception('فشل في تحميل بيانات المركبات: ${e.toString()}');
    }
  }

  Future<void> _loadRecentActivities() async {
    try {
      final response = await _supabase
          .from('activity_logs')
          .select('*')
          .order('created_at', ascending: false);

      recentActivities.value = List<Map<String, dynamic>>.from(response);
    } catch (e) {
      throw Exception('فشل في تحميل النشاطات الأخيرة: ${e.toString()}');
    }
  }

  void _updateMetrics() {
    taskCompletionRate.value =
        totalTasks.value > 0
            ? (completedTasks.value / totalTasks.value) * 100
            : 0.0;

    employeeEfficiency.value =
        totalEmployees.value > 0
            ? (activeEmployees.value / totalEmployees.value) * 100
            : 0.0;

    vehicleUtilization.value =
        totalVehicles.value > 0
            ? (availableVehicles.value / totalVehicles.value) * 100
            : 0.0;

    overallPerformance.value =
        (taskCompletionRate.value +
            employeeEfficiency.value +
            vehicleUtilization.value) /
        3;
  }

  Future<void> refreshReports() async {
    await _loadReportsData();
    _showSuccessSnackbar('تم التحديث', 'تم تحديث البيانات بنجاح');
  }

  void updateDateRange(DateTimeRange newRange) {
    selectedDateRange.value = newRange;
    hasActiveFilters.value = true;
    _loadReportsData();
  }

  void updatePeriod(String period) {
    selectedPeriod.value = period;
    hasActiveFilters.value = true;
    _adjustDateRangeForPeriod(period);
    _loadReportsData();
  }

  void _adjustDateRangeForPeriod(String period) {
    final now = DateTime.now();

    switch (period) {
      case 'هذا الشهر':
        selectedDateRange.value = DateTimeRange(
          start: DateTime(now.year, now.month, 1),
          end: DateTime(now.year, now.month + 1, 0),
        );
        break;
      case 'الأسبوع الحالي':
        final startOfWeek = now.subtract(Duration(days: now.weekday - 1));
        selectedDateRange.value = DateTimeRange(
          start: startOfWeek,
          end: startOfWeek.add(const Duration(days: 6)),
        );
        break;
      case 'اليوم':
        selectedDateRange.value = DateTimeRange(
          start: DateTime(now.year, now.month, now.day),
          end: DateTime(now.year, now.month, now.day, 23, 59, 59),
        );
        break;
      case 'الفترة الماضية':
        selectedDateRange.value = DateTimeRange(
          start: DateTime(now.year, now.month - 1, 1),
          end: DateTime(now.year, now.month, 0),
        );
        break;
      default:
        break;
    }
  }

  void updateDepartment(String department) {
    selectedDepartment.value = department;
    hasActiveFilters.value = department != 'جميع الأقسام';
    _loadReportsData();
  }

  void updateReportType(String reportType) {
    selectedReportType.value = reportType;
    hasActiveFilters.value = reportType != 'جميع التقارير';
    _loadReportsData();
  }

  void clearFilters() {
    selectedPeriod.value = 'هذا الشهر';
    selectedDepartment.value = 'جميع الأقسام';
    selectedReportType.value = 'جميع التقارير';
    _initializeDefaultDateRange();
    hasActiveFilters.value = false;
    _loadReportsData();
  }

  String get formattedDateRange {
    if (selectedDateRange.value == null) return 'اختر الفترة الزمنية';

    final start = selectedDateRange.value!.start;
    final end = selectedDateRange.value!.end;

    return '${start.day}/${start.month}/${start.year} - ${end.day}/${end.month}/${end.year}';
  }

  double get completionPercentage => taskCompletionRate.value;
  double get activeEmployeePercentage => employeeEfficiency.value;
  double get availableVehiclePercentage => vehicleUtilization.value;

  // Helper Methods
  void _handleError(String title, dynamic error) {
    Get.snackbar(
      title,
      error.toString(),
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.red.withOpacity(0.8),
      colorText: Colors.white,
    );
  }

  void _showSuccessSnackbar(String title, String message) {
    Get.snackbar(
      title,
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.green.withOpacity(0.8),
      colorText: Colors.white,
    );
  }

  // دوال التصدير
  Future<void> exportToPDF() async {
    try {
      isExporting.value = true;

      final tasks = await _getTasksData();
      final trips = await _getTripsData();
      final tripIssues = await _getTripIssuesData();
      final vehicles = await _getVehiclesData();
      final rawMaintenanceData = await _getMaintenanceData();
      final maintenance = _processMaintenanceData(rawMaintenanceData);

      final pdf = await _generatePdfReport(
        tasks: tasks,
        trips: trips,
        tripIssues: tripIssues,
        vehicles: vehicles,
        maintenance: maintenance,
      );

      final filePath = await _savePdfToFile(pdf, 'تقرير_المركبات.pdf');
      await _shareFile(filePath, 'تقرير PDF');
      _showSuccessSnackbar('تم التصدير', 'تم تصدير الملف بنجاح');
    } catch (e) {
      print(e.toString());
      _handleError('خطأ في التصدير', 'فشل في تصدير الملف: ${e.toString()}');
    } finally {
      isExporting.value = false;
    }
  }

  Future<void> exportToExcel() async {
    try {
      isExporting.value = true;

      final tasks = await _getTasksData();
      final trips = await _getTripsData();
      final tripIssues = await _getTripIssuesData();
      final vehicles = await _getVehiclesData();
      final maintenance = await _getMaintenanceData();

      final excelBytes = await _generateExcelReport(
        tasks: tasks,
        trips: trips,
        tripIssues: tripIssues,
        vehicles: vehicles,
        maintenance: maintenance,
      );

      final filePath = await _saveExcelToFile(
        excelBytes,
        'تقرير_المركبات.xlsx',
      );
      await _shareFile(filePath, 'تقرير Excel');
      _showSuccessSnackbar('تم التصدير', 'تم تصدير الملف بنجاح');
    } catch (e) {
      print(e.toString());
      _handleError('خطأ في التصدير', 'فشل في تصدير الملف: ${e.toString()}');
    } finally {
      isExporting.value = false;
    }
  }

  // دوال جلب البيانات من Supabase
  Future<List<Map<String, dynamic>>> _getTasksData() async {
    final response = await _supabase
        .from('tasks')
        .select('''
          id,
          title,
          description,
          status,
          due_date,
          created_at,
          supervisor_data:assigned_by!left(id, user_id, users!left(full_name)),
          driver_data:assigned_to!left(id, user_id, users!left(full_name)),
          pickup_location:pickup_location_id(*),
          dropoff_location:dropoff_location_id(*),
          Canceled__date
        ''')
        .order('created_at', ascending: false);

    return List<Map<String, dynamic>>.from(response);
  }

  Future<List<Map<String, dynamic>>> _getTripsData() async {
    final response = await _supabase
        .from('trips')
        .select('''
          id,
          driver_id,
          drivers!inner(user_id, users!inner(full_name)),
          vehicles!inner(plate_number),
          start_time,
          end_time,
          start_location,
          end_location,
          status,
          task_id
        ''')
        .order('start_time', ascending: false);

    return List<Map<String, dynamic>>.from(response);
  }

  Future<List<Map<String, dynamic>>> _getTripIssuesData() async {
    final response = await _supabase
        .from('trip_issues')
        .select('''
          id,
          issue_type,
          description,
          reported_at,
          trip_id,
          is_affecting_trip,
          resolved_at,
          reported_by
        ''')
        .order('reported_at', ascending: false);

    return List<Map<String, dynamic>>.from(response);
  }

  Future<List<Map<String, dynamic>>> _getVehiclesData() async {
    final response = await _supabase
        .from('vehicles')
        .select('''
          id,
          plate_number,
          model,
          status
        ''')
        .order('plate_number', ascending: true);

    return List<Map<String, dynamic>>.from(response);
  }

  Future<List<Map<String, dynamic>>> _getMaintenanceData() async {
    try {
      final response = await _supabase
          .from('maintenance')
          .select('''
          id,
          description,
          cost,
          created_at,
          emergency,
          done_or_not,
          vehicle_assets!inner(
            id,
            vehicle_id(
              id,
              plate_number,
              model
            ),
            driver_id(
              id,
              user_id,
              users(
                full_name
              )
            )
          )
        ''')
          .eq('done_or_not', false)
          .order('created_at', ascending: false);

      return _processMaintenanceData(List<Map<String, dynamic>>.from(response));
    } catch (e) {
      throw Exception('فشل في تحميل بيانات الصيانة: ${e.toString()}');
    }
  }

  List<Map<String, dynamic>> _processMaintenanceData(List<Map<String, dynamic>> rawData) {
  return rawData.map((record) {
    final asset = record['vehicle_assets'] ?? {};
    final vehicle = asset['vehicle_id'] ?? {};
    final driver = asset['driver_id'] ?? {};
    final user = driver['users'] ?? {};

    return {
      'id': record['id'],
      'description': record['description'],
      'cost': record['cost'],
      'created_at': record['created_at'],
      'emergency': record['emergency'],
      'done_or_not': record['done_or_not'],
      'vehicle': {
        'id': vehicle['id'],
        'plate_number': vehicle['plate_number'],
        'model': vehicle['model'],
      },
      'driver': {
        'id': driver['id'],
        'user_id': driver['user_id'],
        'full_name': user['full_name'] ?? 'غير محدد',
      }
    };
  }).toList();
}


  // استخدام الدالة المعدلة
  // استخدام الدالة المعدلة
  // final rawMaintenanceData = await _getMaintenanceData();
  // final processedMaintenanceData = _processMaintenanceData(rawMaintenanceData);

  // توليد تقرير PDF
  Future<pw.Document> _generatePdfReport({
    required List<Map<String, dynamic>> tasks,
    required List<Map<String, dynamic>> trips,
    required List<Map<String, dynamic>> tripIssues,
    required List<Map<String, dynamic>> vehicles,
    required List<Map<String, dynamic>> maintenance,
  }) async {
    final pdf = pw.Document();
    final font = await PdfGoogleFonts.nunitoSansRegular();
    final fontBold = await PdfGoogleFonts.nunitoSansBold();

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        theme: pw.ThemeData.withFont(base: font, bold: fontBold),
        build:
            (context) => [
              _buildReportHeader(),
              _buildTasksTable(tasks),
              _buildTripsTable(trips),
              _buildTripIssuesTable(tripIssues),
              _buildVehiclesTable(vehicles),
              _buildMaintenanceTable(maintenance),
              _buildReportFooter(),
            ],
      ),
    );

    return pdf;
  }

  pw.Widget _buildReportHeader() {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(
          'تقرير شامل',
          style: pw.TextStyle(fontSize: 24, fontWeight: pw.FontWeight.bold),
        ),
        pw.Text('تاريخ التقرير: ${DateTime.now().toString()}'),
        pw.Text('الفترة: ${formattedDateRange}'),
        pw.Divider(),
      ],
    );
  }

  pw.Widget _buildTasksTable(List<Map<String, dynamic>> tasks) {
    return pw.Column(
      children: [
        pw.Header(level: 1, child: pw.Text('المهام (${tasks.length})')),
        pw.Table.fromTextArray(
          headers: ['ID', 'العنوان', 'الحالة', 'الموعد', 'المشرف', 'السائق'],
          data:
              tasks.map((task) {
                final supervisor =
                    task['supervisor_data']?['users']?['full_name'] ??
                    'غير محدد';
                final driver =
                    task['driver_data']?['users']?['full_name'] ?? 'غير محدد';

                return [
                  task['id'].toString(),
                  task['title'] ?? 'بدون عنوان',
                  task['status'] ?? 'غير محدد',
                  task['due_date']?.toString() ?? 'غير محدد',
                  supervisor,
                  driver,
                ];
              }).toList(),
        ),
        pw.SizedBox(height: 20),
      ],
    );
  }

  pw.Widget _buildTripsTable(List<Map<String, dynamic>> trips) {
    return pw.Column(
      children: [
        pw.Header(level: 1, child: pw.Text('الرحلات (${trips.length})')),
        pw.Table.fromTextArray(
          headers: [
            'ID',
            'السائق',
            'المركبة',
            'بداية الرحلة',
            'نهاية الرحلة',
            'الحالة',
          ],
          data:
              trips.map((trip) {
                final driver =
                    trip['drivers']?['users']?['full_name'] ?? 'غير محدد';
                final vehicle = trip['vehicles']?['plate_number'] ?? 'غير محدد';

                return [
                  trip['id'].toString(),
                  driver,
                  vehicle,
                  trip['start_time']?.toString() ?? 'غير محدد',
                  trip['end_time']?.toString() ?? 'غير محدد',
                  trip['status'] ?? 'غير محدد',
                ];
              }).toList(),
        ),
        pw.SizedBox(height: 20),
      ],
    );
  }

  pw.Widget _buildTripIssuesTable(List<Map<String, dynamic>> tripIssues) {
    return pw.Column(
      children: [
        pw.Header(
          level: 1,
          child: pw.Text('مشاكل الرحلات (${tripIssues.length})'),
        ),
        pw.Table.fromTextArray(
          headers: ['ID', 'نوع المشكلة', 'الوصف', 'تاريخ الإبلاغ', 'الحالة'],
          data:
              tripIssues
                  .map(
                    (issue) => [
                      issue['id'].toString(),
                      issue['issue_type'] ?? 'غير محدد',
                      issue['description'] ?? 'لا يوجد وصف',
                      issue['reported_at']?.toString() ?? 'غير محدد',
                      issue['resolved_at'] != null ? 'تم الحل' : 'قيد المعالجة',
                    ],
                  )
                  .toList(),
        ),
        pw.SizedBox(height: 20),
      ],
    );
  }

  pw.Widget _buildVehiclesTable(List<Map<String, dynamic>> vehicles) {
    return pw.Column(
      children: [
        pw.Header(level: 1, child: pw.Text('المركبات (${vehicles.length})')),
        pw.Table.fromTextArray(
          headers: ['ID', 'رقم اللوحة', 'الموديل', 'الحالة'],
          data:
              vehicles
                  .map(
                    (vehicle) => [
                      vehicle['id'].toString(),
                      vehicle['plate_number'] ?? 'غير محدد',
                      vehicle['model'] ?? 'غير محدد',
                      vehicle['status'] ?? 'غير محدد',
                    ],
                  )
                  .toList(),
        ),
        pw.SizedBox(height: 20),
      ],
    );
  }

  pw.Widget _buildMaintenanceTable(List<Map<String, dynamic>> maintenance) {
    return pw.Column(
      children: [
        pw.Header(
          level: 1,
          child: pw.Text('المركبات تحتاج صيانة (${maintenance.length})'),
        ),
        pw.Table.fromTextArray(
          headers: [
            'المركبة',
            'الموديل',
            'وصف الصيانة',
            'التكلفة',
            'تاريخ الإبلاغ',
            'طارئة',
          ],
          data:
              maintenance.map((record) {
                final vehicle = record['vehicle_assets'] ?? {};

                return [
                  vehicle['plate_number'] ?? 'غير محدد',
                  vehicle['model'] ?? 'غير محدد',
                  record['description'] ?? 'لا يوجد وصف',
                  record['cost']?.toString() ?? '0',
                  record['created_at']?.toString() ?? 'غير محدد',
                  record['emergency'] == true ? 'نعم' : 'لا',
                ];
              }).toList(),
        ),
        pw.SizedBox(height: 20),
      ],
    );
  }

  pw.Widget _buildReportFooter() {
    return pw.Column(
      children: [
        pw.Divider(),
        pw.Text(
          'نسبة إنجاز المهام: ${completionPercentage.toStringAsFixed(2)}%',
        ),
        pw.Text(
          'نسبة كفاءة الموظفين: ${activeEmployeePercentage.toStringAsFixed(2)}%',
        ),
        pw.Text(
          'نسبة توفر المركبات: ${availableVehiclePercentage.toStringAsFixed(2)}%',
        ),
        pw.Text('الأداء العام: ${overallPerformance.toStringAsFixed(2)}%'),
        pw.SizedBox(height: 10),
        pw.Text(
          'تم إنشاء التقرير بواسطة نظام إدارة الشركات المعتمدة',
          style: pw.TextStyle(fontSize: 10),
        ),
      ],
    );
  }

  // توليد تقرير Excel
  Future<List<int>> _generateExcelReport({
    required List<Map<String, dynamic>> tasks,
    required List<Map<String, dynamic>> trips,
    required List<Map<String, dynamic>> tripIssues,
    required List<Map<String, dynamic>> vehicles,
    required List<Map<String, dynamic>> maintenance,
  }) async {
    final excel = Excel.createExcel();

    // ورقة المهام
    final tasksSheet = excel['المهام'];
    tasksSheet.appendRow([
      TextCellValue('ID'),
      TextCellValue('العنوان'),
      TextCellValue('الوصف'),
      TextCellValue('الحالة'),
      TextCellValue('الموعد النهائي'),
      TextCellValue('المشرف'),
      TextCellValue('السائق'),
    ]);

    for (var task in tasks) {
      final supervisor =
          task['supervisor_data']?['users']?['full_name'] ?? 'غير محدد';
      final driver = task['driver_data']?['users']?['full_name'] ?? 'غير محدد';

      tasksSheet.appendRow([
        TextCellValue(task['id']?.toString() ?? ''),
        TextCellValue(task['title']?.toString() ?? ''),
        TextCellValue(task['description']?.toString() ?? ''),
        TextCellValue(task['status']?.toString() ?? ''),
        TextCellValue(task['due_date']?.toString() ?? ''),
        TextCellValue(supervisor),
        TextCellValue(driver),
      ]);
    }

    // ورقة الرحلات
    final tripsSheet = excel['الرحلات'];
    tripsSheet.appendRow([
      TextCellValue('ID'),
      TextCellValue('السائق'),
      TextCellValue('المركبة'),
      TextCellValue('وقت البدء'),
      TextCellValue('وقت الانتهاء'),
      TextCellValue('موقع البدء'),
      TextCellValue('موقع الوصول'),
      TextCellValue('الحالة'),
    ]);

    for (var trip in trips) {
      final driver = trip['drivers']?['users']?['full_name'] ?? 'غير محدد';
      final vehicle = trip['vehicles']?['plate_number'] ?? 'غير محدد';

      tripsSheet.appendRow([
        TextCellValue(trip['id']?.toString() ?? ''),
        TextCellValue(driver),
        TextCellValue(vehicle),
        TextCellValue(trip['start_time']?.toString() ?? ''),
        TextCellValue(trip['end_time']?.toString() ?? ''),
        TextCellValue(trip['start_location']?.toString() ?? ''),
        TextCellValue(trip['end_location']?.toString() ?? ''),
        TextCellValue(trip['status']?.toString() ?? ''),
      ]);
    }

    // ورقة مشاكل الرحلات
    final tripIssuesSheet = excel['مشاكل الرحلات'];
    tripIssuesSheet.appendRow([
      TextCellValue('ID'),
      TextCellValue('نوع المشكلة'),
      TextCellValue('الوصف'),
      TextCellValue('تاريخ الإبلاغ'),
      TextCellValue('تم الحل؟'),
    ]);

    for (var issue in tripIssues) {
      tripIssuesSheet.appendRow([
        TextCellValue(issue['id']?.toString() ?? ''),
        TextCellValue(issue['issue_type']?.toString() ?? ''),
        TextCellValue(issue['description']?.toString() ?? ''),
        TextCellValue(issue['reported_at']?.toString() ?? ''),
        TextCellValue(issue['resolved_at'] != null ? 'نعم' : 'لا'),
      ]);
    }

    // ورقة المركبات
    final vehiclesSheet = excel['المركبات'];
    vehiclesSheet.appendRow([
      TextCellValue('ID'),
      TextCellValue('رقم اللوحة'),
      TextCellValue('الموديل'),
      TextCellValue('الحالة'),
    ]);

    for (var vehicle in vehicles) {
      vehiclesSheet.appendRow([
        TextCellValue(vehicle['id']?.toString() ?? ''),
        TextCellValue(vehicle['plate_number']?.toString() ?? ''),
        TextCellValue(vehicle['model']?.toString() ?? ''),
        TextCellValue(vehicle['status']?.toString() ?? ''),
      ]);
    }

    // ورقة الصيانة
    final maintenanceSheet = excel['الصيانة'];
    maintenanceSheet.appendRow([
      TextCellValue('المركبة'),
      TextCellValue('الموديل'),
      TextCellValue('وصف الصيانة'),
      TextCellValue('التكلفة'),
      TextCellValue('تاريخ الإبلاغ'),
      TextCellValue('طارئة'),
    ]);

    for (var record in maintenance) {
      final vehicle = record['vehicle'] ?? {};

      maintenanceSheet.appendRow([
        TextCellValue(vehicle['plate_number']?.toString() ?? ''),
        TextCellValue(vehicle['model']?.toString() ?? ''),
        TextCellValue(record['description']?.toString() ?? ''),
        TextCellValue(record['cost']?.toString() ?? '0'),
        TextCellValue(record['created_at']?.toString() ?? ''),
        TextCellValue(record['emergency'] == true ? 'نعم' : 'لا'),
      ]);
    }

    return excel.save()!;
  }

  // حفظ PDF إلى ملف
  Future<String> _savePdfToFile(pw.Document pdf, String fileName) async {
    final bytes = await pdf.save();
    final dir = await getTemporaryDirectory();
    final file = File('${dir.path}/$fileName');
    await file.writeAsBytes(bytes);
    return file.path;
  }

  // حفظ Excel إلى ملف
  Future<String> _saveExcelToFile(List<int> bytes, String fileName) async {
    final dir = await getTemporaryDirectory();
    final file = File('${dir.path}/$fileName');
    await file.writeAsBytes(bytes);
    return file.path;
  }

  // مشاركة الملف
  Future<void> _shareFile(String filePath, String subject) async {
    await Share.shareXFiles(
      [XFile(filePath)],
      subject: subject,
      text: 'تقرير ${DateTime.now().toString()}',
    );
  }

  Future<void> shareReport() async {
    try {
      isExporting.value = true;

      final tasks = await _getTasksData();
      final trips = await _getTripsData();
      final tripIssues = await _getTripIssuesData();
      final vehicles = await _getVehiclesData();
      final maintenance = await _getMaintenanceData();

      final pdf = await _generatePdfReport(
        tasks: tasks,
        trips: trips,
        tripIssues: tripIssues,
        vehicles: vehicles,
        maintenance: maintenance,
      );

      final filePath = await _savePdfToFile(pdf, 'تقرير_مشاركة.pdf');
      await _shareFile(filePath, 'تقرير للمشاركة');
      _showSuccessSnackbar('تم المشاركة', 'تم إعداد التقرير للمشاركة');
    } catch (e) {
      print(e.toString());
      _handleError('خطأ في المشاركة', 'فشل في مشاركة التقرير: ${e.toString()}');
    } finally {
      isExporting.value = false;
    }
  }

  Future<void> printReport() async {
    try {
      isExporting.value = true;

      final tasks = await _getTasksData();
      final trips = await _getTripsData();
      final tripIssues = await _getTripIssuesData();
      final vehicles = await _getVehiclesData();
      final maintenance = await _getMaintenanceData();

      final pdf = await _generatePdfReport(
        tasks: tasks,
        trips: trips,
        tripIssues: tripIssues,
        vehicles: vehicles,
        maintenance: maintenance,
      );

      final filePath = await _savePdfToFile(pdf, 'تقرير_للطباعة.pdf');
      await OpenFile.open(filePath);
      _showSuccessSnackbar('تم الإرسال', 'تم إرسال التقرير للطباعة');
    } catch (e) {
      print(e.toString());
      _handleError(
        'خطأ في الطباعة',
        'فشل في إرسال التقرير للطباعة: ${e.toString()}',
      );
    } finally {
      isExporting.value = false;
    }
  }

  // دوال التقارير السريعة
  Future<void> generateDailyReport() async => await _generateReport('يومي');
  Future<void> generateWeeklyReport() async => await _generateReport('أسبوعي');
  Future<void> generateMonthlyReport() async => await _generateReport('شهري');
  Future<void> generateCustomReport() async => await _generateReport('مخصص');

  Future<void> _generateReport(String type) async {
    try {
      isExporting.value = true;

      final tasks = await _getTasksData();
      final trips = await _getTripsData();
      final tripIssues = await _getTripIssuesData();
      final vehicles = await _getVehiclesData();
      final maintenance = await _getMaintenanceData();

      final pdf = await _generatePdfReport(
        tasks: tasks,
        trips: trips,
        tripIssues: tripIssues,
        vehicles: vehicles,
        maintenance: maintenance,
      );

      final fileName = 'تقرير_$type.pdf';
      final filePath = await _savePdfToFile(pdf, fileName);
      await OpenFile.open(filePath);
      _showSuccessSnackbar('تم الإنشاء', 'تم إنشاء التقرير $type بنجاح');
    } catch (e) {
      print(e.toString());
      _handleError('خطأ في الإنشاء', 'فشل في إنشاء التقرير: ${e.toString()}');
    } finally {
      isExporting.value = false;
    }
  }
}
