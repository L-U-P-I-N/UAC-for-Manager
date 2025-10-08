import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../domain/entities/vehicle_entity.dart';
import '../../domain/enums/vehicle_status.dart';
import '../dialogs/show_success_vehicle_added.dart';
import '../dialogs/show_success_vehicle_updated.dart';
import '../dialogs/show_success_vehicle_deleted.dart';

class VehicleController extends GetxController {
  final SupabaseClient _supabase = Supabase.instance.client;

  final RxList<VehicleEntity> _vehicles = <VehicleEntity>[].obs;
  final RxList<VehicleEntity> _filteredVehicles = <VehicleEntity>[].obs;
  final RxBool _isLoading = false.obs;
  final RxString _errorMessage = ''.obs;

  final RxString _searchQuery = ''.obs;
  final Rx<VehicleStatus?> _selectedStatus = Rx<VehicleStatus?>(null);

  List<VehicleEntity> get vehicles => _vehicles;
  List<VehicleEntity> get filteredVehicles => _filteredVehicles;
  bool get isLoading => _isLoading.value;
  String get errorMessage => _errorMessage.value;
  String get searchQuery => _searchQuery.value;
  VehicleStatus? get selectedStatus => _selectedStatus.value;

  @override
  void onInit() {
    super.onInit();
    loadVehicles();
  }

  Future<void> loadVehicles() async {
    try {
      _isLoading.value = true;
      _errorMessage.value = '';

      final response = await _supabase
          .from('vehicles')
          .select()
          .order('id', ascending: false);

      _vehicles.value = (response as List)
          .map((data) => VehicleEntity.fromMap(data))
          .toList();

      _applyFilters();
    } catch (e) {
      _errorMessage.value = 'فشل في تحميل المركبات: ${e.toString()}';
    } finally {
      _isLoading.value = false;
    }
  }

  Future<bool> addVehicle({
  required String model,
  required String plateNumber,
  required VehicleStatus status,
}) async {
  try {
    _isLoading.value = true;
    _errorMessage.value = '';

    // 1. تحقق من وجود مركبة بنفس plate_number
    final existingVehicleResponse = await _supabase
        .from('vehicles')
        .select()
        .eq('plate_number', plateNumber);

    if ((existingVehicleResponse as List).isNotEmpty) {
      // المركبة موجودة مسبقًا
      if (Get.context != null) {
        Get.snackbar(
          'مركبة موجودة',
          'يوجد بالفعل مركبة بنفس رقم اللوحة.',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.orange.shade100,
          colorText: Colors.black,
        );
      }
      return false;
    }

    // 2. إدخال المركبة الجديدة
    final response = await _supabase
        .from('vehicles')
        .insert({
          'model': model,
          'plate_number': plateNumber,
          'status': status.name,
        })
        .select()
        .single();

    final vehicleId = response['id'];

    // 3. إضافة سجل في vehicle_assignments بحالة غير مفعلة
    await _supabase
        .from('vehicle_assignments')
        .insert({
          'vehicle_id': vehicleId,
          'is_active': false,
        })
        .select()
        .single();

    // 4. تحديث القائمة محليًا
    final newVehicle = VehicleEntity.fromMap(response);
    _vehicles.insert(0, newVehicle);
    _applyFilters();

    if (Get.context != null) {
      showSuccessVehicleAdded(Get.context!);
    }

    return true;
  } catch (e) {
    print(e.toString());
    _errorMessage.value = 'فشل في إضافة المركبة: ${e.toString()}';
    return false;
  } finally {
    _isLoading.value = false;
  }
}



  Future<bool> updateVehicle({
    required String id,
    String? model,
    String? plateNumber,
  }) async {
    try {
      _isLoading.value = true;
      _errorMessage.value = '';

      final updateData = {
        if (model != null) 'model': model,
        if (plateNumber != null) 'plate_number': plateNumber,
      };

      // Only update if there are changes
      if (updateData.isNotEmpty) {
        final response = await _supabase
            .from('vehicles')
            .update(updateData)
            .eq('id', id)
            .select()
            .single();

        final updatedVehicle = VehicleEntity.fromMap(response);
        final index = _vehicles.indexWhere((vehicle) => vehicle.id == id);
        if (index != -1) {
          _vehicles[index] = updatedVehicle;
        }
        _applyFilters();
      }

      if (Get.context != null) {
        showSuccessVehicleUpdated(Get.context!);
      }

      return true;
    } catch (e) {
      _errorMessage.value = 'فشل في تحديث المركبة: ${e.toString()}';
      return false;
    } finally {
      _isLoading.value = false;
    }
  }

  Future<bool> updateVehicleStatus(String id, VehicleStatus status) async {
    try {
      _isLoading.value = true;
      _errorMessage.value = '';

      final response = await _supabase
          .from('vehicles')
          .update({'status': status.name}) // Use .name instead of .toString()
          .eq('id', id)
          .select()
          .single();

      final updatedVehicle = VehicleEntity.fromMap(response);
      final index = _vehicles.indexWhere((vehicle) => vehicle.id == id);
      if (index != -1) {
        _vehicles[index] = updatedVehicle;
      }
      _applyFilters();

      return true;
    } catch (e) {
      _errorMessage.value = 'فشل في تحديث حالة المركبة: ${e.toString()}';
      return false;
    } finally {
      _isLoading.value = false;
    }
  }
  Future<bool> deleteVehicle(String id) async {
  try {
    _isLoading.value = true;
    _errorMessage.value = '';

    final vehicleId = int.parse(id);

    // 1. التحقق من وجود ارتباط نشط مع سائق
    final assignmentResponse = await _supabase
        .from('vehicle_assignments')
        .select()
        .eq('vehicle_id', vehicleId)
        .eq('is_active', true);

    if ((assignmentResponse as List).isNotEmpty) {
      // المركبة مرتبطة بسائق حاليًا
      if (Get.context != null) {
        Get.snackbar(
          'لا يمكن الحذف',
          'هذه المركبة مرتبطة بسائق حاليًا ولا يمكن حذفها.',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red.shade100,
          colorText: Colors.black,
        );
      }
      return false;
    }

    // 2. حذف سجلات التوكيل (vehicle_assignments) لهذه المركبة
    await _supabase
        .from('vehicle_assignments')
        .delete()
        .eq('vehicle_id', vehicleId);

    // 3. حذف المركبة من جدول vehicles
    await _supabase
        .from('vehicles')
        .delete()
        .eq('id', vehicleId);

    _vehicles.removeWhere((vehicle) => vehicle.id.toString() == id);
    _applyFilters();

    if (Get.context != null) {
      showSuccessVehicleDeleted(Get.context!);
    }

    return true;
  } catch (e) {
    _errorMessage.value = 'فشل في حذف المركبة: ${e.toString()}';
    return false;
  } finally {
    _isLoading.value = false;
  }
}


  Future<void> refreshVehicles() async {
    await loadVehicles();
  }

  void searchVehicles(String query) {
    _searchQuery.value = query;
    _applyFilters();
  }

  void filterByStatus(VehicleStatus? status) {
    _selectedStatus.value = status;
    _applyFilters();
  }

  void clearFilters() {
    _searchQuery.value = '';
    _selectedStatus.value = null;
    _applyFilters();
  }

  void _applyFilters() {
    List<VehicleEntity> filtered = List.from(_vehicles);

    if (_searchQuery.value.isNotEmpty) {
      final query = _searchQuery.value.toLowerCase().trim();
      filtered = filtered.where((vehicle) {
        return vehicle.model.toLowerCase().contains(query) ||
               vehicle.plateNumber.toLowerCase().contains(query) ||
               vehicle.vehicleStatus.displayName.toLowerCase().contains(query);
      }).toList();
    }

    if (_selectedStatus.value != null) {
      filtered = filtered.where((vehicle) =>
          vehicle.vehicleStatus == _selectedStatus.value).toList();
    }

    _filteredVehicles.value = filtered;
  }
}

extension VehicleStatusExtension on VehicleStatus {
  static VehicleStatus fromString(String status) {
    switch (status.toLowerCase()) {
      case 'in_service':
        return VehicleStatus.active;
      case 'out_of_service':
        return VehicleStatus.notActive;
      default:
        return VehicleStatus.active; // Default value
    }
  }
}