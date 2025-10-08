// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import '../controllers/task_management_controller.dart';

// class CustomTaskSearchAppbar extends StatefulWidget implements PreferredSizeWidget {
//   const CustomTaskSearchAppbar({super.key});

//   @override
//   State<CustomTaskSearchAppbar> createState() => _CustomTaskSearchAppbarState();

//   @override
//   Size get preferredSize {
//     return const Size.fromHeight(120); // Simplified height for search only
//   }
// }

// class _CustomTaskSearchAppbarState extends State<CustomTaskSearchAppbar> {
//   final TextEditingController _searchController = TextEditingController();
//   final FocusNode _searchFocusNode = FocusNode();
//   final RxBool _showClearButton = false.obs;

//   @override
//   void initState() {
//     super.initState();
//     // Initialize search controller with current search query
//     final controller = Get.find<TaskManagementController>();
//     _searchController.text = controller.searchQuery;
    
//     // Listen to search controller changes
//     _searchController.addListener(() {
//       _showClearButton.value = _searchController.text.isNotEmpty;
//     });
//   }

//   @override
//   void dispose() {
//     _searchController.dispose();
//     _searchFocusNode.dispose();
//     super.dispose();
//   }

//   void _clearSearch() {
//     _searchController.clear();
//     final controller = Get.find<TaskManagementController>();
//     controller.searchTasks('');
//     _searchFocusNode.unfocus();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return GetBuilder<TaskManagementController>(
//       builder: (controller) {
//         return AppBar(
//           backgroundColor: const Color(0xFF2196F3),
//           elevation: 0,
//           leading: IconButton(
//             icon: const Icon(Icons.menu, color: Colors.black, size: 25),
//             onPressed: () {
//               Scaffold.of(context).openDrawer();
//             },
//           ),
//           title: const Text(
//             'قائمة المهام',
//             style: TextStyle(
//               fontSize: 22,
//               fontWeight: FontWeight.bold,
//               color: Colors.black,
//               fontFamily: 'Cairo',
//             ),
//           ),
//           centerTitle: true,
//           actions: [
//             // Notifications button
//             IconButton(
//               icon: const Icon(Icons.notifications_outlined, color: Colors.black ),
//               onPressed: () {
//                 // Handle notifications
//               },
//             ),
//           ],
//           bottom: PreferredSize(
//             preferredSize: const Size.fromHeight(70),
//             child: _buildSearchBar(controller),
//           ),
//         );
//       },
//     );
//   }

//   /// Builds the enhanced search bar with real-time search
//   Widget _buildSearchBar(TaskManagementController controller) {
//     return Container(
//       padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
//       child: Container(
//         height: 42,
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(21),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.black.withValues(alpha: 0.1),
//               blurRadius: 6,
//               offset: const Offset(0, 2),
//             ),
//           ],
//         ),
//         child: Row(
//           children: [
//             // Clear search button (moved inside the search bar)
//             Obx(() => _showClearButton.value
//                 ? IconButton(
//                     icon: const Icon(
//                       Icons.clear_rounded,
//                       color: Colors.black,
//                       size: 20,
//                     ),
//                     onPressed: _clearSearch,
//                     tooltip: 'مسح البحث',
//                   )
//                 : const SizedBox(width: 8)),
//             Expanded(
//               child: TextField(
//                 controller: _searchController,
//                 focusNode: _searchFocusNode,
//                 textAlign: TextAlign.right,
//                 textDirection: TextDirection.rtl,
//                 onChanged: (value) {
//                   // Real-time search as user types
//                   controller.searchTasks(value);
//                 },
//                 style: const TextStyle(
//                   fontSize: 16,
//                   fontFamily: 'Cairo',
//                   color: Color(0xFF1A1A1A),
//                 ),
//                 decoration: InputDecoration(
//                   contentPadding: const EdgeInsets.symmetric(
//                     vertical: 10,
//                     horizontal: 16,
//                   ),
//                   hintText: 'البحث في المهام (الاسم، الموقع، النوع، التاريخ...)',
//                   hintStyle: const TextStyle(
//                     color: Color(0xFF9E9E9E),
//                     fontSize: 14,
//                     fontFamily: 'Cairo',
//                   ),
//                   suffixIcon: Container(
//                     padding: const EdgeInsets.all(12),
//                     child: Icon(
//                       Icons.search_rounded,
//                       color: controller.searchQuery.isNotEmpty
//                           ? const Color(0xFF2196F3)
//                           : const Color(0xFF9E9E9E),
//                       size: 22,
//                     ),
//                   ),
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(25),
//                     borderSide: BorderSide.none,
//                   ),
//                   enabledBorder: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(25),
//                     borderSide: BorderSide.none,
//                   ),
//                   focusedBorder: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(25),
//                     borderSide: const BorderSide(
//                       color: Color(0xFF2196F3),
//                       width: 2,
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }