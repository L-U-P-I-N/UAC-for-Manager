import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/vehicle_controller.dart';

class VehicleSearchAppBar extends StatefulWidget implements PreferredSizeWidget {
  const VehicleSearchAppBar({super.key});

  @override
  State<VehicleSearchAppBar> createState() => _VehicleSearchAppBarState();

  @override
  Size get preferredSize {
    return const Size.fromHeight(120); // Height for search bar
  }
}

class _VehicleSearchAppBarState extends State<VehicleSearchAppBar> {
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _searchFocusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    // Initialize search controller with current search query
    final controller = Get.find<VehicleController>();
    _searchController.text = controller.searchQuery;
  }

  @override
  void dispose() {
    _searchController.dispose();
    _searchFocusNode.dispose();
    super.dispose();
  }

  void _clearSearch() {
    _searchController.clear();
    _searchFocusNode.unfocus();
    final controller = Get.find<VehicleController>();
    controller.searchVehicles('');
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<VehicleController>(
      builder: (controller) {
        return AppBar(
          backgroundColor: const Color(0xFF2196F3),
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.menu, color: Colors.white, size: 25),
            onPressed: () {
              Scaffold.of(context).openDrawer();
            },
          ),
          title: const Text(
            'إدارة المركبات',
            style: TextStyle(
               fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              fontFamily: 'Cairo',
            ),
          ),
          centerTitle: true,
          actions: [
            // Clear search button
            if (controller.searchQuery.isNotEmpty)
              IconButton(
                icon: const Icon(
                  Icons.clear_rounded,
                  color: Colors.black,
                  
                ),
                onPressed: () {
                  _clearSearch();
                  controller.clearFilters();
                },
                tooltip: 'مسح البحث',
              ),
            // Notifications button
            IconButton(
              icon: const Icon(Icons.notifications_outlined, color: Colors.white),
              onPressed: () {
                // Handle notifications
               
              },
            ),
          ],
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(70),
            child: _buildSearchBar(controller),
          ),
        );
      },
    );
  }

  /// Builds the enhanced search bar with real-time search
  Widget _buildSearchBar(VehicleController controller) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      child: Container(
        height: 42,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(21),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: TextField(
          controller: _searchController,
          focusNode: _searchFocusNode,
          textAlign: TextAlign.right,
          textDirection: TextDirection.rtl,
          onChanged: (value) {
            // Real-time search as user types
            controller.searchVehicles(value);
          },
          style: const TextStyle(
            fontSize: 16,
            fontFamily: 'Cairo',
            color: Color(0xFF1A1A1A),
          ),
          decoration: InputDecoration(
            contentPadding: const EdgeInsets.symmetric(
              vertical: 10,
              horizontal: 16,
            ),
            hintText: 'البحث في المركبات (الاسم،رقم اللوحة،الحالة...)',
            hintStyle: const TextStyle(
              color: Color(0xFF9E9E9E),
              fontSize: 14,
              fontFamily: 'Cairo',
            ),
            prefixIcon: _searchController.text.isNotEmpty
                ? IconButton(
                    icon: const Icon(
                      Icons.clear_rounded,
                      color: Color(0xFF757575),
                      size: 20,
                    ),
                    onPressed: _clearSearch,
                  )
                : null,
            suffixIcon: Container(
              padding: const EdgeInsets.all(12),
              child: Icon(
                Icons.search_rounded,
                color: controller.searchQuery.isNotEmpty
                    ? const Color(0xFF2196F3)
                    : const Color(0xFF9E9E9E),
                size: 22,
              ),
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(25),
              borderSide: BorderSide.none,
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(25),
              borderSide: const BorderSide(
                color: Color(0xFF2196F3),
                width: 2,
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(25),
              borderSide: BorderSide.none,
            ),
            filled: true,
            fillColor: Colors.white,
          ),
        ),
      ),
    );
  }
}
