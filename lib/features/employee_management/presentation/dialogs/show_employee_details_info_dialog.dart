// import 'package:flutter/material.dart';
// import '../../domain/entities/employee_entity.dart';

// void showEmployeeDetailsInfoDialog(
//   BuildContext context, {
//   required EmployeeEntity employee,
// }) {
//   showDialog(
//     context: context,
//     builder: (context) {
//       return Dialog(
//         backgroundColor: Colors.transparent,
//         child: Container(
//           width: MediaQuery.of(context).size.width * 0.9,
//           constraints: const BoxConstraints(maxWidth: 400),
//           decoration: BoxDecoration(
//             color: Colors.white,
//             borderRadius: BorderRadius.circular(16),
//             boxShadow: [
//               BoxShadow(
//                 color: Colors.black.withValues(alpha: 0.25),
//                 blurRadius: 12,
//                 offset: const Offset(0, 6),
//               ),
//             ],
//           ),
//           child: Directionality(
//             textDirection: TextDirection.rtl,
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 _buildCenteredHeader(context),
//                 Flexible(
//                   child: SingleChildScrollView(
//                     padding: const EdgeInsets.all(8),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         _buildEmployeeNameSection(employee.name),
//                         const SizedBox(height: 8),
//                         _buildStatusInfoSection(employee.status, employee.role.displayName),
//                         const SizedBox(height: 8),
//                         _buildEmployeeDetailsSection(employee),
//                         const SizedBox(height: 8),
//                         _buildContactInfoSection(employee),
//                         const SizedBox(height: 8),
//                         _buildSecurityInfoSection(employee),
//                       ],
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       );
//     },
//   );
// }

// /// Builds the centered header for dialog with close button and title
// Widget _buildCenteredHeader(BuildContext context) {
//   return Container(
//     decoration: const BoxDecoration(
//       color: Color(0xFF2196F3),
//       borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
//     ),
//     child: Container(
//       padding: const EdgeInsets.all(8),
//       child: Row(
//         children: [
//           // Close button (left side for RTL)
//           Container(
//             decoration: BoxDecoration(
//               color: Colors.white.withValues(alpha: 0.2),
//               shape: BoxShape.circle,
//             ),
//             child: IconButton(
//               onPressed: () => Navigator.pop(context),
//               icon: const Icon(
//                 Icons.close_rounded,
//                 color: Colors.white,
//                 size: 20,
//               ),
//               padding: const EdgeInsets.all(8),
//               constraints: const BoxConstraints(
//                 minWidth: 36,
//                 minHeight: 36,
//               ),
//             ),
//           ),
//           // Centered Employee Details title
//           Expanded(
//             child: const Text(
//               'معلومات الموظف',
//               style: TextStyle(
//                 fontSize: 20,
//                 fontWeight: FontWeight.bold,
//                 color: Colors.white,
//                 fontFamily: 'Cairo',
//               ),
//               textAlign: TextAlign.center,
//               textDirection: TextDirection.rtl,
//             ),
//           ),
//           // Spacer to balance the close button (invisible)
//           const SizedBox(width: 52), // Same width as close button container
//         ],
//       ),
//     ),
//   );
// }

// /// Builds the employee name section with compact styling
// Widget _buildEmployeeNameSection(String name) {
//   return Container(
//     padding: const EdgeInsets.all(8),
//     decoration: BoxDecoration(
//       gradient: LinearGradient(
//         colors: [
//           const Color(0xFF2196F3).withValues(alpha: 0.1),
//           const Color(0xFF4CAF50).withValues(alpha: 0.1),
//         ],
//       ),
//       borderRadius: BorderRadius.circular(12),
//       border: Border.all(
//         color: const Color(0xFF2196F3).withValues(alpha: 0.3),
//         width: 1,
//       ),
//     ),
//     child: Row(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Container(
//           padding: const EdgeInsets.all(8),
//           decoration: BoxDecoration(
//             color: const Color(0xFF2196F3),
//             borderRadius: BorderRadius.circular(10),
//           ),
//           child: const Icon(
//             Icons.person_outlined,
//             color: Colors.white,
//             size: 20,
//           ),
//         ),
//         const SizedBox(width: 8),
//         Expanded(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               const Text(
//                 'الاسم الكامل',
//                 style: TextStyle(
//                   fontSize: 13,
//                   fontWeight: FontWeight.w600,
//                   color: Color(0xFF2196F3),
//                   fontFamily: 'Cairo',
//                 ),
//               ),
//               const SizedBox(height: 2),
//               Text(
//                 name,
//                 style: const TextStyle(
//                   fontSize: 16,
//                   fontWeight: FontWeight.bold,
//                   color: Color(0xFF1A1A1A),
//                   fontFamily: 'Cairo',
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ],
//     ),
//   );
// }

// /// Builds the status and role information section with compact design
// Widget _buildStatusInfoSection(String status, String role) {
//   // Determine status color and text
//   Color statusColor;
//   String statusText;
  
//   switch (status.toLowerCase()) {
//     case 'active':
//       statusColor = const Color(0xFF4CAF50);
//       statusText = 'نشط';
//       break;
//     case 'inactive':
//     case 'suspended':
//       statusColor = const Color(0xFFF44336);
//       statusText = 'غير نشط';
//       break;
//     default:
//       statusColor = const Color(0xFFFF9800);
//       statusText = status;
//   }

//   return Container(
//     padding: const EdgeInsets.all(8),
//     decoration: BoxDecoration(
//       color: const Color(0xFFF5F7FA),
//       borderRadius: BorderRadius.circular(12),
//       border: Border.all(
//         color: const Color(0x1A000000),
//         width: 2,
//       ),
//     ),
//     child: Row(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Expanded(
//           child: _buildStatusItem(
//             label: 'حالة التوظيف',
//             value: statusText,
//             icon: Icons.work_history_outlined,
//             color: statusColor,
//           ),
//         ),
//         Container(
//           width: 1,
//           height: 45,
//           decoration: BoxDecoration(
//             gradient: LinearGradient(
//               begin: Alignment.topCenter,
//               end: Alignment.bottomCenter,
//               colors: [
//                 Colors.transparent,
//                 const Color(0xFF2196F3).withValues(alpha: 0.4),
//                 Colors.transparent,
//               ],
//             ),
//           ),
//         ),
//         Expanded(
//           child: _buildStatusItem(
//             label: 'المسمى الوظيفي',
//             value: role,
//             icon: Icons.badge_outlined,
//             color: const Color(0xFF2196F3),
//           ),
//         ),
//       ],
//     ),
//   );
// }

// /// Builds individual status item with compact design
// Widget _buildStatusItem({
//   required String label,
//   required String value,
//   required IconData icon,
//   required Color color,
// }) {
//   return Column(
//     children: [
//       Container(
//         padding: const EdgeInsets.all(5),
//         decoration: BoxDecoration(
//           color: color.withValues(alpha: 0.1),
//           borderRadius: BorderRadius.circular(8),
//         ),
//         child: Icon(
//           icon,
//           size: 18,
//           color: color,
//         ),
//       ),
//       const SizedBox(height: 8),
//       Text(
//         label,
//         style: TextStyle(
//           fontSize: 10,
//           fontWeight: FontWeight.w600,
//           color: color,
//           fontFamily: 'Cairo',
//         ),
//         textAlign: TextAlign.center,
//       ),
//       const SizedBox(height: 2),
//       Text(
//         value,
//         style: const TextStyle(
//           fontSize: 13,
//           fontWeight: FontWeight.w500,
//           color: Color(0xFF424242),
//           fontFamily: 'Cairo',
//         ),
//         textAlign: TextAlign.center,
//       ),
//     ],
//   );
// }

// /// Builds the employee details section with compact design
// Widget _buildEmployeeDetailsSection(EmployeeEntity employee) {
//   return Container(
//     padding: const EdgeInsets.all(8),
//     decoration: BoxDecoration(
//       color: Colors.white,
//       borderRadius: BorderRadius.circular(12),
//       border: Border.all(
//         color: const Color(0xFFE1E5E9),
//         width: 1,
//       ),
//       boxShadow: [
//         BoxShadow(
//           color: Colors.black.withValues(alpha: 0.2),
//           blurRadius: 6,
//           offset: const Offset(0, 1),
//         ),
//       ],
//     ),
//     child: Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         _buildDetailRow('رقم الموظف', employee.id, Icons.badge_outlined),
//         const SizedBox(height: 8),
//         _buildDetailRow('رقم الهاتف', employee.phone, Icons.phone_outlined),
//         const SizedBox(height: 8),
//         _buildDetailRow('تاريخ الانضمام', _formatDate(employee.joinDate), Icons.event_outlined),
//       ],
//     ),
//   );
// }

// /// Builds the contact information section
// Widget _buildContactInfoSection(EmployeeEntity employee) {
//   return Column(
//     crossAxisAlignment: CrossAxisAlignment.stretch,
//     children: [
//       Container(
//         padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//         decoration: BoxDecoration(
//           gradient: LinearGradient(
//             colors: [
//               const Color(0xFF2196F3).withValues(alpha: 0.1),
//               const Color(0xFF4CAF50).withValues(alpha: 0.1),
//             ],
//           ),
//           borderRadius: BorderRadius.circular(8),
//           border: Border.all(
//             color: const Color(0xFF2196F3).withValues(alpha: 0.3),
//             width: 1,
//           ),
//         ),
//         child: const Row(
//           children: [
//             Icon(
//               Icons.contact_mail_outlined,
//               color: Color(0xFF2196F3),
//               size: 16,
//             ),
//             SizedBox(width: 6),
//             Text(
//               'معلومات الاتصال',
//               style: TextStyle(
//                 fontSize: 14,
//                 fontWeight: FontWeight.bold,
//                 color: Color(0xFF2196F3),
//                 fontFamily: 'Cairo',
//               ),
//             ),
//           ],
//         ),
//       ),
//       const SizedBox(height: 8),
//       Container(
//         padding: const EdgeInsets.all(8),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(12),
//           border: Border.all(
//             color: const Color(0x1A000000),
//             width: 2,
//           ),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.black.withValues(alpha: 0.2),
//               blurRadius: 6,
//               offset: const Offset(0, 1),
//             ),
//           ],
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             _buildContactRow('البريد الإلكتروني', employee.email.isNotEmpty ? employee.email : 'غير محدد', Icons.email_outlined),
//             const SizedBox(height: 8),
//             _buildContactRow('رقم البطاقة/الجواز', employee.idCardNumber.isNotEmpty ? employee.idCardNumber : 'غير محدد', Icons.credit_card_outlined),
//           ],
//         ),
//       ),
//     ],
//   );
// }

// /// Builds the security information section with password field
// Widget _buildSecurityInfoSection(EmployeeEntity employee) {
//   return Column(
//     crossAxisAlignment: CrossAxisAlignment.stretch,
//     children: [
//       Container(
//         padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//         decoration: BoxDecoration(
//           gradient: LinearGradient(
//             colors: [
//               const Color(0xFFFF6B35).withValues(alpha: 0.1),
//               const Color(0xFFF44336).withValues(alpha: 0.1),
//             ],
//           ),
//           borderRadius: BorderRadius.circular(8),
//           border: Border.all(
//             color: const Color(0xFFFF6B35).withValues(alpha: 0.3),
//             width: 1,
//           ),
//         ),
//         child: const Row(
//           children: [
//             Icon(
//               Icons.security_outlined,
//               color: Color(0xFFFF6B35),
//               size: 16,
//             ),
//             SizedBox(width: 6),
//             Text(
//               'معلومات الأمان',
//               style: TextStyle(
//                 fontSize: 14,
//                 fontWeight: FontWeight.bold,
//                 color: Color(0xFFFF6B35),
//                 fontFamily: 'Cairo',
//               ),
//             ),
//           ],
//         ),
//       ),
//       const SizedBox(height: 8),
//       Container(
//         padding: const EdgeInsets.all(8),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(12),
//           border: Border.all(
//             color: const Color(0x1A000000),
//             width: 2,
//           ),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.black.withValues(alpha: 0.2),
//               blurRadius: 6,
//               offset: const Offset(0, 1),
//             ),
//           ],
//         ),
//         child: PasswordField(password: employee.password),
//       ),
//     ],
//   );
// }

// /// Builds individual detail row with compact icon design
// Widget _buildDetailRow(String title, String value, IconData icon) {
//   return Row(
//     children: [
//       Container(
//         padding: const EdgeInsets.all(6),
//         decoration: BoxDecoration(
//           color: const Color(0xFF2196F3).withValues(alpha: 0.1),
//           borderRadius: BorderRadius.circular(6),
//         ),
//         child: Icon(
//           icon,
//           size: 16,
//           color: const Color(0xFF2196F3),
//         ),
//       ),
//       const SizedBox(width: 8),
//       Expanded(
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               title,
//               style: const TextStyle(
//                 fontSize: 11,
//                 fontWeight: FontWeight.w600,
//                 color: Color(0xFF757575),
//                 fontFamily: 'Cairo',
//               ),
//             ),
//             const SizedBox(height: 2),
//             Text(
//               value,
//               style: const TextStyle(
//                 fontSize: 14,
//                 fontWeight: FontWeight.w500,
//                 color: Color(0xFF424242),
//                 fontFamily: 'Cairo',
//               ),
//             ),
//           ],
//         ),
//       ),
//     ],
//   );
// }

// /// Builds individual contact row with compact icon design
// Widget _buildContactRow(String title, String value, IconData icon) {
//   return Row(
//     children: [
//       Container(
//         padding: const EdgeInsets.all(6),
//         decoration: BoxDecoration(
//           color: const Color(0xFF4CAF50).withValues(alpha: 0.1),
//           borderRadius: BorderRadius.circular(6),
//         ),
//         child: Icon(
//           icon,
//           size: 16,
//           color: const Color(0xFF4CAF50),
//         ),
//       ),
//       const SizedBox(width: 8),
//       Expanded(
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               title,
//               style: const TextStyle(
//                 fontSize: 11,
//                 fontWeight: FontWeight.w600,
//                 color: Color(0xFF757575),
//                 fontFamily: 'Cairo',
//               ),
//             ),
//             const SizedBox(height: 2),
//             Text(
//               value,
//               style: const TextStyle(
//                 fontSize: 14,
//                 fontWeight: FontWeight.w500,
//                 color: Color(0xFF424242),
//                 fontFamily: 'Cairo',
//               ),
//             ),
//           ],
//         ),
//       ),
//     ],
//   );
// }

// /// Helper function to format date
// String _formatDate(DateTime date) {
//   return '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}';
// }

// /// Password field widget with toggle visibility
// class PasswordField extends StatefulWidget {
//   final String password;

//   const PasswordField({super.key, required this.password});

//   @override
//   State<PasswordField> createState() => _PasswordFieldState();
// }

// class _PasswordFieldState extends State<PasswordField> {
//   bool _isPasswordVisible = false;
//   String get _maskedPassword => '•' * (widget.password.isNotEmpty ? widget.password.length : 8);

//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       children: [
//         Container(
//           padding: const EdgeInsets.all(6),
//           decoration: BoxDecoration(
//             color: const Color(0xFFFF6B35).withValues(alpha: 0.1),
//             borderRadius: BorderRadius.circular(6),
//           ),
//           child: Icon(
//             Icons.lock_outline,
//             size: 16,
//             color: const Color(0xFFFF6B35),
//           ),
//         ),
//         const SizedBox(width: 12),
//         Expanded(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               const Text(
//                 'كلمة المرور',
//                 style: TextStyle(
//                   fontSize: 11,
//                   fontWeight: FontWeight.w600,
//                   color: Color(0xFF757575),
//                   fontFamily: 'Cairo',
//                 ),
//               ),
//               const SizedBox(height: 2),
//               Row(
//                 children: [
//                   Expanded(
//                     child: Text(
//                       _isPasswordVisible ? widget.password : _maskedPassword,
//                       style: const TextStyle(
//                         fontSize: 14,
//                         fontWeight: FontWeight.w500,
//                         color: Color(0xFF424242),
//                         fontFamily: 'Cairo',
//                       ),
//                     ),
//                   ),
//                   const SizedBox(width: 8),
//                   GestureDetector(
//                     onTap: () {
//                       setState(() {
//                         _isPasswordVisible = !_isPasswordVisible;
//                       });
//                     },
//                     child: Container(
//                       padding: const EdgeInsets.all(4),
//                       decoration: BoxDecoration(
//                         color: const Color(0xFFFF6B35).withValues(alpha: 0.1),
//                         borderRadius: BorderRadius.circular(4),
//                       ),
//                       child: Icon(
//                         _isPasswordVisible ? Icons.visibility_off : Icons.visibility,
//                         size: 16,
//                         color: const Color(0xFFFF6B35),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         ),
//       ],
//     );
//   }
// }
