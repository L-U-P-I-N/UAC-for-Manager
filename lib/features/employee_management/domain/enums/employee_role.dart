/// Employee role enumeration for domain layer
/// Defines the available roles for employees in the system
enum EmployeeRole {
  driver,
  supervisor;

  /// Display names for UI (Arabic)
  String get displayName {
    switch (this) {
      case EmployeeRole.driver:
        return 'سائق';
      case EmployeeRole.supervisor:
        return 'مشرف';
    }
  }

  /// API names for backend communication
  String get apiName {
    switch (this) {
      case EmployeeRole.driver:
        return 'driver';
      case EmployeeRole.supervisor:
        return 'supervisor';
    }
  }

  /// Icon paths for UI representation
  String get iconPath {
    switch (this) {
      case EmployeeRole.driver:
        return 'assets/icons/driver_icon.png';
      case EmployeeRole.supervisor:
        return 'assets/icons/supervisor_icon.png';
    }
  }

  /// Color hex codes for role-specific styling
  String get colorHex {
    switch (this) {
      case EmployeeRole.driver:
        return '#2196F3'; // Blue
      case EmployeeRole.supervisor:
        return '#4CAF50'; // Green
    }
  }

  /// Create role from string value
  static EmployeeRole fromString(String role) {
    switch (role.toLowerCase()) {
      case 'driver':
      case 'سائق':
        return EmployeeRole.driver;
      case 'supervisor':
      case 'مشرف':
        return EmployeeRole.supervisor;
      default:
        return EmployeeRole.driver; // Default fallback
    }
  }

  /// Get all available roles
  static List<EmployeeRole> get allRoles => EmployeeRole.values;

  /// Get all display names for UI dropdowns
  static List<String> get displayNames => 
      EmployeeRole.values.map((role) => role.displayName).toList();
}
