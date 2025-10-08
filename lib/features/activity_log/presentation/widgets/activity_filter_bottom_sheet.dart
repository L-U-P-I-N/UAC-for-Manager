// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// // import '../../domain/entities/activity_log_entry.dart';
// import '../controllers/activity_log_controller.dart';

// class ActivityFilterBottomSheet extends StatefulWidget {
//   const ActivityFilterBottomSheet({super.key});

//   @override
//   State<ActivityFilterBottomSheet> createState() => _ActivityFilterBottomSheetState();
// }

// class _ActivityFilterBottomSheetState extends State<ActivityFilterBottomSheet>
//     with TickerProviderStateMixin {
//   late AnimationController _animationController;
//   late Animation<double> _fadeAnimation;
//   late Animation<Offset> _slideAnimation;

//   DateTimeRange? _selectedDateRange;
//   String _selectedEmployee = '';
//   String _searchQuery = '';

//   @override
//   void initState() {
//     super.initState();
//     _animationController = AnimationController(
//       duration: const Duration(milliseconds: 300),
//       vsync: this,
//     );
//     _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
//       CurvedAnimation(parent: _animationController, curve: Curves.easeOut),
//     );
//     _slideAnimation = Tween<Offset>(
//       begin: const Offset(0, 0.3),
//       end: Offset.zero,
//     ).animate(CurvedAnimation(parent: _animationController, curve: Curves.easeOut));

//     // Initialize with current filter values
//     final controller = Get.find<ActivityLogController>();
//     _selectedDateRange = controller.selectedDateRange.value;
//     _selectedEmployee = controller.selectedEmployee.value;
//     _searchQuery = controller.searchQuery.value;

//     _animationController.forward();
//   }

//   @override
//   void dispose() {
//     _animationController.dispose();
//     super.dispose();
//   }

//   void _applyFilters() {
//     final controller = Get.find<ActivityLogController>();
    
//     // Apply search query
//     if (_searchQuery != controller.searchQuery.value) {
//       controller.searchActivities(_searchQuery);
//     }
    
//     // Apply date range filter
//     controller.filterByDateRange(_selectedDateRange);
    
//     // Apply employee filter
//     controller.filterByEmployee(_selectedEmployee);
    
//     Navigator.pop(context);
//   }

//   void _clearFilters() {
//     setState(() {
//       _selectedDateRange = null;
//       _selectedEmployee = '';
//       _searchQuery = '';
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return AnimatedBuilder(
//       animation: _animationController,
//       builder: (context, child) {
//         return FadeTransition(
//           opacity: _fadeAnimation,
//           child: SlideTransition(
//             position: _slideAnimation,
//             child: Container(
//               constraints: BoxConstraints(
//                 maxHeight: MediaQuery.of(context).size.height * 0.9,
//               ),
//               decoration: const BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//               ),
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   _buildHeader(),
//                   Flexible(
//                     child: _buildContent(),
//                   ),
//                   _buildActionButtons(),
//                 ],
//               ),
//             ),
//           ),
//         );
//       },
//     );
//   }

//   Widget _buildHeader() {
//     return Container(
//       padding: const EdgeInsets.all(16),
//       decoration: const BoxDecoration(
//         gradient: LinearGradient(
//           colors: [Color(0xFF2196F3), Color(0xFF64B5F6)],
//         ),
//         borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//       ),
//       child: Column(
//         children: [
//           // Drag handle
//           Container(
//             width: 40,
//             height: 4,
//             decoration: BoxDecoration(
//               color: Colors.white.withOpacity(0.8),
//               borderRadius: BorderRadius.circular(2),
//             ),
//           ),
//           const SizedBox(height: 12),
//           // Header content
//           Row(
//             children: [
//               Container(
//                 padding: const EdgeInsets.all(10),
//                 decoration: BoxDecoration(
//                   color: Colors.white.withOpacity(0.2),
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//                 child: const Icon(
//                   Icons.filter_list_rounded,
//                   color: Colors.white,
//                   size: 20,
//                 ),
//               ),
//               const SizedBox(width: 12),
//               const Expanded(
//                 child: Text(
//                   'تصفية وبحث الأنشطة',
//                   style: TextStyle(
//                     fontSize: 18,
//                     fontWeight: FontWeight.bold,
//                     color: Colors.white,
//                     fontFamily: 'Cairo',
//                   ),
//                   textAlign: TextAlign.right,
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildContent() {
//     return SingleChildScrollView(
//       child: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.stretch,
//           children: [
//             _buildSearchSection(),
//             const SizedBox(height: 16),
//             _buildDateRangeSection(),
//             const SizedBox(height: 16),
//             _buildEmployeeFilterSection(),
//             const SizedBox(height: 16),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildSearchSection() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Row(
//           children: [
//             const Icon(
//               Icons.search_rounded,
//               color: Color(0xFF2196F3),
//               size: 20,
//             ),
//             const SizedBox(width: 8),
//             const Text(
//               'البحث في الأنشطة',
//               style: TextStyle(
//                 fontSize: 16,
//                 fontWeight: FontWeight.bold,
//                 color: Color(0xFF2196F3),
//                 fontFamily: 'Cairo',
//               ),
//             ),
//           ],
//         ),
//         const SizedBox(height: 10),
//         Container(
//           decoration: BoxDecoration(
//             color: const Color(0xFFF5F7FA),
//             borderRadius: BorderRadius.circular(12),
//             border: Border.all(
//               color: const Color(0xFFE1E5E9),
//               width: 1,
//             ),
//           ),
//           child: TextField(
//             onChanged: (value) {
//               setState(() {
//                 _searchQuery = value;
//               });
//             },
//             controller: TextEditingController(text: _searchQuery),
//             textAlign: TextAlign.right,
//             textDirection: TextDirection.rtl,
//             style: const TextStyle(
//               fontSize: 14,
//               fontFamily: 'Cairo',
//             ),
//             decoration: const InputDecoration(
//               hintText: 'ابحث بالإجراء، الوصف، الموظف...',
//               hintStyle: TextStyle(
//                 color: Color(0xFF9E9E9E),
//                 fontSize: 13,
//                 fontFamily: 'Cairo',
//               ),
//               prefixIcon: Icon(
//                 Icons.search_rounded,
//                 color: Color(0xFF9E9E9E),
//                 size: 20,
//               ),
//               border: InputBorder.none,
//               contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
//             ),
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildDateRangeSection() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Row(
//           children: [
//             const Icon(
//               Icons.date_range_rounded,
//               color: Color(0xFF9C27B0),
//               size: 20,
//             ),
//             const SizedBox(width: 8),
//             const Text(
//               'تصفية حسب التاريخ',
//               style: TextStyle(
//                 fontSize: 16,
//                 fontWeight: FontWeight.bold,
//                 color: Color(0xFF9C27B0),
//                 fontFamily: 'Cairo',
//               ),
//             ),
//           ],
//         ),
//         const SizedBox(height: 10),
//         OutlinedButton.icon(
//           onPressed: _showDateRangePicker,
//           icon: const Icon(Icons.date_range_rounded, size: 18),
//           label: Text(
//             _selectedDateRange != null
//                 ? _formatDateRange(_selectedDateRange!)
//                 : 'اختر فترة زمنية',
//             style: const TextStyle(
//               fontSize: 14,
//               fontFamily: 'Cairo',
//             ),
//           ),
//           style: OutlinedButton.styleFrom(
//             foregroundColor: _selectedDateRange != null
//                 ? const Color(0xFF9C27B0)
//                 : const Color(0xFF757575),
//             side: BorderSide(
//               color: _selectedDateRange != null
//                   ? const Color(0xFF9C27B0)
//                   : const Color(0xFFBDBDBD),
//             ),
//             padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(8),
//             ),
//             visualDensity: VisualDensity.compact,
//           ),
//         ),
//         if (_selectedDateRange != null)
//           Padding(
//             padding: const EdgeInsets.only(top: 8),
//             child: Row(
//               children: [
//                 Expanded(
//                   child: Text(
//                     'من: ${_formatDate(_selectedDateRange!.start)}',
//                     style: const TextStyle(
//                       fontSize: 12,
//                       color: Color(0xFF757575),
//                       fontFamily: 'Cairo',
//                     ),
//                     textDirection: TextDirection.rtl,
//                   ),
//                 ),
//                 const SizedBox(width: 16),
//                 Expanded(
//                   child: Text(
//                     'إلى: ${_formatDate(_selectedDateRange!.end)}',
//                     style: const TextStyle(
//                       fontSize: 12,
//                       color: Color(0xFF757575),
//                       fontFamily: 'Cairo',
//                     ),
//                     textDirection: TextDirection.rtl,
//                   ),
//                 ),
//                 IconButton(
//                   onPressed: () {
//                     setState(() {
//                       _selectedDateRange = null;
//                     });
//                   },
//                   icon: const Icon(
//                     Icons.clear_rounded,
//                     size: 16,
//                     color: Color(0xFF757575),
//                   ),
//                   tooltip: 'مسح التاريخ',
//                 ),
//               ],
//             ),
//           ),
//       ],
//     );
//   }

//   Widget _buildEmployeeFilterSection() {
//     final controller = Get.find<ActivityLogController>();
//     final employeeNames = controller.employeeNames;

//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Row(
//           children: [
//             const Icon(
//               Icons.person_rounded,
//               color: Color(0xFF4CAF50),
//               size: 20,
//             ),
//             const SizedBox(width: 8),
//             const Text(
//               'تصفية حسب الموظف',
//               style: TextStyle(
//                 fontSize: 16,
//                 fontWeight: FontWeight.bold,
//                 color: Color(0xFF4CAF50),
//                 fontFamily: 'Cairo',
//               ),
//             ),
//           ],
//         ),
//         const SizedBox(height: 10),
//         Container(
//           decoration: BoxDecoration(
//             color: const Color(0xFFF5F7FA),
//             borderRadius: BorderRadius.circular(12),
//             border: Border.all(
//               color: const Color(0xFFE1E5E9),
//               width: 1,
//             ),
//           ),
//           child: DropdownButtonFormField<String>(
//             value: _selectedEmployee.isEmpty ? null : _selectedEmployee,
//             decoration: const InputDecoration(
//               hintText: 'اختر موظف',
//               hintStyle: TextStyle(
//                 color: Color(0xFF9E9E9E),
//                 fontSize: 13,
//                 fontFamily: 'Cairo',
//               ),
//               border: InputBorder.none,
//               contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
//             ),
//             icon: const Icon(
//               Icons.arrow_drop_down,
//               color: Color(0xFF757575),
//             ),
//             items: [
//               const DropdownMenuItem<String>(
//                 value: null,
//                 child: Text(
//                   'جميع الموظفين',
//                   style: TextStyle(
//                     fontFamily: 'Cairo',
//                     fontSize: 14,
//                     color: Color(0xFF1A1A1A),
//                   ),
//                   textDirection: TextDirection.rtl,
//                 ),
//               ),
//               ...employeeNames.map((name) => DropdownMenuItem<String>(
//                 value: name,
//                 child: Text(
//                   name,
//                   style: const TextStyle(
//                     fontFamily: 'Cairo',
//                     fontSize: 14,
//                     color: Color(0xFF1A1A1A),
//                   ),
//                   textDirection: TextDirection.rtl,
//                 ),
//               )),
//             ],
//             onChanged: (value) {
//               setState(() {
//                 _selectedEmployee = value ?? '';
//               });
//             },
//             style: const TextStyle(
//               fontSize: 14,
//               fontFamily: 'Cairo',
//               color: Color(0xFF1A1A1A),
//             ),
//             dropdownColor: Colors.white,
//             borderRadius: BorderRadius.circular(8),
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildActionButtons() {
//     return Container(
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: const Color(0xFFF8F9FA),
//         borderRadius: const BorderRadius.vertical(bottom: Radius.circular(20)),
//         border: Border(
//           top: BorderSide(
//             color: const Color(0xFFE1E5E9),
//             width: 1,
//           ),
//         ),
//       ),
//       child: Row(
//         children: [
//           // Clear filters button
//           Expanded(
//             child: OutlinedButton.icon(
//               onPressed: _clearFilters,
//               icon: const Icon(Icons.clear_all_rounded, size: 18),
//               label: const Text(
//                 'مسح الكل',
//                 style: TextStyle(
//                   fontSize: 14,
//                   fontWeight: FontWeight.w600,
//                   fontFamily: 'Cairo',
//                 ),
//               ),
//               style: OutlinedButton.styleFrom(
//                 foregroundColor: const Color(0xFF757575),
//                 side: const BorderSide(color: Color(0xFFBDBDBD), width: 1),
//                 padding: const EdgeInsets.symmetric(vertical: 12),
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(8),
//                 ),
//               ),
//             ),
//           ),
//           const SizedBox(width: 16),
//           // Apply filters button
//           Expanded(
//             flex: 2,
//             child: Container(
//               decoration: BoxDecoration(
//                 gradient: const LinearGradient(
//                   colors: [Color(0xFF2196F3), Color(0xFF64B5F6)],
//                 ),
//                 borderRadius: BorderRadius.circular(8),
//                 boxShadow: [
//                   BoxShadow(
//                     color: const Color(0xFF2196F3).withOpacity(0.3),
//                     blurRadius: 8,
//                     offset: const Offset(0, 4),
//                   ),
//                 ],
//               ),
//               child: ElevatedButton.icon(
//                 onPressed: _applyFilters,
//                 icon: const Icon(Icons.check_rounded, size: 18),
//                 label: const Text(
//                   'تطبيق التصفية',
//                   style: TextStyle(
//                     fontSize: 14,
//                     fontWeight: FontWeight.w600,
//                     fontFamily: 'Cairo',
//                   ),
//                 ),
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: Colors.transparent,
//                   foregroundColor: Colors.white,
//                   elevation: 0,
//                   padding: const EdgeInsets.symmetric(vertical: 12),
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                   shadowColor: Colors.transparent,
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   /// Shows date range picker
//   void _showDateRangePicker() async {
//     final DateTimeRange? picked = await showDateRangePicker(
//       context: context,
//       firstDate: DateTime.now().subtract(const Duration(days: 365)),
//       lastDate: DateTime.now(),
//       initialDateRange: _selectedDateRange,
//       locale: const Locale('ar'),
//       builder: (context, child) {
//         return Theme(
//           data: Theme.of(context).copyWith(
//             colorScheme: ColorScheme.light(
//               primary: const Color(0xFF2196F3),
//               onPrimary: Colors.white,
//               surface: Colors.white,
//               onSurface: Colors.black,
//             ),
//           ),
//           child: child!,
//         );
//       },
//     );

//     if (picked != null) {
//       setState(() {
//         _selectedDateRange = picked;
//       });
//     }
//   }

//   /// Formats date range for display
//   String _formatDateRange(DateTimeRange range) {
//     final start = '${range.start.day}/${range.start.month}';
//     final end = '${range.end.day}/${range.end.month}';
//     return '$start - $end';
//   }

//   /// Formats single date for display
//   String _formatDate(DateTime date) {
//     return '${date.day}/${date.month}/${date.year}';
//   }
// }