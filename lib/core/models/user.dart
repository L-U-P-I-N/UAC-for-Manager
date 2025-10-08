class AppUser {
  final String id;
  final String email;
  final String fullName;
  final String role;
  final DriverDetails? driverDetails;

  AppUser({
    required this.id,
    required this.email,
    required this.fullName,
    required this.role,
    this.driverDetails,
  });

  AppUser copyWith({
    String? id,
    String? email,
    String? fullName,
    String? role,
    DriverDetails? driverDetails,
  }) {
    return AppUser(
      id: id ?? this.id,
      email: email ?? this.email,
      fullName: fullName ?? this.fullName,
      role: role ?? this.role,
      driverDetails: driverDetails ?? this.driverDetails,
    );
  }
}

class DriverDetails {
  final String id;
  
  final String status;

  DriverDetails({
    required this.id,
    required this.status,
  });

  factory DriverDetails.fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return DriverDetails(
        id: '',
        status: 'not_working',
      );
    }

    return DriverDetails(
      id: json['id']?.toString() ?? '',
      status: json['status']?.toString() ?? 'not_working',
    );
  }

  DriverDetails copyWith({
    String? id,
    
    String? status,
  }) {
    return DriverDetails(
      id: id ?? this.id,
      status: status ?? this.status,
    );
  }
}
