import '../entities/employee_entity.dart';
import '../enums/employee_role.dart';

/// Abstract repository interface for employee operations
/// This defines the contract for employee data operations in the domain layer
abstract class EmployeeRepository {
  /// Get all employees
  Future<List<EmployeeEntity>> getAllEmployees();

  /// Get employee by ID
  Future<EmployeeEntity?> getEmployeeById(String id);

  /// Add new employee
  Future<bool> addEmployee(EmployeeEntity employee);

  /// Update existing employee
  Future<bool> updateEmployee(EmployeeEntity employee);

  /// Delete employee by ID
  Future<bool> deleteEmployee(String id);

  /// Search employees by query
  Future<List<EmployeeEntity>> searchEmployees(String query);

  /// Filter employees by role
  Future<List<EmployeeEntity>> filterEmployeesByRole(EmployeeRole role);

  /// Filter employees by status
  Future<List<EmployeeEntity>> filterEmployeesByStatus(String status);

  /// Get employees count
  Future<int> getEmployeesCount();

  /// Get employees by multiple IDs
  Future<List<EmployeeEntity>> getEmployeesByIds(List<String> ids);

  /// Get next sequential employee ID
  Future<String> getNextEmployeeId();
  Future<List<EmployeeEntity>> getActiveEmployees();
    Future<List<EmployeeEntity>> getDrivers(); // أضفنا هذه الدالة
  Future<List<EmployeeEntity>> getSupervisors(); 
}
