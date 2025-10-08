class EmployeeEntity {
  final String? id;
  final String fullName;
  final String roleId;
  final String authUserId;
  final String email;
  final String phone;
  final String? roleName;
  final int? supervisorId;
  final String? licenseNumber;
  final String? nationality;
  final String? status; 

  EmployeeEntity({
    this.id,
    required this.fullName,
    required this.roleId,
    required this.authUserId,
    required this.email,
    required this.phone,
    this.roleName,
    this.supervisorId,
    this.licenseNumber,
    this.nationality,
    this.status, 
  });
}