import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/task_management_controller.dart';

class TaskSearchAppBar extends StatefulWidget implements PreferredSizeWidget {
  const TaskSearchAppBar({super.key});

  @override
  State<TaskSearchAppBar> createState() => _TaskSearchAppBarState();

  @override
  Size get preferredSize {
    return const Size.fromHeight(120); // Reduced height for embedded search
  }
}

class _TaskSearchAppBarState extends State<TaskSearchAppBar> {
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _searchFocusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    // Initialize search controller with current search query
    final controller = Get.find<TaskManagementController>();
    _searchController.text = controller.searchQuery.value;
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
    final controller = Get.find<TaskManagementController>();
    controller.searchTasks('');
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<TaskManagementController>(
      builder: (controller) {
        return AppBar(
          backgroundColor: const Color(0xFF2196F3),
          elevation: 0,
          surfaceTintColor: Colors.transparent,
          leading: IconButton(
            icon: const Icon(Icons.menu, color: Colors.white, size: 25),
            onPressed: () {
              Scaffold.of(context).openDrawer();
            },
          ),
          title: const Text(
            'قائمة المهام',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              fontFamily: 'Cairo',
            ),
          ),
          centerTitle: true,
          actions: [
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
            child: _buildEmbeddedSearchAndFilter(controller),
          ),
        );
      },
    );
  }

  /// Builds the embedded search field and filter icon in the same row
  Widget _buildEmbeddedSearchAndFilter(TaskManagementController controller) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
      child: Row(
        children: [
          // Filter icon button
          _buildFilterIconButton(controller),
          const SizedBox(width: 12),
          
          // Expanded search field
          Expanded(
            child: _buildEmbeddedSearchField(controller),
          ),
          
          // Clear all filters button (when active)
          if (controller.hasActiveFilters) ...[
            const SizedBox(width: 8),
            _buildClearFiltersButton(controller),
          ],
        ],
      ),
    );
  }

  /// Builds the embedded search field
  Widget _buildEmbeddedSearchField(TaskManagementController controller) {
    return Container(
      height: 46,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(23),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 8,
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
          setState(() {}); // Update UI for clear button
          controller.searchTasks(value);
        },
        style: const TextStyle(
          fontSize: 15,
          fontFamily: 'Cairo',
          color: Color(0xFF1A1A1A),
          height: 1.2,
        ),
        decoration: InputDecoration(
          contentPadding: const EdgeInsets.symmetric(
            vertical: 12,
            horizontal: 20,
          ),
          hintText: 'البحث في المهام...',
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
                  splashRadius: 20,
                )
              : null,
          suffixIcon: Container(
            padding: const EdgeInsets.all(12),
            child: Icon(
              Icons.search_rounded,
              color: controller.searchQuery.value.isNotEmpty
                  ? const Color(0xFF2196F3)
                  : const Color(0xFF9E9E9E),
              size: 22,
            ),
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(23),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(23),
            borderSide: const BorderSide(
              color: Color(0xFF64B5F6),
              width: 2,
            ),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(23),
            borderSide: BorderSide.none,
          ),
          filled: true,
          fillColor: Colors.white,
        ),
      ),
    );
  }

  /// Builds the filter icon button with popup menu
  Widget _buildFilterIconButton(TaskManagementController controller) {
    return Obx(() {
      final hasStatusFilter = controller.selectedStatus.value != 'all';
      
      return Container(
        decoration: BoxDecoration(
          color: hasStatusFilter ? const Color(0xFF4CAF50) : Colors.white,
          borderRadius: BorderRadius.circular(23),
          boxShadow: [
            BoxShadow(
              color: hasStatusFilter 
                  ? const Color(0xFF4CAF50).withValues(alpha: 0.3)
                  : Colors.black.withValues(alpha: 0.1),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: PopupMenuButton<String>(
          icon: Container(
            width: 30,
            height: 30,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(23),
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                Icon(
                  Icons.filter_list_rounded,
                  color: hasStatusFilter ? Colors.white : const Color(0xFF757575),
                  size: 24,
                ),
                if (hasStatusFilter)
                  Positioned(
                    top: 8,
                    right: 8,
                    child: Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          tooltip: 'تصفية حسب الحالة',
          position: PopupMenuPosition.under,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          color: Colors.white,
          elevation: 8,
          onSelected: (String status) {
            controller.filterByStatus(status);
          },
          itemBuilder: (context) => [
            _buildFilterMenuItem(
              'all',
              'الكل',
              Icons.list_alt_rounded,
              const Color(0xFF757575),
              controller.selectedStatus.value == 'all',
            ),
            const PopupMenuDivider(),
            _buildFilterMenuItem(
              'new',
              'جديدة',
              Icons.fiber_new_rounded,
              const Color(0xFF2196F3),
              controller.selectedStatus.value == 'new',
            ),
            _buildFilterMenuItem(
              'pending',
              'قيد الانتظار',
              Icons.hourglass_empty_rounded,
              const Color(0xFFFF9800),
              controller.selectedStatus.value == 'pending',
            ),
            _buildFilterMenuItem(
              'in_progress',
              'قيد التنفيذ',
              Icons.play_circle_outline_rounded,
              const Color(0xFF9C27B0),
              controller.selectedStatus.value == 'in_progress',
            ),
            _buildFilterMenuItem(
              'completed',
              'مكتملة',
              Icons.check_circle_outline_rounded,
              const Color(0xFF4CAF50),
              controller.selectedStatus.value == 'completed',
            ),
            _buildFilterMenuItem(
              'canceled',
              'ملغاة',
              Icons.cancel_outlined,
              const Color(0xFFF44336),
              controller.selectedStatus.value == 'canceled',
            ),
          ],
        ),
      );
    });
  }

  /// Builds filter menu item
  PopupMenuItem<String> _buildFilterMenuItem(
    String status,
    String title,
    IconData icon,
    Color color,
    bool isSelected,
  ) {
    return PopupMenuItem<String>(
      value: status,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: isSelected ? color : color.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                icon,
                color: isSelected ? Colors.white : color,
                size: 18,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                  color: isSelected ? color : const Color(0xFF1A1A1A),
                  fontFamily: 'Cairo',
                ),
                textDirection: TextDirection.rtl,
              ),
            ),
            if (isSelected)
              Icon(
                Icons.check_rounded,
                color: color,
                size: 18,
              ),
          ],
        ),
      ),
    );
  }

  /// Builds clear filters button
  Widget _buildClearFiltersButton(TaskManagementController controller) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFFF5722),
        borderRadius: BorderRadius.circular(23),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFFF5722).withValues(alpha: 0.3),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: IconButton(
        icon: const Icon(
          Icons.clear_all_rounded,
          color: Colors.white,
          size: 20,
        ),
        onPressed: () {
          _clearSearch();
          controller.clearFilters();
        },
        tooltip: 'مسح جميع الفلاتر',
        splashRadius: 23,
        constraints: const BoxConstraints(
          minWidth: 46,
          minHeight: 46,
        ),
      ),
    );
  }
}