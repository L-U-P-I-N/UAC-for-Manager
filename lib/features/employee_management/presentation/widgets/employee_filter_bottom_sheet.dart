import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../domain/enums/employee_role.dart';
import '../controllers/employees_controller.dart';

class EmployeeFilterBottomSheet extends StatefulWidget {
  const EmployeeFilterBottomSheet({super.key});

  @override
  State<EmployeeFilterBottomSheet> createState() => _EmployeeFilterBottomSheetState();
}

class _EmployeeFilterBottomSheetState extends State<EmployeeFilterBottomSheet>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  EmployeeRole? _selectedRole;
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOut),
    );
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _animationController, curve: Curves.easeOut));

    // Initialize with current filter values
    final controller = Get.find<EmployeesController>();
    _selectedRole = controller.selectedRole.value;
    _searchQuery = controller.searchQuery.value;

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _applyFilters() {
    final controller = Get.find<EmployeesController>();
    
    // Apply search query
    if (_searchQuery != controller.searchQuery.value) {
      controller.searchEmployees(_searchQuery);
    }
    
    // Apply role filter
    controller.filterByRole(_selectedRole);
    
    Navigator.pop(context);
  }

  void _clearFilters() {
    setState(() {
      _selectedRole = null;
      _searchQuery = '';
    });
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animationController,
      builder: (context, child) {
        return FadeTransition(
          opacity: _fadeAnimation,
          child: SlideTransition(
            position: _slideAnimation,
            child: Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _buildHeader(),
                  _buildContent(),
                  _buildActionButtons(),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF2196F3), Color(0xFF64B5F6)],
        ),
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        children: [
          // Drag handle
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.8),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 16),
          // Header content
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.filter_list_rounded,
                  color: Colors.white,
                  size: 24,
                ),
              ),
              const SizedBox(width: 16),
              const Expanded(
                child: Text(
                  'تصفية وبحث الموظفين',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    fontFamily: 'Cairo',
                  ),
                  textAlign: TextAlign.right,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildContent() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _buildSearchSection(),
          const SizedBox(height: 20),
          _buildRoleFilterSection(),
        ],
      ),
    );
  }

  Widget _buildSearchSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(
              Icons.search_rounded,
              color: Color(0xFF2196F3),
              size: 20,
            ),
            const SizedBox(width: 8),
            const Text(
              'البحث في الموظفين',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Color(0xFF2196F3),
                fontFamily: 'Cairo',
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Container(
          decoration: BoxDecoration(
            color: const Color(0xFFF5F7FA),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: const Color(0xFFE1E5E9),
              width: 1,
            ),
          ),
          child: TextField(
            onChanged: (value) {
              setState(() {
                _searchQuery = value;
              });
            },
            controller: TextEditingController(text: _searchQuery),
            textAlign: TextAlign.right,
            textDirection: TextDirection.rtl,
            style: const TextStyle(
              fontSize: 14,
              fontFamily: 'Cairo',
            ),
            decoration: const InputDecoration(
              hintText: 'ابحث بالاسم، البريد الإلكتروني، الهاتف...',
              hintStyle: TextStyle(
                color: Color(0xFF9E9E9E),
                fontSize: 14,
                fontFamily: 'Cairo',
              ),
              prefixIcon: Icon(
                Icons.search_rounded,
                color: Color(0xFF9E9E9E),
              ),
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildRoleFilterSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(
              Icons.people_rounded,
              color: Color(0xFF4CAF50),
              size: 20,
            ),
            const SizedBox(width: 8),
            const Text(
              'تصفية حسب الدور',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Color(0xFF4CAF50),
                fontFamily: 'Cairo',
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            _buildRoleChip(null, 'جميع الأدوار', Colors.grey),
            ...EmployeeRole.values.map((role) => _buildRoleChip(
              role,
              role.displayName,
              _getRoleColor(role),
            )),
          ],
        ),
      ],
    );
  }

//   Widget _buildStatusFilterSection() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Row(
//           children: [
//             const Icon(
//               Icons.radio_button_checked_rounded,
//               color: Color(0xFFFF9800),
//               size: 20,
//             ),
//             const SizedBox(width: 8),
//             const Text(
//               'تصفية حسب الحالة',
//               style: TextStyle(
//                 fontSize: 16,
//                 fontWeight: FontWeight.bold,
//                 color: Color(0xFFFF9800),
//                 fontFamily: 'Cairo',
//               ),
//             ),
//           ],
//         ),
//         const SizedBox(height: 12),
//         Wrap(
//           spacing: 8,
//           runSpacing: 8,
//           children: [
//             _buildStatusChip('', 'جميع الحالات', Colors.grey),
//             _buildStatusChip('active', 'نشط', const Color(0xFF4CAF50)),
//             _buildStatusChip('offline', 'غير متصل', const Color(0xFFFF9800)),
//             _buildStatusChip('suspended', 'متوقف', const Color(0xFFF44336)),
//           ],
//         ),
//       ],
//     );
//   }

  Widget _buildRoleChip(EmployeeRole? role, String label, Color color) {
    final isSelected = _selectedRole == role;
    return FilterChip(
      selected: isSelected,
      label: Text(
        label,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: isSelected ? Colors.white : color,
          fontFamily: 'Cairo',
        ),
      ),
      avatar: role != null
          ? Icon(
              _getRoleIcon(role),
              size: 14,
              color: isSelected ? Colors.white : color,
            )
          : null,
      backgroundColor: Colors.white,
      selectedColor: color,
      checkmarkColor: Colors.white,
      side: BorderSide(color: color, width: 1),
      onSelected: (selected) {
        setState(() {
          _selectedRole = selected ? role : null;
        });
      },
    );
  }

//   Widget _buildStatusChip(String status, String label, Color color) {
//     final isSelected = _selectedStatus == status;
//     return FilterChip(
//       selected: isSelected,
//       label: Text(
//         label,
//         style: TextStyle(
//           fontSize: 12,
//           fontWeight: FontWeight.w600,
//           color: isSelected ? Colors.white : color,
//           fontFamily: 'Cairo',
//         ),
//       ),
//       avatar: status.isNotEmpty
//           ? Container(
//               width: 8,
//               height: 8,
//               decoration: BoxDecoration(
//                 color: isSelected ? Colors.white : color,
//                 shape: BoxShape.circle,
//               ),
//             )
//           : null,
//       backgroundColor: Colors.white,
//       selectedColor: color,
//       checkmarkColor: Colors.white,
//       side: BorderSide(color: color, width: 1),
//       onSelected: (selected) {
//         setState(() {
//           _selectedStatus = selected ? status : '';
//         });
//       },
//     );
//   }

  Widget _buildActionButtons() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F9FA),
        borderRadius: const BorderRadius.vertical(bottom: Radius.circular(20)),
        border: Border(
          top: BorderSide(
            color: const Color(0xFFE1E5E9),
            width: 1,
          ),
        ),
      ),
      child: Row(
        children: [
          // Clear filters button
          Expanded(
            child: OutlinedButton.icon(
              onPressed: _clearFilters,
              icon: const Icon(Icons.clear_all_rounded, size: 18),
              label: const Text(
                'مسح الكل',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  fontFamily: 'Cairo',
                ),
              ),
              style: OutlinedButton.styleFrom(
                foregroundColor: const Color(0xFF757575),
                side: const BorderSide(color: Color(0xFFBDBDBD), width: 1),
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),
          // Apply filters button
          Expanded(
            flex: 2,
            child: Container(
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF2196F3), Color(0xFF64B5F6)],
                ),
                borderRadius: BorderRadius.circular(8),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF2196F3).withValues(alpha: 0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: ElevatedButton.icon(
                onPressed: _applyFilters,
                icon: const Icon(Icons.check_rounded, size: 18),
                label: const Text(
                  'تطبيق التصفية',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    fontFamily: 'Cairo',
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  shadowColor: Colors.transparent,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Color _getRoleColor(EmployeeRole role) {
    switch (role) {
      case EmployeeRole.supervisor:
        return const Color(0xFF4CAF50);
      case EmployeeRole.driver:
        return const Color(0xFF2196F3);
    }
  }

  IconData _getRoleIcon(EmployeeRole role) {
    switch (role) {
      case EmployeeRole.supervisor:
        return Icons.supervisor_account_rounded;
      case EmployeeRole.driver:
        return Icons.drive_eta_rounded;
    }
  }
}
