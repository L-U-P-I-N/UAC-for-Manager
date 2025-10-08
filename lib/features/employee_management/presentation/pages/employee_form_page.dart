// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import '../../domain/entities/employee_entity.dart';
// import '../../domain/enums/employee_role.dart';
// // import '../controllers/employee_form_controller.dart';
// import '../controllers/employees_controller.dart';
// import 'package:united_accredited_company_manager_app/core/theme/app_colors.dart';
// import 'package:united_accredited_company_manager_app/core/theme/app_styles.dart';
// import 'package:united_accredited_company_manager_app/core/utility/responsive_helper.dart';
// import 'package:united_accredited_company_manager_app/core/utility/responsive_layout.dart';
// import 'package:united_accredited_company_manager_app/core/utility/responsive_text.dart';


// /// Employee form page following Clean Architecture
// /// Handles adding and editing employee information
// class EmployeeFormPage extends StatefulWidget {
//   final EmployeeEntity? employee;

//   const EmployeeFormPage({super.key, this.employee});

//   @override
//   State<EmployeeFormPage> createState() => _EmployeeFormPageState();
// }

// class _EmployeeFormPageState extends State<EmployeeFormPage> {
//   final EmployeeFormController _formController = Get.put(EmployeeFormController());
//   final EmployeesController _employeesController = Get.find<EmployeesController>();

//   @override
//   void initState() {
//     super.initState();
//     if (widget.employee != null) {
//       _formController.initializeForEdit(widget.employee!);
//     } else {
//       _formController.initializeForAdd();
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final textDirection = ResponsiveHelper.getTextDirection();
//     final spacing = AppStyles.getSpacing(context);

//     return Directionality(
//       textDirection: textDirection,
//       child: Scaffold(
//         appBar: _buildAppBar(context),
//         body: _buildBody(context, spacing),
//         bottomNavigationBar: _buildBottomActions(context, spacing),
//       ),
//     );
//   }

//   PreferredSizeWidget _buildAppBar(BuildContext context) {
//     return AppBar(
//       title: Obx(() => ResponsiveText(
//         _formController.isEditMode.value ? 'edit_employee'.tr : 'add_employee'.tr,
//         style: AppStyles.getHeadingStyle(context).copyWith(
//           color: AppColors.white,
//           fontWeight: FontWeight.bold,
//         ),
//       )),
//       backgroundColor: AppColors.primary,
//       foregroundColor: AppColors.white,
//       elevation: 0,
//       leading: IconButton(
//         onPressed: () => Get.back(),
//         icon: Icon(
//           ResponsiveHelper.getTextDirection() == TextDirection.rtl
//               ? Icons.arrow_forward
//               : Icons.arrow_back,
//         ),
//       ),
//     );
//   }

//   Widget _buildBody(BuildContext context, double spacing) {
//     return SingleChildScrollView(
//       padding: EdgeInsets.all(spacing),
//       child: Form(
//         key: _formController.formKey,
//         child: ResponsiveLayout.column(
//           context: context,
//           direction: ResponsiveHelper.getTextDirection(),
//           children: [
//             // Avatar Selection
//             _buildAvatarSection(context, spacing),
            
//             SizedBox(height: spacing * 2),
            
//             // Name Field
//             _buildNameField(context, spacing),
            
//             SizedBox(height: spacing * 1.5),
            
//             // Phone Field
//             _buildPhoneField(context, spacing),
            
//             SizedBox(height: spacing * 1.5),
            
//             // Role Selection
//             _buildRoleSelection(context, spacing),
            
//             SizedBox(height: spacing * 1.5),
            
//             // Status Selection
//             _buildStatusSelection(context, spacing),
            
//             SizedBox(height: spacing * 3),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildAvatarSection(BuildContext context, double spacing) {
//     final avatarSize = ResponsiveHelper.getValue(context, 80, 100, 120);
    
//     return ResponsiveLayout.column(
//       context: context,
//       direction: ResponsiveHelper.getTextDirection(),
//       children: [
//         ResponsiveText(
//           'employee_avatar'.tr,
//           style: AppStyles.getSubheadingStyle(context).copyWith(
//             fontWeight: FontWeight.w600,
//             color: AppColors.primaryText,
//           ),
//         ),
        
//         SizedBox(height: spacing),
        
//         Obx(() => GestureDetector(
//           onTap: _showAvatarSelection,
//           child: Container(
//             width: avatarSize,
//             height: avatarSize,
//             decoration: BoxDecoration(
//               shape: BoxShape.circle,
//               border: Border.all(
//                 color: AppColors.primary,
//                 width: 3,
//               ),
//               boxShadow: [
//                 BoxShadow(
//                   color: AppColors.shadowColor.withValues(alpha: 0.2),
//                   blurRadius: 8,
//                   offset: const Offset(0, 4),
//                 ),
//               ],
//             ),
//             child: ClipOval(
//               child: _formController.avatarUrl.value.isNotEmpty
//                   ? Image.asset(
//                       _formController.avatarUrl.value,
//                       width: avatarSize,
//                       height: avatarSize,
//                       fit: BoxFit.cover,
//                       errorBuilder: (context, error, stackTrace) => _buildDefaultAvatar(avatarSize),
//                     )
//                   : _buildDefaultAvatar(avatarSize),
//             ),
//           ),
//         )),
        
//         SizedBox(height: spacing * 0.5),
        
//         ResponsiveText(
//           'tap_to_change_avatar'.tr,
//           style: AppStyles.getCaptionStyle(context).copyWith(
//             color: AppColors.secondaryText,
//           ),
//           textAlign: TextAlign.center,
//         ),
//       ],
//     );
//   }

//   Widget _buildDefaultAvatar(double size) {
//     return Container(
//       width: size,
//       height: size,
//       decoration: BoxDecoration(
//         shape: BoxShape.circle,
//         gradient: LinearGradient(
//           colors: AppColors.primaryGradient,
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//         ),
//       ),
//       child: Icon(
//         Icons.person,
//         size: size * 0.6,
//         color: AppColors.white,
//       ),
//     );
//   }

//   Widget _buildNameField(BuildContext context, double spacing) {
//     return ResponsiveLayout.column(
//       context: context,
//       direction: ResponsiveHelper.getTextDirection(),
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         ResponsiveText(
//           'employee_name'.tr,
//           style: AppStyles.getBodyStyle(context).copyWith(
//             fontWeight: FontWeight.w600,
//             color: AppColors.primaryText,
//           ),
//         ),
        
//         SizedBox(height: spacing * 0.5),
        
//         TextFormField(
//           controller: _formController.nameController,
//           focusNode: _formController.nameFocusNode,
//           textDirection: ResponsiveHelper.getTextDirection(),
//           decoration: InputDecoration(
//             hintText: 'enter_employee_name'.tr,
//             prefixIcon: const Icon(Icons.person_outline),
//             border: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(12),
//               borderSide: const BorderSide(color: AppColors.borderColor),
//             ),
//             focusedBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(12),
//               borderSide: const BorderSide(color: AppColors.primary, width: 2),
//             ),
//             errorBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(12),
//               borderSide: const BorderSide(color: AppColors.error, width: 2),
//             ),
//             filled: true,
//             fillColor: AppColors.cardBackground,
//           ),
//           validator: _formController.validateName,
//           textInputAction: TextInputAction.next,
//         ),
//       ],
//     );
//   }

//   Widget _buildPhoneField(BuildContext context, double spacing) {
//     return ResponsiveLayout.column(
//       context: context,
//       direction: ResponsiveHelper.getTextDirection(),
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         ResponsiveText(
//           'phone_number'.tr,
//           style: AppStyles.getBodyStyle(context).copyWith(
//             fontWeight: FontWeight.w600,
//             color: AppColors.primaryText,
//           ),
//         ),

//         SizedBox(height: spacing * 0.5),

//         TextFormField(
//           controller: _formController.phoneController,
//           focusNode: _formController.phoneFocusNode,
//           keyboardType: TextInputType.phone,
//           decoration: InputDecoration(
//             hintText: '+966501234567',
//             prefixIcon: const Icon(Icons.phone_outlined),
//             border: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(12),
//               borderSide: const BorderSide(color: AppColors.borderColor),
//             ),
//             focusedBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(12),
//               borderSide: const BorderSide(color: AppColors.primary, width: 2),
//             ),
//             errorBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(12),
//               borderSide: const BorderSide(color: AppColors.error, width: 2),
//             ),
//             filled: true,
//             fillColor: AppColors.cardBackground,
//           ),
//           validator: _formController.validatePhone,
//           textInputAction: TextInputAction.next,
//         ),
//       ],
//     );
//   }

//   Widget _buildRoleSelection(BuildContext context, double spacing) {
//     return ResponsiveLayout.column(
//       context: context,
//       direction: ResponsiveHelper.getTextDirection(),
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         ResponsiveText(
//           'employee_role'.tr,
//           style: AppStyles.getBodyStyle(context).copyWith(
//             fontWeight: FontWeight.w600,
//             color: AppColors.primaryText,
//           ),
//         ),

//         SizedBox(height: spacing * 0.5),

//         Obx(() => DropdownButtonFormField<EmployeeRole>(
//           value: _formController.selectedRole.value,
//           decoration: InputDecoration(
//             prefixIcon: const Icon(Icons.work_outline),
//             border: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(12),
//               borderSide: const BorderSide(color: AppColors.borderColor),
//             ),
//             focusedBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(12),
//               borderSide: const BorderSide(color: AppColors.primary, width: 2),
//             ),
//             filled: true,
//             fillColor: AppColors.cardBackground,
//           ),
//           items: EmployeeRole.values.map((role) {
//             return DropdownMenuItem<EmployeeRole>(
//               value: role,
//               child: ResponsiveText(
//                 role.displayName,
//                 style: AppStyles.getBodyStyle(context),
//               ),
//             );
//           }).toList(),
//           onChanged: (role) {
//             if (role != null) {
//               _formController.setRole(role);
//             }
//           },
//         )),
//       ],
//     );
//   }

//   Widget _buildStatusSelection(BuildContext context, double spacing) {
//     return ResponsiveLayout.column(
//       context: context,
//       direction: ResponsiveHelper.getTextDirection(),
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         ResponsiveText(
//           'employee_status'.tr,
//           style: AppStyles.getBodyStyle(context).copyWith(
//             fontWeight: FontWeight.w600,
//             color: AppColors.primaryText,
//           ),
//         ),

//         SizedBox(height: spacing * 0.5),

//         Obx(() => DropdownButtonFormField<String>(
//           value: _formController.selectedStatus.value,
//           decoration: InputDecoration(
//             prefixIcon: const Icon(Icons.info_outline),
//             border: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(12),
//               borderSide: const BorderSide(color: AppColors.borderColor),
//             ),
//             focusedBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(12),
//               borderSide: const BorderSide(color: AppColors.primary, width: 2),
//             ),
//             filled: true,
//             fillColor: AppColors.cardBackground,
//           ),
//           items: _formController.statusOptions.map((status) {
//             return DropdownMenuItem<String>(
//               value: status,
//               child: ResponsiveText(
//                 _formController.getStatusDisplayName(status),
//                 style: AppStyles.getBodyStyle(context).copyWith(
//                   color: _formController.getStatusColor(status),
//                 ),
//               ),
//             );
//           }).toList(),
//           onChanged: (status) {
//             if (status != null) {
//               _formController.setStatus(status);
//             }
//           },
//         )),
//       ],
//     );
//   }



//   Widget _buildBottomActions(BuildContext context, double spacing) {
//     return Container(
//       padding: EdgeInsets.all(spacing),
//       decoration: const BoxDecoration(
//         color: AppColors.cardBackground,
//         border: Border(top: BorderSide(color: AppColors.borderColor)),
//       ),
//       child: ResponsiveLayout.row(
//         context: context,
//         direction: ResponsiveHelper.getTextDirection(),
//         children: [
//           // Cancel Button
//           Expanded(
//             child: OutlinedButton(
//               onPressed: () => Get.back(),
//               style: OutlinedButton.styleFrom(
//                 foregroundColor: AppColors.secondaryText,
//                 side: const BorderSide(color: AppColors.borderColor),
//                 padding: EdgeInsets.symmetric(vertical: spacing),
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//               ),
//               child: ResponsiveText('cancel'.tr),
//             ),
//           ),

//           SizedBox(width: spacing),

//           // Save Button
//           Expanded(
//             flex: 2,
//             child: Obx(() => ElevatedButton(
//               onPressed: _formController.isLoading.value ? null : _saveEmployee,
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: AppColors.primary,
//                 foregroundColor: AppColors.white,
//                 padding: EdgeInsets.symmetric(vertical: spacing),
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//               ),
//               child: _formController.isLoading.value
//                   ? const SizedBox(
//                       height: 20,
//                       width: 20,
//                       child: CircularProgressIndicator(
//                         strokeWidth: 2,
//                         valueColor: AlwaysStoppedAnimation<Color>(AppColors.white),
//                       ),
//                     )
//                   : ResponsiveText(
//                       _formController.isEditMode.value ? 'update'.tr : 'save'.tr,
//                       style: const TextStyle(fontWeight: FontWeight.bold),
//                     ),
//             )),
//           ),
//         ],
//       ),
//     );
//   }

//   void _showAvatarSelection() {
//     Get.bottomSheet(
//       Container(
//         padding: const EdgeInsets.all(20),
//         decoration: const BoxDecoration(
//           color: AppColors.cardBackground,
//           borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//         ),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             ResponsiveText(
//               'select_avatar'.tr,
//               style: AppStyles.getSubheadingStyle(context).copyWith(
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//             const SizedBox(height: 20),
//             GridView.builder(
//               shrinkWrap: true,
//               gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//                 crossAxisCount: 4,
//                 crossAxisSpacing: 10,
//                 mainAxisSpacing: 10,
//               ),
//               itemCount: _formController.defaultAvatars.length,
//               itemBuilder: (context, index) {
//                 final avatarUrl = _formController.defaultAvatars[index];
//                 return GestureDetector(
//                   onTap: () {
//                     _formController.setAvatar(avatarUrl);
//                     Get.back();
//                   },
//                   child: Container(
//                     decoration: BoxDecoration(
//                       shape: BoxShape.circle,
//                       border: Border.all(
//                         color: _formController.avatarUrl.value == avatarUrl
//                             ? AppColors.primary
//                             : AppColors.borderColor,
//                         width: 2,
//                       ),
//                     ),
//                     child: ClipOval(
//                       child: Image.asset(
//                         avatarUrl,
//                         fit: BoxFit.cover,
//                         errorBuilder: (context, error, stackTrace) =>
//                             _buildDefaultAvatar(60),
//                       ),
//                     ),
//                   ),
//                 );
//               },
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Future<void> _saveEmployee() async {
//     if (!_formController.validateForm()) {
//       return;
//     }

//     _formController.isLoading.value = true;

//     try {
//       final employee = await _formController.createEmployeeFromForm();

//       bool success;
//       if (_formController.isEditMode.value) {
//         success = await _employeesController.updateEmployee(employee);
//       } else {
//         success = await _employeesController.addEmployee(employee);
//       }

//       if (success) {
//         Get.back(); // Return to previous screen
//       }
//     } catch (e) {
//       Get.snackbar(
//         'error'.tr,
//         'operation_failed'.tr,
//         snackPosition: SnackPosition.BOTTOM,
//         backgroundColor: AppColors.error,
//         colorText: AppColors.white,
//       );
//     } finally {
//       _formController.isLoading.value = false;
//     }
//   }
// }
