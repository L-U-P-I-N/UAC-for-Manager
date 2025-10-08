// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:get/get.dart';
// import 'package:united_accredited_company_manager_app/core/theme/app_colors.dart';
// import 'package:united_accredited_company_manager_app/features/task_management/presentation/controllers/task_management_controller.dart';
// // import 'package:united_accredited_company_manager_app/features/task_management/presentation/model/task_sup.dart';

// class EditTaskFormDialog extends StatefulWidget {
//   final Task task;

//   const EditTaskFormDialog({
//     super.key,
//     required this.task,
//   });

//   @override
//   State<EditTaskFormDialog> createState() => _EditTaskFormDialogState();
// }

// class _EditTaskFormDialogState extends State<EditTaskFormDialog> {
//   final _formKey = GlobalKey<FormState>();
//   final TextEditingController _taskNameController = TextEditingController();
//   final TextEditingController _locationController = TextEditingController();
//   final TextEditingController _taskDescriptionController = TextEditingController();
//   final TextEditingController _deliveryDateController = TextEditingController();

//   bool _showValidationErrors = false;
//   final Set<String> _touchedFields = {};
//   final Set<String> _activeFields = {};
//   bool _isLoading = false;
//   final bool _showSuccess = false;

//   final FocusNode _taskNameFocus = FocusNode();
//   final FocusNode _locationFocus = FocusNode();
//   final FocusNode _descriptionFocus = FocusNode();

//   late final Map<String, FocusNode> _focusNodes;

//   @override
//   void initState() {
//     super.initState();
//     _initializeFocusManagement();
//     _populateInitialData();
//   }

//   void _initializeFocusManagement() {
//     _focusNodes = {
//       'اسم المهمة': _taskNameFocus,
//       'الموقع': _locationFocus,
//       'وصف المهمة': _descriptionFocus,
//     };

//     _focusNodes.forEach((fieldKey, focusNode) {
//       focusNode.addListener(() {
//         _handleFocusChange(fieldKey, focusNode);
//       });
//     });
//   }

//   void _populateInitialData() {
//     _taskNameController.text = widget.task.title;
//     _taskDescriptionController.text = widget.task.description;
//     _deliveryDateController.text = _formatDate(widget.task.dueDate);
    
//     // Set location text based on pickup and dropoff locations
//     if (widget.task.pickupLocation != null && widget.task.dropoffLocation != null) {
//       _locationController.text = 
//           '${widget.task.pickupLocation!.name} إلى ${widget.task.dropoffLocation!.name}';
//     } else if (widget.task.pickupLocation != null) {
//       _locationController.text = widget.task.pickupLocation!.name;
//     } else if (widget.task.dropoffLocation != null) {
//       _locationController.text = widget.task.dropoffLocation!.name;
//     }
//   }

//   String _formatDate(DateTime date) {
//     return '${date.day}/${date.month}/${date.year}';
//   }

//   void _handleFocusChange(String fieldKey, FocusNode focusNode) {
//     if (focusNode.hasFocus) {
//       setState(() => _activeFields.add(fieldKey));
//     } else {
//       setState(() {
//         _touchedFields.add(fieldKey);
//         _activeFields.remove(fieldKey);
//       });
//       _validateFieldOnBlur(fieldKey);
//     }
//   }

//   void _validateFieldOnBlur(String fieldKey) {
//     final controller = _getControllerForField(fieldKey);
//     if (controller != null && controller.text.isEmpty) {}
//   }

//   TextEditingController? _getControllerForField(String fieldKey) {
//     switch (fieldKey) {
//       case 'اسم المهمة': return _taskNameController;
//       case 'الموقع': return _locationController;
//       case 'وصف المهمة': return _taskDescriptionController;
//       default: return null;
//     }
//   }

//   @override
//   void dispose() {
//     _taskNameController.dispose();
//     _locationController.dispose();
//     _taskDescriptionController.dispose();
//     _deliveryDateController.dispose();
//     _taskNameFocus.dispose();
//     _locationFocus.dispose();
//     _descriptionFocus.dispose();
//     super.dispose();
//   }

//   Future<void> _selectDate(BuildContext context, TextEditingController controller) async {
//     final DateTime? picked = await showDatePicker(
//       context: context,
//       initialDate: widget.task.dueDate,
//       firstDate: DateTime(2000),
//       lastDate: DateTime(2100),
//     );
//     if (picked != null) {
//       controller.text = "${picked.day}/${picked.month}/${picked.year}";
//     }
//   }

//   Widget _buildFieldLabel(String label) {
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 4),
//       child: Text(
//         label,
//         style: const TextStyle(
//           fontSize: 15,
//           fontWeight: FontWeight.w600,
//           color: AppColors.primaryText,
//           fontFamily: 'Cairo',
//         ),
//         textAlign: TextAlign.right,
//       ),
//     );
//   }

//   Widget _buildTextField({
//     required String hint,
//     required TextEditingController controller,
//     int maxLines = 1,
//     String? fieldName,
//     TextInputType? keyboardType,
//     TextCapitalization textCapitalization = TextCapitalization.sentences,
//     TextInputAction? textInputAction,
//     FocusNode? focusNode,
//     bool readOnly = false,
//   }) {
//     final fieldKey = fieldName ?? hint;
//     final isFieldTouched = _touchedFields.contains(fieldKey);
//     final isFieldActive = _activeFields.contains(fieldKey);
//     final hasError = controller.text.isEmpty;
//     final shouldShowError = (_showValidationErrors || isFieldTouched) && hasError && !isFieldActive;

//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.stretch,
//       children: [
//         Container(
//           decoration: BoxDecoration(
//             borderRadius: BorderRadius.circular(10),
//             border: Border.all(
//               color: shouldShowError
//                   ? AppColors.error
//                   : isFieldActive
//                       ? AppColors.primary
//                       : AppColors.borderColor,
//               width: isFieldActive ? 2.0 : 1.5,
//             ),
//             boxShadow: [
//               BoxShadow(
//                 color: AppColors.shadowColor,
//                 blurRadius: 3,
//                 offset: const Offset(0, 1),
//               ),
//             ],
//             color: AppColors.white,
//           ),
//           child: TextFormField(
//             controller: controller,
//             focusNode: focusNode,
//             maxLines: maxLines,
//             readOnly: readOnly,
//             textAlign: TextAlign.right,
//             textDirection: TextDirection.rtl,
//             keyboardType: keyboardType,
//             textCapitalization: textCapitalization,
//             textInputAction: textInputAction ?? TextInputAction.next,
//             style: const TextStyle(
//               fontSize: 16,
//               fontFamily: 'Cairo',
//               color: AppColors.primaryText,
//             ),
//             decoration: InputDecoration(
//               hintText: hint,
//               hintStyle: const TextStyle(
//                 fontSize: 14,
//                 color: AppColors.hintText,
//                 fontFamily: 'Cairo',
//               ),
//               border: InputBorder.none,
//               focusedBorder: InputBorder.none,
//               enabledBorder: InputBorder.none,
//               errorBorder: InputBorder.none,
//               focusedErrorBorder: InputBorder.none,
//               contentPadding: const EdgeInsets.symmetric(
//                 horizontal: 16,
//                 vertical: 14,
//               ),
//               errorStyle: const TextStyle(height: 0, fontSize: 0),
//             ),
//             onChanged: (value) => setState(() {
//               if (_touchedFields.contains(fieldKey)) _activeFields.add(fieldKey);
//             }),
//             validator: (value) => (value == null || value.isEmpty) 
//                 ? _getValidationMessage(fieldName ?? hint) 
//                 : null,
//             autovalidateMode: AutovalidateMode.disabled,
//           ),
//         ),
//         if (shouldShowError && _getFieldError(controller, fieldName ?? hint) != null)
//           Container(
//             margin: const EdgeInsets.only(top: 4),
//             padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//             child: Row(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 Icon(Icons.warning_amber_rounded, size: 14, color: AppColors.error),
//                 const SizedBox(width: 6),
//                 Expanded(
//                   child: Text(
//                     _getFieldError(controller, fieldName ?? hint)!,
//                     style: const TextStyle(
//                       fontSize: 12,
//                       fontFamily: 'Cairo',
//                       color: AppColors.error,
//                       fontWeight: FontWeight.w500,
//                     ),
//                     textAlign: TextAlign.right,
//                     textDirection: TextDirection.rtl,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//       ],
//     );
//   }

//   String? _getFieldError(TextEditingController controller, String fieldName) {
//     return (controller.text.isEmpty) ? _getValidationMessage(fieldName) : null;
//   }

//   String? _getDateFieldError() {
//     if (_deliveryDateController.text.isEmpty) return 'يرجى تحديد آخر موعد لتسليم المهمة';
    
//     try {
//       final parts = _deliveryDateController.text.split('/');
//       if (parts.length == 3) {
//         final selectedDate = DateTime(
//           int.parse(parts[2]),
//           int.parse(parts[1]),
//           int.parse(parts[0]),
//         );
//         final today = DateTime.now();
//         final todayOnly = DateTime(today.year, today.month, today.day);
//         if (selectedDate.isBefore(todayOnly)) return 'لا يمكن اختيار تاريخ في الماضي';
//       }
//     } catch (e) {
//       return 'تنسيق التاريخ غير صحيح';
//     }
//     return null;
//   }

//   Future<void> _handleFormSubmission() async {
//     HapticFeedback.lightImpact();
//     setState(() {
//       _showValidationErrors = true;
//       _isLoading = true;
//     });

//     if (_formKey.currentState!.validate()) {
//       try {
//         final controller = Get.find<TaskManagementController>();
        
//         DateTime dueDate;
//         final parts = _deliveryDateController.text.split('/');
//         dueDate = DateTime(
//           int.parse(parts[2]),
//           int.parse(parts[1]),
//           int.parse(parts[0]),
//         );

//         final updatedTask = Task(
//           id: widget.task.id,
//           title: _taskNameController.text.trim(),
//           description: _taskDescriptionController.text.trim(),
//           status: widget.task.status,
//           assignedBy: widget.task.assignedBy,
//           dueDate: dueDate,
//           createdAt: widget.task.createdAt,
//           createdByManagerId: widget.task.createdByManagerId,
//           pickupLocationId: widget.task.pickupLocationId,
//           dropoffLocationId: widget.task.dropoffLocationId,
//           assignedTo: widget.task.assignedTo,
//           canceledDate: widget.task.canceledDate,
//           pickupLocation: widget.task.pickupLocation,
//           dropoffLocation: widget.task.dropoffLocation,
//           assignedToName: widget.task.assignedToName,
//           assignedByName: widget.task.assignedByName,
//           createdByManagerName: widget.task.createdByManagerName,
//         );

//         if (mounted) Navigator.pop(context);
//         await controller.updateTask(updatedTask);
//         await Future.delayed(const Duration(milliseconds: 500));
//       } catch (e) {
//         Get.snackbar('خطأ', 'حدث خطأ أثناء التحديث: ${e.toString()}');
//       }
//     } else {
//       setState(() => _isLoading = false);
//     }
//   }

//   Widget _buildAnimatedSaveButton() {
//     return Container(
//       decoration: BoxDecoration(
//         gradient: LinearGradient(colors: AppColors.primaryGradient),
//         borderRadius: BorderRadius.circular(20),
//         boxShadow: [
//           BoxShadow(
//             color: AppColors.primary.withValues(alpha: 0.25),
//             blurRadius: 6,
//             offset: const Offset(0, 3),
//           ),
//         ],
//       ),
//       child: ElevatedButton(
//         onPressed: _isLoading ? null : _handleFormSubmission,
//         style: ElevatedButton.styleFrom(
//           backgroundColor: Colors.transparent,
//           foregroundColor: AppColors.white,
//           padding: const EdgeInsets.symmetric(vertical: 12),
//           shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
//           elevation: 0,
//           shadowColor: Colors.transparent,
//           disabledBackgroundColor: Colors.transparent,
//           disabledForegroundColor: AppColors.white.withValues(alpha: 0.7),
//         ),
//         child: AnimatedSwitcher(
//           duration: const Duration(milliseconds: 300),
//           child: _buildButtonContent(),
//         ),
//       ),
//     );
//   }

//   Widget _buildButtonContent() {
//     if (_showSuccess) {
//       return const Row(
//         key: ValueKey('success'),
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Icon(Icons.check_circle, size: 18, color: AppColors.white),
//           SizedBox(width: 6),
//           Text(
//             'تم التحديث',
//             style: TextStyle(
//               fontSize: 16,
//               fontWeight: FontWeight.w600,
//               fontFamily: 'Cairo',
//             ),
//           ),
//         ],
//       );
//     } else if (_isLoading) {
//       return Row(
//         key: const ValueKey('loading'),
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           SizedBox(
//             width: 18,
//             height: 18,
//             child: CircularProgressIndicator(
//               strokeWidth: 2,
//               valueColor: AlwaysStoppedAnimation<Color>(
//                 AppColors.white.withValues(alpha: 0.9),
//               ),
//             ),
//           ),
//           const SizedBox(width: 8),
//           const Text(
//             'جاري التحديث...',
//             style: TextStyle(
//               fontSize: 16,
//               fontWeight: FontWeight.w600,
//               fontFamily: 'Cairo',
//             ),
//           ),
//         ],
//       );
//     } else {
//       return const Row(
//         key: ValueKey('default'),
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Icon(Icons.edit, size: 18, color: AppColors.white),
//           SizedBox(width: 6),
//           Text(
//             'تحديث',
//             style: TextStyle(
//               fontSize: 16,
//               fontWeight: FontWeight.w600,
//               fontFamily: 'Cairo',
//             ),
//           ),
//         ],
//       );
//     }
//   }

//   Widget _buildDateField() {
//     const fieldKey = 'delivery_date';
//     final isFieldTouched = _touchedFields.contains(fieldKey);
//     final isFieldActive = _activeFields.contains(fieldKey);
//     final hasError = _deliveryDateController.text.isEmpty;
//     final shouldShowError = (_showValidationErrors || isFieldTouched) && hasError && !isFieldActive;

//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.stretch,
//       children: [
//         Container(
//           decoration: BoxDecoration(
//             borderRadius: BorderRadius.circular(10),
//             border: Border.all(
//               color: shouldShowError
//                   ? AppColors.error
//                   : isFieldActive
//                       ? AppColors.primary
//                       : AppColors.borderColor,
//               width: isFieldActive ? 2.0 : 1.5,
//             ),
//             boxShadow: [
//               BoxShadow(
//                 color: AppColors.shadowColor,
//                 blurRadius: 3,
//                 offset: const Offset(0, 1),
//               ),
//             ],
//             color: AppColors.white,
//           ),
//           child: TextFormField(
//             controller: _deliveryDateController,
//             readOnly: true,
//             textAlign: TextAlign.right,
//             textDirection: TextDirection.rtl,
//             style: const TextStyle(
//               fontSize: 14,
//               fontFamily: 'Cairo',
//               color: AppColors.primaryText,
//             ),
//             decoration: const InputDecoration(
//               hintText: 'dd/mm/yyyy',
//               hintStyle: TextStyle(
//                 fontSize: 14,
//                 color: AppColors.hintText,
//                 fontFamily: 'Cairo',
//               ),
//               border: InputBorder.none,
//               focusedBorder: InputBorder.none,
//               enabledBorder: InputBorder.none,
//               errorBorder: InputBorder.none,
//               focusedErrorBorder: InputBorder.none,
//               contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
//               suffixIcon: Icon(Icons.calendar_today, color: AppColors.primary, size: 20),
//               errorStyle: TextStyle(height: 0, fontSize: 0),
//             ),
//             onTap: () {
//               setState(() => _activeFields.add(fieldKey));
//               _selectDate(context, _deliveryDateController).then((_) {
//                 setState(() {
//                   _touchedFields.add(fieldKey);
//                   _activeFields.remove(fieldKey);
//                 });
//               });
//             },
//             validator: (value) => _getDateFieldError(),
//             autovalidateMode: AutovalidateMode.onUserInteraction,
//           ),
//         ),
//         if (shouldShowError && _getDateFieldError() != null)
//           Container(
//             margin: const EdgeInsets.only(top: 4),
//             padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//             child: Row(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 Icon(Icons.warning_amber_rounded, size: 14, color: AppColors.error),
//                 const SizedBox(width: 6),
//                 Expanded(
//                   child: Text(
//                     _getDateFieldError()!,
//                     style: const TextStyle(
//                       fontSize: 12,
//                       fontFamily: 'Cairo',
//                       color: AppColors.error,
//                       fontWeight: FontWeight.w500,
//                     ),
//                     textAlign: TextAlign.right,
//                     textDirection: TextDirection.rtl,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//       ],
//     );
//   }

//   String _getValidationMessage(String fieldName) {
//     switch (fieldName) {
//       case 'اسم المهمة':
//       case 'اضف اسم المهمة':
//         return 'يرجى إدخال اسم المهمة';
//       case 'الموقع':
//       case 'اختر الموقع':
//         return 'يرجى إدخال موقع المهمة';
//       case 'وصف المهمة':
//         return 'يرجى إدخال وصف تفصيلي للمهمة';
//       default:
//         return 'هذا الحقل مطلوب';
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Dialog(
//       backgroundColor: Colors.transparent,
//       child: Container(
//         width: MediaQuery.of(context).size.width * 0.9,
//         constraints: const BoxConstraints(maxWidth: 400),
//         decoration: BoxDecoration(
//           gradient: LinearGradient(
//             begin: Alignment.topCenter,
//             end: Alignment.bottomCenter,
//             colors: [AppColors.white, AppColors.scaffoldBackground],
//           ),
//           borderRadius: BorderRadius.circular(16),
//           border: Border.all(color: AppColors.primary, width: 1.5),
//           boxShadow: [
//             BoxShadow(
//               color: AppColors.shadowColor.withValues(alpha: 0.25),
//               blurRadius: 12,
//               offset: const Offset(0, 6),
//             ),
//           ],
//         ),
//         child: Directionality(
//           textDirection: TextDirection.rtl,
//           child: Stack(
//             children: [
//               Padding(
//                 padding: const EdgeInsets.all(16),
//                 child: GestureDetector(
//                   onTap: () => FocusScope.of(context).unfocus(),
//                   child: Form(
//                     key: _formKey,
//                     child: SingleChildScrollView(
//                       child: Column(
//                         mainAxisSize: MainAxisSize.min,
//                         crossAxisAlignment: CrossAxisAlignment.stretch,
//                         children: [
//                           Container(
//                             padding: const EdgeInsets.symmetric(vertical: 6),
//                             decoration: BoxDecoration(
//                               gradient: LinearGradient(colors: AppColors.primaryGradient),
//                               borderRadius: BorderRadius.circular(10),
//                             ),
//                             child: const Text(
//                               'تعديل المهمة',
//                               style: TextStyle(
//                                 fontSize: 20,
//                                 fontWeight: FontWeight.bold,
//                                 color: AppColors.white,
//                                 fontFamily: 'Cairo',
//                               ),
//                               textAlign: TextAlign.center,
//                             ),
//                           ),
//                           const SizedBox(height: 16),
//                           _buildFieldLabel('اسم المهمة'),
//                           _buildTextField(
//                             hint: 'اضف اسم المهمة',
//                             controller: _taskNameController,
//                             fieldName: 'اسم المهمة',
//                             keyboardType: TextInputType.text,
//                             textCapitalization: TextCapitalization.words,
//                             textInputAction: TextInputAction.next,
//                             focusNode: _focusNodes['اسم المهمة'],
//                           ),
//                           const SizedBox(height: 8),
//                           _buildFieldLabel('الموقع'),
//                           _buildTextField(
//                             hint: 'اختر الموقع',
//                             controller: _locationController,
//                             fieldName: 'الموقع',
//                             keyboardType: TextInputType.streetAddress,
//                             textCapitalization: TextCapitalization.words,
//                             textInputAction: TextInputAction.next,
//                             focusNode: _focusNodes['الموقع'],
//                             readOnly: true,
//                           ),
//                           const SizedBox(height: 8),
//                           _buildFieldLabel('وصف المهمة'),
//                           _buildTextField(
//                             hint: 'وصف المهمة',
//                             controller: _taskDescriptionController,
//                             maxLines: 3,
//                             fieldName: 'وصف المهمة',
//                             keyboardType: TextInputType.multiline,
//                             textCapitalization: TextCapitalization.sentences,
//                             textInputAction: TextInputAction.newline,
//                             focusNode: _focusNodes['وصف المهمة'],
//                           ),
//                           const SizedBox(height: 8),
//                           _buildFieldLabel('آخر موعد للتسليم'),
//                           _buildDateField(),
//                           const SizedBox(height: 16),
//                           Row(
//                             children: [
//                               Expanded(
//                                 child: ElevatedButton(
//                                   onPressed: _isLoading ? null : () => Navigator.pop(context),
//                                   style: ElevatedButton.styleFrom(
//                                     backgroundColor: AppColors.cancelButtonColor,
//                                     foregroundColor: AppColors.white,
//                                     padding: const EdgeInsets.symmetric(vertical: 12),
//                                     shape: RoundedRectangleBorder(
//                                       borderRadius: BorderRadius.circular(20)),
//                                     elevation: 2,
//                                     shadowColor: AppColors.shadowColor,
//                                     disabledBackgroundColor: AppColors.cancelButtonColor.withValues(alpha: 0.5),
//                                     disabledForegroundColor: AppColors.white.withValues(alpha: 0.5),
//                                   ),
//                                   child: Row(
//                                     mainAxisAlignment: MainAxisAlignment.center,
//                                     mainAxisSize: MainAxisSize.min,
//                                     children: [
//                                       Icon(
//                                         Icons.close,
//                                         size: 18,
//                                         color: _isLoading
//                                             ? AppColors.white.withValues(alpha: 0.5)
//                                             : AppColors.white,
//                                       ),
//                                       const SizedBox(width: 6),
//                                       Text(
//                                         'الغاء',
//                                         style: TextStyle(
//                                           fontSize: 16,
//                                           fontWeight: FontWeight.w600,
//                                           fontFamily: 'Cairo',
//                                           color: _isLoading
//                                               ? AppColors.white.withValues(alpha: 0.5)
//                                               : AppColors.white,
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                               ),
//                               const SizedBox(width: 12),
//                               Expanded(
//                                 child: _buildAnimatedSaveButton(),
//                               ),
//                             ],
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }