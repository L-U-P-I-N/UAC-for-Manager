import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:united_accredited_company_manager_app/core/theme/app_colors.dart';
import 'package:united_accredited_company_manager_app/features/task_management/data/location_supbase_model.dart';
import 'package:united_accredited_company_manager_app/features/task_management/data/supervioser.dart';
import 'package:united_accredited_company_manager_app/features/task_management/data/tasks_supabase_model.dart';
import 'package:united_accredited_company_manager_app/features/task_management/presentation/controllers/task_management_controller.dart';
import 'package:united_accredited_company_manager_app/features/task_management/presentation/pages/location_picker_page.dart';
import '../dialogs/show_success_task_updated.dart';

class EditTaskDialog extends StatefulWidget {
  const EditTaskDialog({Key? key, required this.task}) : super(key: key);
  final Task task;

  @override
  _EditTaskDialogState createState() => _EditTaskDialogState();
}

class _EditTaskDialogState extends State<EditTaskDialog> {
  final TaskManagementController controller = Get.find();
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titleController;
  late TextEditingController _descriptionController;
  late TextEditingController _dueDateController;

  final Set<String> _touchedFields = {};
  final Set<String> _activeFields = {};
  bool _isLoading = false;

  final FocusNode _titleFocus = FocusNode();
  final FocusNode _descriptionFocus = FocusNode();

  @override
  void initState() {
    super.initState();
    
    // Initialize controllers with task data
    _titleController = TextEditingController(text: widget.task.title);
    _descriptionController = TextEditingController(text: widget.task.description);
    _dueDateController = TextEditingController(
      text: widget.task.dueDate != null 
          ? "${widget.task.dueDate!.day}/${widget.task.dueDate!.month}/${widget.task.dueDate!.year}" 
          : ""
    );
    
    // Set initial values in controller
    controller.selectedDueDate = widget.task.dueDate;
    controller.selectedSupervisor = controller.supervisors.firstWhereOrNull(
      (s) => s.id == widget.task.supervisorId,
    );
    controller.selectedPickupLocation = widget.task.pickupLocation;
    controller.selectedDropoffLocation = widget.task.dropoffLocation;
    
    _initializeFocusManagement();
    controller.fetchSupervisors();
    controller.fetchLocations();
  }

  void _initializeFocusManagement() {
    _titleFocus.addListener(() => _handleFocusChange('title', _titleFocus));
    _descriptionFocus.addListener(() => _handleFocusChange('description', _descriptionFocus));
  }

  void _handleFocusChange(String fieldKey, FocusNode focusNode) {
    setState(() {
      if (focusNode.hasFocus) {
        _activeFields.add(fieldKey);
      } else {
        _touchedFields.add(fieldKey);
        _activeFields.remove(fieldKey);
      }
    });
  }

  Future<void> _selectDueDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: controller.selectedDueDate ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
    );
    
    if (picked != null) {
      setState(() {
        controller.selectedDueDate = picked;
        _dueDateController.text = "${picked.day}/${picked.month}/${picked.year}";
      });
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _dueDateController.dispose();
    _titleFocus.dispose();
    _descriptionFocus.dispose();
    super.dispose();
  }

  Widget _buildFieldLabel(String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w600,
          color: AppColors.primaryText,
          fontFamily: 'Cairo',
        ),
        textAlign: TextAlign.right,
      ),
    );
  }

  Widget _buildTextField({
    required String hint,
    required TextEditingController controller,
    int maxLines = 1,
    required String fieldKey,
    TextInputType? keyboardType,
    FocusNode? focusNode,
  }) {
    final bool isFieldTouched = _touchedFields.contains(fieldKey);
    final bool isFieldActive = _activeFields.contains(fieldKey);
    final bool hasError = controller.text.isEmpty;
    final bool shouldShowError = hasError && isFieldTouched && !isFieldActive;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: shouldShowError
                  ? AppColors.error
                  : isFieldActive
                      ? AppColors.primary
                      : AppColors.borderColor,
              width: isFieldActive ? 2.0 : 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.shadowColor,
                blurRadius: 3,
                offset: const Offset(0, 1),)
            ],
            color: AppColors.white,
          ),
          child: TextFormField(
            controller: controller,
            focusNode: focusNode,
            maxLines: maxLines,
            textAlign: TextAlign.right,
            textDirection: TextDirection.rtl,
            style: const TextStyle(
              fontSize: 16,
              fontFamily: 'Cairo',
              color: AppColors.primaryText,
            ),
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: const TextStyle(
                fontSize: 14,
                color: AppColors.hintText,
                fontFamily: 'Cairo',
              ),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 14,
              ),
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'هذا الحقل مطلوب';
              }
              return null;
            },
          ),
        ),
        if (shouldShowError)
          Container(
            margin: const EdgeInsets.only(top: 4),
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            child: Row(
              children: [
                Icon(Icons.warning_amber_rounded, size: 14, color: AppColors.error),
                const SizedBox(width: 6),
                const Text(
                  'هذا الحقل مطلوب',
                  style: TextStyle(
                    fontSize: 12,
                    color: AppColors.error,
                    fontFamily: 'Cairo',
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }

  Widget _buildDropdownField({
    required String label,
    required String fieldKey,
    required Widget child,
    bool hasError = false,
  }) {
    final bool isFieldTouched = _touchedFields.contains(fieldKey);
    final bool isFieldActive = _activeFields.contains(fieldKey);
    final bool shouldShowError = hasError && isFieldTouched && !isFieldActive;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _buildFieldLabel(label),
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: shouldShowError
                  ? AppColors.error
                  : isFieldActive
                      ? AppColors.primary
                      : AppColors.borderColor,
              width: isFieldActive ? 2.0 : 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.shadowColor,
                blurRadius: 3,
                offset: const Offset(0, 1),
            )],
            color: AppColors.white,
          ),
          child: child,
        ),
        if (shouldShowError)
          Container(
            margin: const EdgeInsets.only(top: 4),
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            child: Row(
              children: [
                Icon(Icons.warning_amber_rounded, size: 14, color: AppColors.error),
                const SizedBox(width: 6),
                const Text(
                  'هذا الحقل مطلوب',
                  style: TextStyle(
                    fontSize: 12,
                    color: AppColors.error,
                    fontFamily: 'Cairo',
                  ),
                ),
              ],
            ),
          ),
        const SizedBox(height: 8),
      ],
    );
  }

  Widget _buildDateField() {
    return GestureDetector(
      onTap: () => _selectDueDate(context),
      child: AbsorbPointer(
        child: _buildTextField(
          hint: 'اختر تاريخ الاستحقاق',
          controller: _dueDateController,
          fieldKey: 'dueDate',
          focusNode: FocusNode(),
        ),
      ),
    );
  }

  Widget _buildAnimatedSaveButton() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: AppColors.primaryGradient),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.25),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: ElevatedButton(
        onPressed: _isLoading ? null : _handleFormSubmission,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          foregroundColor: AppColors.white,
          padding: const EdgeInsets.symmetric(vertical: 12),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          elevation: 0,
        ),
        child: _isLoading
            ? const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: AppColors.white,
                ),
              )
            : const Text(
                'حفظ التعديلات',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  fontFamily: 'Cairo',
                ),
              ),
      ),
    );
  }

  Future<void> _handleFormSubmission() async {
    HapticFeedback.lightImpact();
    setState(() => _isLoading = true);

    if (_formKey.currentState!.validate()) {
      if (controller.selectedSupervisor == null) {
        Get.snackbar('خطأ', 'الرجاء اختيار مشرف');
        setState(() => _isLoading = false);
        return;
      }
      
      if (controller.selectedDueDate == null) {
        Get.snackbar('خطأ', 'الرجاء اختيار تاريخ الاستحقاق');
        setState(() => _isLoading = false);
        return;
      }

      controller.titleController.text = _titleController.text;
      controller.descriptionController.text = _descriptionController.text;

      try {
        final success = await controller.updateTask();
        if (success) {
          if (mounted) {
            Navigator.of(context).pop();
            showSuccessTaskUpdated(context);
          }
        }
      } catch (e) {
        Get.snackbar('خطأ', 'حدث خطأ أثناء تعديل المهمة');
      }
    }
    setState(() => _isLoading = false);
  }

  void _showLocationPicker(BuildContext context, {required bool isPickup}) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const LocationPickerPage()),
    );

    if (result != null) {
      final String name = result['name'];
      final LatLng position = result['position'];

      final newLoc = await controller.addNewLocation(name, position);

      if (newLoc != null) {
        setState(() {
          if (isPickup) {
            controller.selectedPickupLocation = newLoc;
          } else {
            controller.selectedDropoffLocation = newLoc;
          }
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.all(16),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: 500,
          maxHeight: MediaQuery.of(context).size.height * 0.9,
        ),
        child: Container(
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [AppColors.white, AppColors.scaffoldBackground],
            ),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.primary, width: 1.5),
            boxShadow: [
              BoxShadow(
                color: AppColors.shadowColor.withOpacity(0.25),
                blurRadius: 12,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Directionality(
            textDirection: TextDirection.rtl,
            child: Form(
              key: _formKey,
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(colors: AppColors.primaryGradient),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Text(
                        'تعديل المهمة',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: AppColors.white,
                          fontFamily: 'Cairo',
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(height: 16),

                    _buildFieldLabel('عنوان المهمة'),
                    _buildTextField(
                      hint: 'أدخل عنوان المهمة',
                      controller: _titleController,
                      fieldKey: 'title',
                      focusNode: _titleFocus,
                    ),
                    const SizedBox(height: 8),

                    _buildFieldLabel('وصف المهمة'),
                    _buildTextField(
                      hint: 'أدخل وصف المهمة',
                      controller: _descriptionController,
                      fieldKey: 'description',
                      maxLines: 3,
                      focusNode: _descriptionFocus,
                    ),
                    const SizedBox(height: 8),

                    _buildFieldLabel('تاريخ الاستحقاق'),
                    _buildDateField(),
                   
                    _buildDropdownField(
                      label: 'موقع الاستلام',
                      fieldKey: 'pickupLocation',
                      hasError: controller.selectedPickupLocation == null,
                      child: Column(
                        children: [
                          Obx(() {
                            if (controller.locations.isEmpty) {
                              return const Padding(
                                padding: EdgeInsets.symmetric(vertical: 16.0),
                                child: Center(child: Text('جاري تحميل قائمة المواقع...')),
                              );
                            }
                            return DropdownButton<Location>(
                              isExpanded: true,
                              value: controller.selectedPickupLocation,
                              items: controller.locations.map((Location location) {
                                return DropdownMenuItem<Location>(
                                  value: location,
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 16),
                                    child: Text(
                                      location.name,
                                      textAlign: TextAlign.right,
                                      style: const TextStyle(fontFamily: 'Cairo'),
                                    ),
                                  ),
                                );
                              }).toList(),
                              onChanged: (Location? newValue) {
                                setState(() => controller.selectedPickupLocation = newValue);
                              },
                              hint: const Padding(
                                padding: EdgeInsets.symmetric(horizontal: 16),
                                child: Text('اختر موقع الاستلام', style: TextStyle(fontFamily: 'Cairo')),
                              ),
                              underline: const SizedBox(),
                              padding: EdgeInsets.zero,
                            );
                          }),
                          TextButton(
                            onPressed: () => _showLocationPicker(context, isPickup: true),
                            child: const Text(
                              'تحديد موقع جديد على الخريطة',
                              style: TextStyle(
                                color: AppColors.primary,
                                fontFamily: 'Cairo',
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    _buildDropdownField(
                      label: 'موقع التسليم',
                      fieldKey: 'dropoffLocation',
                      hasError: controller.selectedDropoffLocation == null,
                      child: Column(
                        children: [
                          Obx(() {
                            if (controller.locations.isEmpty) {
                              return const Padding(
                                padding: EdgeInsets.symmetric(vertical: 16.0),
                                child: Center(child: Text('جاري تحميل قائمة المواقع...')),
                              );
                            }
                            return DropdownButton<Location>(
                              isExpanded: true,
                              value: controller.selectedDropoffLocation,
                              items: controller.locations.map((Location location) {
                                return DropdownMenuItem<Location>(
                                  value: location,
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 16),
                                    child: Text(
                                      location.name,
                                      textAlign: TextAlign.right,
                                      style: const TextStyle(fontFamily: 'Cairo'),
                                    ),
                                  ),
                                );
                              }).toList(),
                              onChanged: (Location? newValue) {
                                setState(() => controller.selectedDropoffLocation = newValue);
                              },
                              hint: const Padding(
                                padding: EdgeInsets.symmetric(horizontal: 16),
                                child: Text('اختر موقع التسليم', style: TextStyle(fontFamily: 'Cairo')),
                              ),
                              underline: const SizedBox(),
                              padding: EdgeInsets.zero,
                            );
                          }),
                          TextButton(
                            onPressed: () => _showLocationPicker(context, isPickup: false),
                            child: const Text(
                              'تحديد موقع جديد على الخريطة',
                              style: TextStyle(
                                color: AppColors.primary,
                                fontFamily: 'Cairo',
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 16),

                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton(
                            onPressed: _isLoading ? null : () {
                              controller.clearEditingState();
                             Navigator.of(context).pop();
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.cancelButtonColor,
                              foregroundColor: AppColors.white,
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20)),
                            ),
                            child: const Text(
                              'إلغاء',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                fontFamily: 'Cairo'),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _buildAnimatedSaveButton(),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}