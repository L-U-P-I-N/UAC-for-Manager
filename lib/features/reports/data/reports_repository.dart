import 'package:flutter/material.dart';
import 'package:united_accredited_company_manager_app/core/routes/supabase.dart';

class ReportsRepository {
  Future<int> getTotalTasks(DateTimeRange? dateRange) async {
    final query = SupabaseConfig.client.from('tasks').select('id');

    final response = dateRange != null
        ? await query
            .filter('created_at', 'gte', dateRange.start.toIso8601String())
            .filter('created_at', 'lte', dateRange.end.toIso8601String())
        : await query;

    return response.length;
  }

  Future<int> getCompletedTasks(DateTimeRange? dateRange) async {
    final query = SupabaseConfig.client
        .from('tasks')
        .select('id')
        .filter('status', 'eq', 'completed');

    final response = dateRange != null
        ? await query
            .filter('created_at', 'gte', dateRange.start.toIso8601String())
            .filter('created_at', 'lte', dateRange.end.toIso8601String())
        : await query;

    return response.length;
  }

  Future<int> getTotalEmployees() async {
    final response = await SupabaseConfig.client
        .from('users')
        .select('id')
        .filter('role_id', 'eq', 3);
    return response.length;
  }

  Future<int> getActiveEmployees() async {
    final response = await SupabaseConfig.client
        .from('drivers')
        .select('id')
        .filter('status', 'eq', 'active');
    return response.length;
  }

  Future<int> getTotalVehicles() async {
    final response = await SupabaseConfig.client
        .from('vehicles')
        .select('id');
    return response.length;
  }

  Future<int> getAvailableVehicles() async {
    final response = await SupabaseConfig.client
        .from('vehicles')
        .select('id')
        .filter('status', 'eq', 'active');
    return response.length;
  }

  Future<List<Map<String, dynamic>>> getRecentActivities(DateTimeRange? dateRange) async {
    final query = SupabaseConfig.client
        .from('trip_issues')
        .select('*');

    final tripIssues = dateRange != null
        ? await query
            .filter('reported_at', 'gte', dateRange.start.toIso8601String())
            .filter('reported_at', 'lte', dateRange.end.toIso8601String())
            .order('reported_at', ascending: false)
            .limit(5)
        : await query
            .order('reported_at', ascending: false)
            .limit(5);

    final maintenanceQuery = SupabaseConfig.client
        .from('maintenance')
        .select('*');

    final maintenance = dateRange != null
        ? await maintenanceQuery
            .filter('created_at', 'gte', dateRange.start.toIso8601String())
            .filter('created_at', 'lte', dateRange.end.toIso8601String())
            .order('created_at', ascending: false)
            .limit(5)
        : await maintenanceQuery
            .order('created_at', ascending: false)
            .limit(5);

    final allActivities = [
      ..._mapTripIssuesToActivities(tripIssues),
      ..._mapMaintenanceToActivities(maintenance),
    ];

    allActivities.sort((a, b) => (b['timestamp'] as String).compareTo(a['timestamp'] as String));
    return allActivities.take(5).toList();
  }

  List<Map<String, dynamic>> _mapTripIssuesToActivities(List<dynamic> tripIssues) {
    return tripIssues.map((issue) {
      return {
        'id': issue['id'],
        'type': 'trip_issue',
        'title': 'مشكلة في الرحلة ${issue['trip_id']}',
        'description': issue['description'] ?? 'لا يوجد وصف',
        'timestamp': issue['reported_at'],
        'icon': Icons.warning_rounded,
        'color': Colors.orange.value,
        'is_resolved': issue['resolved_at'] != null,
      };
    }).toList();
  }

  List<Map<String, dynamic>> _mapMaintenanceToActivities(List<dynamic> maintenance) {
    return maintenance.map((record) {
      return {
        'id': record['id'],
        'type': 'maintenance',
        'title': 'صيانة المركبة ${record['vehicle_id']}',
        'description': record['description'] ?? 'لا يوجد وصف',
        'timestamp': record['created_at'],
        'icon': Icons.build_rounded,
        'color': Colors.blue.value,
        'is_completed': record['done_or_not'] ?? false,
      };
    }).toList();
  }

  Future<Map<String, int>> getTasksStatusStats(DateTimeRange? dateRange) async {
    final query = SupabaseConfig.client
        .from('tasks')
        .select('status, count(*) as count');

    final response = dateRange != null
        ? await query
            .filter('created_at', 'gte', dateRange.start.toIso8601String())
            .filter('created_at', 'lte', dateRange.end.toIso8601String())
        : await query;

    final stats = {
      'completed': 0,
      'pending': 0,
      'canceled': 0,
    };

    for (var item in response) {
      final status = item['status'].toString().toLowerCase();
      final count = int.tryParse(item['count'].toString()) ?? 0;

      if (status.contains('complete')) stats['completed'] = count;
      else if (status.contains('pending')) stats['pending'] = count;
      else if (status.contains('cancel')) stats['canceled'] = count;
    }

    return stats;
  }

  Future<Map<String, int>> getVehiclesStatusStats() async {
    final response = await SupabaseConfig.client
        .from('vehicles')
        .select('status, count(*) as count');

    final stats = {
      'active': 0,
      'not_active': 0,
      'maintenance': 0,
    };

    for (var item in response) {
      final status = item['status'].toString().toLowerCase();
      final count = int.tryParse(item['count'].toString()) ?? 0;

      if (status.contains('available')) stats['available'] = count;
      else if (status.contains('in_use')) stats['in_use'] = count;
      else if (status.contains('maintenance')) stats['maintenance'] = count;
    }

    return stats;
  }

  Future<List<Map<String, dynamic>>> getTasksByEmployee() async {
    final response = await SupabaseConfig.client
        .from('tasks')
        .select('assigned_by, count(*) as count');
    
    return response.map((item) {
      return {
        'drivers_id': item['assigned_to'],
        'task_count': int.tryParse(item['count'].toString()) ?? 0,
      };
    }).toList();
  }
}