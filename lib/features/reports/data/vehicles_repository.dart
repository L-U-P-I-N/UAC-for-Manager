// import 'package:get/get.dart';
import 'package:united_accredited_company_manager_app/core/routes/supabase.dart';
// import 'package:supabase/supabase.dart';

class VehiclesRepository {
  // final SupabaseService SupabaseConfig = Get.find<SupabaseService>();

  Future<List<Map<String, dynamic>>> getAvailableVehicles() async {
    final response = await SupabaseConfig.client
        .from('vehicles')
        .select('*')
        .eq('status', 'available')
        ;
    return List<Map<String, dynamic>>.from(response);
  }

  Future<void> updateVehicleStatus(int vehicleId, String status) async {
    await SupabaseConfig.client
        .from('vehicles')
        .update({'status': status})
        .eq('id', vehicleId)
        ;
  }

  Future<List<Map<String, dynamic>>> getVehicleMaintenanceHistory(int vehicleId) async {
    final response = await SupabaseConfig.client
        .from('maintenance')
        .select('*')
        .eq('vehicle_id', vehicleId)
        .order('created_at', ascending: false)
        ;
    return List<Map<String, dynamic>>.from(response);
  }
}