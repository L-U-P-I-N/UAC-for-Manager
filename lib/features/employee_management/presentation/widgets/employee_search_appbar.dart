import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/employees_controller.dart';
import '../../domain/enums/employee_role.dart';

class EmployeeSearchAppBar extends StatefulWidget implements PreferredSizeWidget {
  const EmployeeSearchAppBar({super.key});

  @override
  State<EmployeeSearchAppBar> createState() => _EmployeeSearchAppBarState();

  @override
  Size get preferredSize {
    return const Size.fromHeight(120); // Reduced height for embedded search
  }
}

class _EmployeeSearchAppBarState extends State<EmployeeSearchAppBar> {
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _searchFocusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    // Initialize search controller with current search query
    final controller = Get.find<EmployeesController>();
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
    final controller = Get.find<EmployeesController>();
    controller.searchEmployees('');
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<EmployeesController>(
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
            'إدارة الموظفين',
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
  Widget _buildEmbeddedSearchAndFilter(EmployeesController controller) {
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
  Widget _buildEmbeddedSearchField(EmployeesController controller) {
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
          controller.searchEmployees(value);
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
          hintText: 'البحث في الموظفين...',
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
  Widget _buildFilterIconButton(EmployeesController controller) {
    return Obx(() {
      final hasRoleFilter = controller.selectedRole.value != null;
      
      return Container(
        decoration: BoxDecoration(
          color: hasRoleFilter ? const Color(0xFF4CAF50) : Colors.white,
          borderRadius: BorderRadius.circular(23),
          boxShadow: [
            BoxShadow(
              color: hasRoleFilter 
                  ? const Color(0xFF4CAF50).withValues(alpha: 0.3)
                  : Colors.black.withValues(alpha: 0.1),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: PopupMenuButton<EmployeeRole?>(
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
                  color: hasRoleFilter ? Colors.white : const Color(0xFF757575),
                  size: 24,
                ),
                if (hasRoleFilter)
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
          tooltip: 'تصفية حسب الدور',
          position: PopupMenuPosition.under,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          color: Colors.white,
          elevation: 8,
          onSelected: (EmployeeRole? role) {
            controller.filterByRole(role);
          },
          itemBuilder: (context) => [
            _buildFilterMenuItem(
              null,
              'جميع الأدوار',
              Icons.people_outline,
              const Color(0xFF757575),
              controller.selectedRole.value == null,
            ),
            const PopupMenuDivider(),
            ...EmployeeRole.values.map((role) => _buildFilterMenuItem(
              role,
              role.displayName,
              _getRoleIcon(role),
              _getRoleColor(role),
              controller.selectedRole.value == role,
            )),
          ],
        ),
      );
    });
  }

  /// Builds filter menu item
  PopupMenuItem<EmployeeRole?> _buildFilterMenuItem(
    EmployeeRole? role,
    String title,
    IconData icon,
    Color color,
    bool isSelected,
  ) {
    return PopupMenuItem<EmployeeRole?>(
      value: role,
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
  Widget _buildClearFiltersButton(EmployeesController controller) {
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

  /// Get role-specific icon
  IconData _getRoleIcon(EmployeeRole role) {
    switch (role) {
      case EmployeeRole.driver:
        return Icons.drive_eta_rounded;
      case EmployeeRole.supervisor:
        return Icons.supervisor_account_rounded;
    }
  }

  /// Get role-specific color
  Color _getRoleColor(EmployeeRole role) {
    switch (role) {
      case EmployeeRole.driver:
        return const Color(0xFF2196F3);
      case EmployeeRole.supervisor:
        return const Color(0xFF4CAF50);
    }
  }
}