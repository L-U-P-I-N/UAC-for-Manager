// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:get/get.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';
// import 'package:supabase_flutter/supabase_flutter.dart';
// import 'package:united_accredited_company_manager_app/core/theme/app_colors.dart';
// import '../controllers/task_management_controller.dart';

// class TaskFormDialog extends StatefulWidget {
//   const TaskFormDialog({super.key});

//   @override
//   State<TaskFormDialog> createState() => _TaskFormDialogState();
// }

// class _TaskFormDialogState extends State<TaskFormDialog> {
//   final _formKey = GlobalKey<FormState>();
//   final TextEditingController _taskNameController = TextEditingController();
//   final TextEditingController _taskDescriptionController = TextEditingController();
//   final TextEditingController _deliveryDateController = TextEditingController();
//   final TextEditingController _pickupLocationController = TextEditingController();
//   final TextEditingController _dropoffLocationController = TextEditingController();

//   int? _selectedSupervisorId;
//   bool _showValidationErrors = false;
//   bool _isLoading = false;

//   // Location variables
//   LatLng? _pickupLocation;
//   LatLng? _dropoffLocation;
//   String? _pickupLocationName;
//   String? _dropoffLocationName;

//   // Lists
//   List<Map<String, dynamic>> _supervisors = [];
//   bool _loadingSupervisors = true;

//   @override
//   void initState() {
//     super.initState();
//     _fetchSupervisors();
//   }

//   Future<void> _fetchSupervisors() async {
//     try {
//       setState(() => _loadingSupervisors = true);
      
//       final supabase = Supabase.instance.client;
//       final response = await supabase
//           .from('supervisors')
//           .select('id, user:user_id (full_name)')
//           .eq('status', 'active');

//       if (response != null && response.isNotEmpty) {
//         setState(() {
//           _supervisors = List<Map<String, dynamic>>.from(response);
//           if (_supervisors.isNotEmpty) {
//             _selectedSupervisorId = _supervisors.first['id'];
//           }
//         });
//       }
//     } catch (e) {
//       Get.snackbar('خطأ', 'فشل تحميل المشرفين: ${e.toString()}');
//     } finally {
//       setState(() => _loadingSupervisors = false);
//     }
//   }

//   Future<void> _selectLocation(BuildContext context, bool isPickup) async {
//     final result = await Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (context) => LocationPickerScreen(
//           initialLocation: const LatLng(24.7136, 46.6753), // الرياض
//           isPickup: isPickup,
//         ),
//       ),
//     );

//     if (result != null && result is Map<String, dynamic>) {
//       final location = result['location'] as LatLng;
//       final locationName = result['name'] as String? ?? 'موقع غير معروف';

//       setState(() {
//         if (isPickup) {
//           _pickupLocation = location;
//           _pickupLocationName = locationName;
//           _pickupLocationController.text = locationName;
//         } else {
//           _dropoffLocation = location;
//           _dropoffLocationName = locationName;
//           _dropoffLocationController.text = locationName;
//         }
//       });
//     }
//   }

//   @override
//   void dispose() {
//     _taskNameController.dispose();
//     _taskDescriptionController.dispose();
//     _deliveryDateController.dispose();
//     _pickupLocationController.dispose();
//     _dropoffLocationController.dispose();
//     super.dispose();
//   }

//   Future<void> _selectDate(BuildContext context) async {
//     final DateTime? picked = await showDatePicker(
//       context: context,
//       initialDate: DateTime.now(),
//       firstDate: DateTime.now(),
//       lastDate: DateTime.now().add(const Duration(days: 365)),
//     );
//     if (picked != null) {
//       final formattedDate = "${picked.day}/${picked.month}/${picked.year}";
//       _deliveryDateController.text = formattedDate;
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

//   Widget _buildLocationField({
//     required String label,
//     required TextEditingController controller,
//     required VoidCallback onPressed,
//     bool showError = false,
//   }) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.stretch,
//       children: [
//         _buildFieldLabel(label),
//         Container(
//           decoration: BoxDecoration(
//             borderRadius: BorderRadius.circular(10),
//             border: Border.all(
//               color: showError ? AppColors.error : AppColors.borderColor,
//               width: 1.5,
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
//             readOnly: true,
//             textAlign: TextAlign.right,
//             textDirection: TextDirection.rtl,
//             style: const TextStyle(
//               fontSize: 14,
//               fontFamily: 'Cairo',
//               color: AppColors.primaryText,
//             ),
//             decoration: InputDecoration(
//               hintText: 'انقر لتحديد الموقع',
//               hintStyle: const TextStyle(
//                 fontSize: 14,
//                 color: AppColors.hintText,
//                 fontFamily: 'Cairo',
//               ),
//               border: InputBorder.none,
//               contentPadding: const EdgeInsets.symmetric(
//                 horizontal: 16,
//                 vertical: 14,
//               ),
//               suffixIcon: IconButton(
//                 icon: const Icon(
//                   Icons.map,
//                   color: AppColors.primary,
//                 ),
//                 onPressed: onPressed,
//               ),
//             ),
//             onTap: onPressed,
//           ),
//         ),
//         if (showError)
//           Container(
//             margin: const EdgeInsets.only(top: 4),
//             padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//             child: Row(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 const Icon(
//                   Icons.warning_amber_rounded,
//                   size: 14,
//                   color: AppColors.error,
//                 ),
//                 const SizedBox(width: 6),
//                 const Expanded(
//                   child: Text(
//                     'يرجى تحديد الموقع',
//                     style: TextStyle(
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

//   Widget _buildSupervisorDropdown() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.stretch,
//       children: [
//         _buildFieldLabel('اختر المشرف'),
//         Container(
//           decoration: BoxDecoration(
//             borderRadius: BorderRadius.circular(10),
//             border: Border.all(
//               color: _showValidationErrors && _selectedSupervisorId == null 
//                   ? AppColors.error 
//                   : AppColors.borderColor,
//               width: 1.5,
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
//           child: _loadingSupervisors
//               ? const Padding(
//                   padding: EdgeInsets.symmetric(vertical: 16),
//                   child: Center(
//                     child: CircularProgressIndicator(),
//                   ),
//                 )
//               : DropdownButtonFormField<int>(
//                   value: _selectedSupervisorId,
//                   decoration: const InputDecoration(
//                     border: InputBorder.none,
//                     contentPadding: EdgeInsets.symmetric(
//                       horizontal: 16,
//                       vertical: 14,
//                     ),
//                   ),
//                   style: const TextStyle(
//                     fontSize: 14,
//                     fontFamily: 'Cairo',
//                     color: AppColors.primaryText,
//                   ),
//                   icon: const Icon(
//                     Icons.keyboard_arrow_down,
//                     color: AppColors.secondaryText,
//                   ),
//                   items: _supervisors.map((supervisor) {
//                     final userName = supervisor['user']?['full_name'] ?? 'مشرف غير معروف';
//                     return DropdownMenuItem<int>(
//                       value: supervisor['id'],
//                       child: Text(
//                         userName,
//                         textAlign: TextAlign.right,
//                         style: const TextStyle(
//                           fontSize: 14,
//                           fontFamily: 'Cairo',
//                         ),
//                       ),
//                     );
//                   }).toList(),
//                   onChanged: (int? newValue) {
//                     setState(() {
//                       _selectedSupervisorId = newValue;
//                     });
//                   },
//                   validator: (value) {
//                     if (_showValidationErrors && value == null) {
//                       return 'يجب اختيار مشرف';
//                     }
//                     return null;
//                   },
//                 ),
//         ),
//         if (_showValidationErrors && _selectedSupervisorId == null)
//           Container(
//             margin: const EdgeInsets.only(top: 4),
//             padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//             child: Row(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 const Icon(
//                   Icons.warning_amber_rounded,
//                   size: 14,
//                   color: AppColors.error,
//                 ),
//                 const SizedBox(width: 6),
//                 const Expanded(
//                   child: Text(
//                     'يرجى اختيار مشرف',
//                     style: TextStyle(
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

//   Future<void> _handleFormSubmission() async {
//     HapticFeedback.lightImpact();

//     setState(() {
//       _showValidationErrors = true;
//       _isLoading = true;
//     });

//     // Validate required fields
//     bool isValid = true;
//     if (_taskNameController.text.isEmpty) {
//       isValid = false;
//     }
//     if (_pickupLocation == null) {
//       isValid = false;
//     }
//     if (_dropoffLocation == null) {
//       isValid = false;
//     }
//     if (_selectedSupervisorId == null) {
//       isValid = false;
//     }
//     if (_deliveryDateController.text.isEmpty) {
//       isValid = false;
//     }

//     if (isValid) {
//       try {
//         final controller = Get.find<TaskManagementController>();

//         // Parse the delivery date
//         DateTime? dueDate;
//         if (_deliveryDateController.text.isNotEmpty) {
//           final parts = _deliveryDateController.text.split('/');
//           if (parts.length == 3) {
//             dueDate = DateTime(
//               int.parse(parts[2]),
//               int.parse(parts[1]),
//               int.parse(parts[0]),
//             );
//           }
//         }

//         // Get manager ID from auth
//         final currentUser = Supabase.instance.client.auth.currentUser;
//         final managerId = currentUser?.id;

//         // Create task object
//         final newTask = Task(
//           title: _taskNameController.text.trim(),
//           description: _taskDescriptionController.text.trim(),
//           status: 'pending',
//           assignedBy: _selectedSupervisorId,
//           dueDate: dueDate!,
//           createdAt: DateTime.now(),
//           createdByManagerId: managerId != null ? int.parse(managerId) : 0,
//           pickupLocation: LocationModel(
//             id: 0, // Temporary, will be updated after saving
//             name: _pickupLocationName ?? 'موقع الاستلام',
//             latitude: _pickupLocation!.latitude,
//             longitude: _pickupLocation!.longitude,
//           ),
//           dropoffLocation: LocationModel(
//             id: 0, // Temporary, will be updated after saving
//             name: _dropoffLocationName ?? 'موقع التسليم',
//             latitude: _dropoffLocation!.latitude,
//             longitude: _dropoffLocation!.longitude,
//           ),
//           assignedTo: null, // To be assigned later
//         );

//         // Close form
//         if (mounted) Navigator.of(context).pop();

//         // Save task to database
//         await controller.addTask(newTask);

//       } catch (error) {
//         if (mounted) {
//           ScaffoldMessenger.of(context).showSnackBar(
//             SnackBar(
//               content: Text('حدث خطأ أثناء حفظ المهمة: $error'),
//               backgroundColor: AppColors.error,
//             ),
//           );
//         }
//       } finally {
//         setState(() => _isLoading = false);
//       }
//     } else {
//       setState(() => _isLoading = false);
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
//             colors: [
//               AppColors.white,
//               AppColors.scaffoldBackground,
//             ],
//           ),
//           borderRadius: BorderRadius.circular(16),
//           border: Border.all(
//             color: AppColors.primary,
//             width: 1.5,
//           ),
//           boxShadow: [
//             BoxShadow(
//               color: AppColors.shadowColor.withOpacity(0.25),
//               blurRadius: 12,
//               offset: const Offset(0, 6),
//             ),
//           ],
//         ),
//         child: Directionality(
//           textDirection: TextDirection.rtl,
//           child: Padding(
//             padding: const EdgeInsets.all(16),
//             child: Form(
//               key: _formKey,
//               child: SingleChildScrollView(
//                 child: Column(
//                   mainAxisSize: MainAxisSize.min,
//                   crossAxisAlignment: CrossAxisAlignment.stretch,
//                   children: [
//                     // Title
//                     Container(
//                       padding: const EdgeInsets.symmetric(vertical: 6),
//                       decoration: BoxDecoration(
//                         gradient: LinearGradient(
//                           colors: AppColors.primaryGradient,
//                         ),
//                         borderRadius: BorderRadius.circular(10),
//                       ),
//                       child: const Text(
//                         'انشاء مهمة',
//                         style: TextStyle(
//                           fontSize: 20,
//                           fontWeight: FontWeight.bold,
//                           color: AppColors.white,
//                           fontFamily: 'Cairo',
//                         ),
//                         textAlign: TextAlign.center,
//                       ),
//                     ),
//                     const SizedBox(height: 16),
                    
//                     // Task Name Field
//                     _buildFieldLabel('اسم المهمة'),
//                     TextFormField(
//                       controller: _taskNameController,
//                       textAlign: TextAlign.right,
//                       textDirection: TextDirection.rtl,
//                       style: const TextStyle(
//                         fontSize: 16,
//                         fontFamily: 'Cairo',
//                         color: AppColors.primaryText,
//                       ),
//                       decoration: InputDecoration(
//                         hintText: 'اضف اسم المهمة',
//                         border: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(10),
//                           borderSide: BorderSide(
//                             color: _showValidationErrors && _taskNameController.text.isEmpty
//                                 ? AppColors.error
//                                 : AppColors.borderColor,
//                             width: 1.5,
//                           ),
//                         ),
//                         contentPadding: const EdgeInsets.symmetric(
//                           horizontal: 16,
//                           vertical: 14,
//                         ),
//                       ),
//                       validator: (value) {
//                         if (_showValidationErrors && (value == null || value.isEmpty)) {
//                           return 'يجب إدخال اسم المهمة';
//                         }
//                         return null;
//                       },
//                     ),
//                     if (_showValidationErrors && _taskNameController.text.isEmpty)
//                       Container(
//                         margin: const EdgeInsets.only(top: 4),
//                         padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//                         child: Row(
//                           mainAxisSize: MainAxisSize.min,
//                           children: [
//                             const Icon(
//                               Icons.warning_amber_rounded,
//                               size: 14,
//                               color: AppColors.error,
//                             ),
//                             const SizedBox(width: 6),
//                             const Expanded(
//                               child: Text(
//                                 'يرجى إدخال اسم المهمة',
//                                 style: TextStyle(
//                                   fontSize: 12,
//                                   fontFamily: 'Cairo',
//                                   color: AppColors.error,
//                                   fontWeight: FontWeight.w500,
//                                 ),
//                                 textAlign: TextAlign.right,
//                                 textDirection: TextDirection.rtl,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     const SizedBox(height: 8),
                    
//                     // Supervisor Dropdown
//                     _buildSupervisorDropdown(),
//                     const SizedBox(height: 8),
                    
//                     // Pickup Location
//                     _buildLocationField(
//                       label: 'موقع الاستلام',
//                       controller: _pickupLocationController,
//                       onPressed: () => _selectLocation(context, true),
//                       showError: _showValidationErrors && _pickupLocation == null,
//                     ),
//                     const SizedBox(height: 8),
                    
//                     // Dropoff Location
//                     _buildLocationField(
//                       label: 'موقع التسليم',
//                       controller: _dropoffLocationController,
//                       onPressed: () => _selectLocation(context, false),
//                       showError: _showValidationErrors && _dropoffLocation == null,
//                     ),
//                     const SizedBox(height: 8),
                    
//                     // Description Field
//                     _buildFieldLabel('وصف المهمة'),
//                     TextFormField(
//                       controller: _taskDescriptionController,
//                       maxLines: 3,
//                       textAlign: TextAlign.right,
//                       textDirection: TextDirection.rtl,
//                       style: const TextStyle(
//                         fontSize: 14,
//                         fontFamily: 'Cairo',
//                         color: AppColors.primaryText,
//                       ),
//                       decoration: InputDecoration(
//                         hintText: 'وصف المهمة',
//                         border: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(10),
//                           borderSide: const BorderSide(
//                             color: AppColors.borderColor,
//                             width: 1.5,
//                           ),
//                         ),
//                         contentPadding: const EdgeInsets.symmetric(
//                           horizontal: 16,
//                           vertical: 14,
//                         ),
//                       ),
//                     ),
//                     const SizedBox(height: 8),
                    
//                     // Delivery Date Field
//                     _buildFieldLabel('آخر موعد للتسليم'),
//                     TextFormField(
//                       controller: _deliveryDateController,
//                       readOnly: true,
//                       textAlign: TextAlign.right,
//                       textDirection: TextDirection.rtl,
//                       style: const TextStyle(
//                         fontSize: 14,
//                         fontFamily: 'Cairo',
//                         color: AppColors.primaryText,
//                       ),
//                       decoration: InputDecoration(
//                         hintText: 'dd/mm/yyyy',
//                         border: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(10),
//                           borderSide: BorderSide(
//                             color: _showValidationErrors && _deliveryDateController.text.isEmpty
//                                 ? AppColors.error
//                                 : AppColors.borderColor,
//                             width: 1.5,
//                           ),
//                         ),
//                         contentPadding: const EdgeInsets.symmetric(
//                           horizontal: 16,
//                           vertical: 14,
//                         ),
//                         suffixIcon: IconButton(
//                           icon: const Icon(
//                             Icons.calendar_today,
//                             color: AppColors.primary,
//                           ),
//                           onPressed: () => _selectDate(context),
//                         ),
//                       ),
//                       onTap: () => _selectDate(context),
//                       validator: (value) {
//                         if (_showValidationErrors && (value == null || value.isEmpty)) {
//                           return 'يجب تحديد تاريخ التسليم';
//                         }
//                         return null;
//                       },
//                     ),
//                     if (_showValidationErrors && _deliveryDateController.text.isEmpty)
//                       Container(
//                         margin: const EdgeInsets.only(top: 4),
//                         padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//                         child: Row(
//                           mainAxisSize: MainAxisSize.min,
//                           children: [
//                             const Icon(
//                               Icons.warning_amber_rounded,
//                               size: 14,
//                               color: AppColors.error,
//                             ),
//                             const SizedBox(width: 6),
//                             const Expanded(
//                               child: Text(
//                                 'يرجى تحديد تاريخ التسليم',
//                                 style: TextStyle(
//                                   fontSize: 12,
//                                   fontFamily: 'Cairo',
//                                   color: AppColors.error,
//                                   fontWeight: FontWeight.w500,
//                                 ),
//                                 textAlign: TextAlign.right,
//                                 textDirection: TextDirection.rtl,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     const SizedBox(height: 16),
                    
//                     // Action Buttons
//                     Row(
//                       children: [
//                         Expanded(
//                           child: ElevatedButton(
//                             onPressed: _isLoading ? null : () => Navigator.pop(context),
//                             style: ElevatedButton.styleFrom(
//                               backgroundColor: AppColors.cancelButtonColor,
//                               foregroundColor: AppColors.white,
//                               padding: const EdgeInsets.symmetric(vertical: 12),
//                               shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(20),
//                               ),
//                             ),
//                             child: const Text('الغاء'),
//                           ),
//                         ),
//                         const SizedBox(width: 12),
//                         Expanded(
//                           child: ElevatedButton(
//                             onPressed: _isLoading ? null : _handleFormSubmission,
//                             style: ElevatedButton.styleFrom(
//                               backgroundColor: AppColors.primary,
//                               foregroundColor: AppColors.white,
//                               padding: const EdgeInsets.symmetric(vertical: 12),
//                               shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(20),
//                               ),
//                             ),
//                             child: _isLoading
//                                 ? const CircularProgressIndicator(color: Colors.white)
//                                 : const Text('حفظ'),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

// class LocationPickerScreen extends StatefulWidget {
//   final LatLng initialLocation;
//   final bool isPickup;

//   const LocationPickerScreen({
//     super.key, 
//     required this.initialLocation,
//     this.isPickup = true,
//   });

//   @override
//   State<LocationPickerScreen> createState() => _LocationPickerScreenState();
// }

// class _LocationPickerScreenState extends State<LocationPickerScreen> {
//   late GoogleMapController _mapController;
//   LatLng? _selectedLocation;
//   final TextEditingController _locationNameController = TextEditingController();

//   @override
//   void dispose() {
//     _locationNameController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(widget.isPickup ? 'تحديد موقع الاستلام' : 'تحديد موقع التسليم'),
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.check),
//             onPressed: () {
//               if (_selectedLocation != null) {
//                 Navigator.pop(context, {
//                   'location': _selectedLocation!,
//                   'name': _locationNameController.text.isNotEmpty 
//                       ? _locationNameController.text 
//                       : widget.isPickup ? 'موقع الاستلام' : 'موقع التسليم',
//                 });
//               } else {
//                 Get.snackbar('تحذير', 'يرجى تحديد موقع على الخريطة');
//               }
//             },
//           ),
//         ],
//       ),
//       body: Column(
//         children: [
//           Expanded(
//             child: GoogleMap(
//               initialCameraPosition: CameraPosition(
//                 target: widget.initialLocation,
//                 zoom: 14,
//               ),
//               onMapCreated: (controller) => _mapController = controller,
//               onTap: (latLng) {
//                 setState(() {
//                   _selectedLocation = latLng;
//                 });
//               },
//               markers: _buildMarkers(),
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.all(16.0),
//             child: TextField(
//               controller: _locationNameController,
//               decoration: InputDecoration(
//                 labelText: 'اسم الموقع (اختياري)',
//                 border: const OutlineInputBorder(),
//                 suffixIcon: IconButton(
//                   icon: const Icon(Icons.clear),
//                   onPressed: () => _locationNameController.clear(),
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//       floatingActionButton: FloatingActionButton(
//         child: const Icon(Icons.my_location),
//         onPressed: () async {
//           if (_selectedLocation != null) {
//             await _mapController.animateCamera(
//               CameraUpdate.newLatLng(_selectedLocation!),
//             );
//           }
//         },
//       ),
//     );
//   }

//   Set<Marker> _buildMarkers() {
//     if (_selectedLocation == null) return {};

//     return {
//       Marker(
//         markerId: const MarkerId('selected_location'),
//         position: _selectedLocation!,
//         icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
//         infoWindow: InfoWindow(
//           title: _locationNameController.text.isNotEmpty 
//               ? _locationNameController.text 
//               : widget.isPickup ? 'موقع الاستلام' : 'موقع التسليم',
//         ),
//       ),
//     };
//   }
// }