// import 'package:get/get.dart';
// import 'package:supabase/supabase.dart';
import 'package:united_accredited_company_manager_app/core/routes/supabase.dart';

class TasksRepository {
  // final SupabaseConfig _supabaseService = Get.find<SupabaseConfig>();

  Future<List<Map<String, dynamic>>> getTasksByDriver(int driverId) async {
    final response = await SupabaseConfig.client
        .from('tasks')
        .select('*')
        .eq('assigned_to', driverId)
        ;
    return List<Map<String, dynamic>>.from(response ?? []);
  }

  Future<void> updateTaskStatus(int taskId, String status) async {
    await SupabaseConfig.client
        .from('tasks')
        .update({'status': status})
        .eq('id', taskId)
        ;
  }

  Future<Map<String, dynamic>> createTask(Map<String, dynamic> taskData) async {
    final response = await SupabaseConfig.client
        .from('tasks')
        .insert(taskData)
        .select()
        .single()
        ;
    return response;
  }
}