import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:united_accredited_company_manager_app/features/activity_log/data/models/active_model_su.dart';

class ActivityLogSupabaseDataSource {
  final SupabaseClient _supabase;

  ActivityLogSupabaseDataSource() : _supabase = Supabase.instance.client;

  Future<List<ActivityLog>> getAllActivities() async {
  final response = await _supabase
      .from('activity_logs')
      .select('''
        id,
        user_id,
        action,
        description,
        created_at,
        users (
          full_name,
          role_id,
          roles (
            name
          )
        )
      ''')
      .order('created_at', ascending: false);

  return response.map<ActivityLog>((log) {
    final user = log['users'] ?? {};
    final role = user['roles'] ?? {};

    return ActivityLog(
      id: log['id'],
      userId: log['user_id'],
      action: log['action'],
      description: log['description'],
      createdAt: DateTime.parse(log['created_at']),
      userName: user['full_name'],
      role: role['name'], // ✅ جلب اسم الدور
    );
  }).toList();
}


  // Future<void> addActivityLog({
  //   required String action,
  //   required String description,
  // }) async {
  //   final userId = _supabase.auth.currentUser?.id;
  //   if (userId == null) throw Exception('User not authenticated');

  //   await _supabase.from('activity_logs').insert({
  //     'user_id': userId,
  //     'action': action,
  //     'description': description,
  //   });
  // }
}