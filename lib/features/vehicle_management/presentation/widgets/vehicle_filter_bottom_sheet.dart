import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../domain/enums/vehicle_status.dart';
import '../controllers/vehicle_controller.dart';

class VehicleFilterBottomSheet extends StatefulWidget {
  const VehicleFilterBottomSheet({super.key});

  @override
  State<VehicleFilterBottomSheet> createState() => _VehicleFilterBottomSheetState();
}

class _VehicleFilterBottomSheetState extends State<VehicleFilterBottomSheet>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _animation;

  // Filter state
  VehicleStatus? _selectedStatus;
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _animation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    );

    // Initialize with current filter values
    final controller = Get.find<VehicleController>();
    _selectedStatus = controller.selectedStatus;
    _searchQuery = controller.searchQuery;

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _applyFilters() {
    final controller = Get.find<VehicleController>();
    
    // Apply search query
    if (_searchQuery != controller.searchQuery) {
      controller.searchVehicles(_searchQuery);
    }
    
    // Apply status filter
    controller.filterByStatus(_selectedStatus);
    
    Navigator.pop(context);
  }

  void _clearFilters() {
    setState(() {
      _selectedStatus = null;
      _searchQuery = '';
    });
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, (1 - _animation.value) * 300),
          child: Opacity(
            opacity: _animation.value,
            child: Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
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
        color: Color(0xFF2196F3),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(
              Icons.close_rounded,
              color: Colors.white,
              size: 24,
            ),
          ),
          const Text(
            'تصفية المركبات',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              fontFamily: 'Cairo',
            ),
            textDirection: TextDirection.rtl,
          ),
          TextButton(
            onPressed: _clearFilters,
            child: const Text(
              'مسح الكل',
              style: TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontFamily: 'Cairo',
              ),
            ),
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
          _buildStatusFilterSection(),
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
              'البحث في المركبات',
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
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: const Color(0xFF2196F3).withValues(alpha: 0.3),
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
              fontSize: 16,
              fontFamily: 'Cairo',
            ),
            decoration: const InputDecoration(
              hintText: 'اسم المركبة، النوع، رقم اللوحة...',
              hintStyle: TextStyle(
                color: Color(0xFF9E9E9E),
                fontSize: 14,
                fontFamily: 'Cairo',
              ),
              border: InputBorder.none,
              contentPadding: EdgeInsets.all(16),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildStatusFilterSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(
              Icons.filter_alt_rounded,
              color: Color(0xFF2196F3),
              size: 20,
            ),
            const SizedBox(width: 8),
            const Text(
              'حالة المركبة',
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
        Column(
          children: [
            _buildStatusOption(null, 'جميع المركبات', Icons.all_inclusive),
            _buildStatusOption(VehicleStatus.active, ' نشطة ✅', Icons.check_circle),
            _buildStatusOption(VehicleStatus.notActive, 'غبر نشطة ⚠️', Icons.warning),
          ],
        ),
      ],
    );
  }

  Widget _buildStatusOption(VehicleStatus? status, String title, IconData icon) {
    final isSelected = _selectedStatus == status;
    
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isSelected 
              ? const Color(0xFF2196F3) 
              : const Color(0xFFE0E0E0),
          width: isSelected ? 2 : 1,
        ),
        color: isSelected 
            ? const Color(0xFF2196F3).withValues(alpha: 0.1) 
            : Colors.white,
      ),
      child: ListTile(
        leading: Icon(
          icon,
          color: isSelected 
              ? const Color(0xFF2196F3) 
              : const Color(0xFF757575),
        ),
        title: Text(
          title,
          style: TextStyle(
            fontSize: 14,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            color: isSelected 
                ? const Color(0xFF2196F3) 
                : const Color(0xFF424242),
            fontFamily: 'Cairo',
          ),
          textDirection: TextDirection.rtl,
        ),
        trailing: Radio<VehicleStatus?>(
          value: status,
          groupValue: _selectedStatus,
          onChanged: (value) {
            setState(() {
              _selectedStatus = value;
            });
          },
          activeColor: const Color(0xFF2196F3),
        ),
        onTap: () {
          setState(() {
            _selectedStatus = status;
          });
        },
      ),
    );
  }

  Widget _buildActionButtons() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(20),
          bottomRight: Radius.circular(20),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: OutlinedButton(
              onPressed: () => Navigator.pop(context),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                side: const BorderSide(color: Color(0xFF2196F3)),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                'إلغاء',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2196F3),
                  fontFamily: 'Cairo',
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: ElevatedButton(
              onPressed: _applyFilters,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF2196F3),
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                'تطبيق التصفية',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  fontFamily: 'Cairo',
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
