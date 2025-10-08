import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:united_accredited_company_manager_app/core/theme/app_colors.dart';
import 'package:united_accredited_company_manager_app/core/theme/app_styles.dart';
import 'package:united_accredited_company_manager_app/core/utility/responsive_helper.dart';
import 'package:united_accredited_company_manager_app/features/employee_management/domain/entities/employee_entity.dart';
// import 'package:united_accredited_company_manager_app/features/employee_management/presentation/pages/employee_form_page.dart';

class EmployeeDetailsPage extends StatelessWidget {
  final EmployeeEntity employee;

  const EmployeeDetailsPage({Key? key, required this.employee})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    final spacing = AppStyles.getSpacing(context);
    final textDirection = ResponsiveHelper.getTextDirection();

    return Directionality(
      textDirection: textDirection,
      child: Scaffold(
        appBar: _buildAppBar(context),
        body: SingleChildScrollView(
          padding: EdgeInsets.all(spacing),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Card with Avatar
              _buildHeaderCard(context, spacing),

              SizedBox(height: spacing * 1.5),

              // Personal Information Card
              _buildInfoCard(
                context: context,
                spacing: spacing,
                title: 'المعلومات الشخصية',
                children: [
                  _buildInfoRow(
                    context: context,
                    label: 'الاسم الكامل',
                    value: employee.fullName,
                    icon: Icons.person,
                  ),
                  _buildDivider(spacing),
                  _buildInfoRow(
                    context: context,
                    label: 'رقم الجوال',
                    value:
                        employee.phone.isNotEmpty
                            ? employee.phone
                            : 'غير متوفر',
                    icon: Icons.phone,
                  ),
                  _buildDivider(spacing),
                  _buildInfoRow(
                    context: context,
                    label: 'البريد الإلكتروني',
                    value:
                        employee.email.isNotEmpty
                            ? employee.email
                            : 'غير متوفر',
                    icon: Icons.email,
                  ),
                ],
              ),

              SizedBox(height: spacing),

              // Work Information Card
              _buildInfoCard(
                context: context,
                spacing: spacing,
                title: 'المعلومات الوظيفية',
                children: [
                  _buildInfoRow(
                    context: context,
                    label: 'الوظيفة',
                    value: employee.roleName ?? 'غير محدد',
                    icon: Icons.work,
                  ),
                  _buildDivider(spacing),
                  _buildInfoRow(
                    context: context,
                    label: 'رقم الموظف',
                    value: employee.id ?? 'غير متوفر',
                    icon: Icons.badge,
                  ),
                ],
              ),

              // Additional Information if available
              if (employee.licenseNumber != null ||
                  employee.nationality != null) ...[
                SizedBox(height: spacing),
                _buildInfoCard(
                  context: context,
                  spacing: spacing,
                  title: 'معلومات إضافية',
                  children: [
                    if (employee.licenseNumber != null &&
                        employee.licenseNumber!.isNotEmpty) ...[
                      _buildInfoRow(
                        context: context,
                        label: 'رقم الرخصة',
                        value: employee.licenseNumber!,
                        icon: Icons.drive_eta,
                      ),
                      if (employee.nationality != null) _buildDivider(spacing),
                    ],
                    if (employee.nationality != null &&
                        employee.nationality!.isNotEmpty)
                      _buildInfoRow(
                        context: context,
                        label: 'الجنسية',
                        value: employee.nationality!,
                        icon: Icons.flag,
                      ),
                  ],
                ),
              ],

              SizedBox(height: spacing * 2),
            ],
          ),
        ),
        // bottomNavigationBar: _buildBottomActions(context, spacing),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      title: Text(
        'تفاصيل الموظف',
        style: AppStyles.getHeadingStyle(context).copyWith(
          color: AppColors.white,
          fontWeight: FontWeight.bold,
          fontFamily: 'Cairo',
        ),
      ),
      backgroundColor: AppColors.primary,
      foregroundColor: AppColors.white,
      elevation: 0,
      leading: IconButton(
        onPressed: () => Get.back(),
        icon: Icon(
          ResponsiveHelper.getTextDirection() == TextDirection.rtl
              ? Icons.arrow_forward
              : Icons.arrow_back,
        ),
      ),
      // actions: [
      //   IconButton(
      //     onPressed: () => _editEmployee(context),
      //     icon: const Icon(Icons.edit),
      //     tooltip: 'تعديل',
      //   ),
      // ],
    );
  }

  Widget _buildHeaderCard(BuildContext context, double spacing) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(spacing * 1.5),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: AppColors.primaryGradient,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadowColor.withOpacity(0.2),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        children: [
          // Avatar
         Container(
  decoration: BoxDecoration(
    shape: BoxShape.circle,
    gradient: LinearGradient(
      colors: [
        AppColors.white,
        AppColors.primaryButtonColor,
      ],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
    boxShadow: [
      BoxShadow(
        color: AppColors.primary.withOpacity(0.2),
        blurRadius: 15,
        offset: const Offset(0, 5),
        spreadRadius: 2,
      ),
      BoxShadow(
        color: AppColors.white.withOpacity(0.8),
        blurRadius: 10,
        offset: const Offset(-3, -3),
        spreadRadius: 1,
      ),
    ],
    border: Border.all(
      color: AppColors.white,
      width: 4,
    ),
  ),
  child: CircleAvatar(
    radius: 50,
    backgroundColor: Colors.transparent,
    child: Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          colors: [
            AppColors.primary.withOpacity(0.1),
            AppColors.secondary.withOpacity(0.05),
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Icon(
        Icons.person_outline,
        size: 45,
        color: AppColors.primary,
      ),
    ),
  ),
),

SizedBox(height: spacing),


          // Name
          Text(
            employee.fullName,
            style: AppStyles.getHeadingStyle(context).copyWith(
              color: AppColors.white,
              fontWeight: FontWeight.bold,
              fontFamily: 'Cairo',
            ),
            textAlign: TextAlign.center,
          ),

          SizedBox(height: spacing * 0.5),

          // Role
          Text(
            employee.roleName ?? 'لا يوجد وظيفة محددة',
            style: AppStyles.getSubheadingStyle(context).copyWith(
              color: AppColors.white.withOpacity(0.9),
              fontFamily: 'Cairo',
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildInfoCard({
    required BuildContext context,
    required double spacing,
    required String title,
    required List<Widget> children,
  }) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(spacing * 1.5),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.borderColor),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadowColor.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: AppStyles.getSubheadingStyle(context).copyWith(
              fontWeight: FontWeight.bold,
              color: AppColors.primary,
              fontFamily: 'Cairo',
            ),
          ),

          SizedBox(height: spacing),

          ...children,
        ],
      ),
    );
  }

  Widget _buildInfoRow({
    required BuildContext context,
    required String label,
    required String value,
    required IconData icon,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 24, color: AppColors.primary),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: AppStyles.getCaptionStyle(context).copyWith(
                    color: AppColors.secondaryText,
                    fontWeight: FontWeight.w500,
                    fontFamily: 'Cairo',
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  value,
                  style: AppStyles.getBodyStyle(context).copyWith(
                    color: AppColors.primaryText,
                    fontWeight: FontWeight.w600,
                    fontFamily: 'Cairo',
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDivider(double spacing) {
    return Divider(height: 20, thickness: 1, color: AppColors.borderColor);
  }

  // Widget _buildBottomActions(BuildContext context, double spacing) {
  //   return Container(
  //     padding: EdgeInsets.all(spacing),
  //     decoration: const BoxDecoration(
  //       color: AppColors.cardBackground,
  //       border: Border(top: BorderSide(color: AppColors.borderColor)),
  //     ),
  //     child: Row(
  //       children: [
  //         Expanded(
  //           child: OutlinedButton.icon(
  //             onPressed: () => Get.back(),
  //             icon: const Icon(Icons.arrow_back),
  //             label: Text('رجوع'),
  //             style: OutlinedButton.styleFrom(
  //               foregroundColor: AppColors.secondaryText,
  //               side: const BorderSide(color: AppColors.borderColor),
  //               padding: EdgeInsets.symmetric(vertical: spacing),
  //               shape: RoundedRectangleBorder(
  //                 borderRadius: BorderRadius.circular(12),
  //               ),
  //             ),
  //           ),
  //         ),

  //         SizedBox(width: spacing),

  //         // Expanded(
  //         //   flex: 2,
  //         //   child: ElevatedButton.icon(
  //         //     onPressed: () => _editEmployee(context),
  //         //     icon: const Icon(Icons.edit),
  //         //     label: Text('تعديل الموظف'),
  //         //     style: ElevatedButton.styleFrom(
  //         //       backgroundColor: AppColors.primary,
  //         //       foregroundColor: AppColors.white,
  //         //       padding: EdgeInsets.symmetric(vertical: spacing),
  //         //       shape: RoundedRectangleBorder(
  //         //         borderRadius: BorderRadius.circular(12),
  //         //       ),
  //         //     ),
  //         //   ),
  //         // ),
  //       ],
  //     ),
  //   );
  // }

 
}
