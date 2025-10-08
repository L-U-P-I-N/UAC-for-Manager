import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/activity_log_controller.dart';

class CustomActivitySearchAppbar extends StatefulWidget implements PreferredSizeWidget {
  const CustomActivitySearchAppbar({super.key});

  @override
  State<CustomActivitySearchAppbar> createState() => _CustomActivitySearchAppbarState();

  @override
  Size get preferredSize => const Size.fromHeight(120);
}

class _CustomActivitySearchAppbarState extends State<CustomActivitySearchAppbar> {
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _searchFocusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    final controller = Get.find<ActivityLogController>();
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
    final controller = Get.find<ActivityLogController>();
    controller.searchActivities('');
    _searchFocusNode.unfocus();
    setState(() {}); // إعادة بناء لإخفاء زر الحذف
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ActivityLogController>(
      builder: (controller) {
        return AppBar(
          backgroundColor: const Color(0xFF2196F3),
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.menu, color: Colors.black, size: 25),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
          title: const Text(
            'سجل الأنشطة',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.black,
              fontFamily: 'Cairo',
            ),
          ),
          centerTitle: true,
          actions: [
            if (controller.searchQuery.value.isNotEmpty)
              IconButton(
                icon: const Icon(Icons.clear_rounded, color: Colors.black, size: 24),
                onPressed: () {
                  _clearSearch();
                  controller.clearFilters();
                },
                tooltip: 'مسح البحث',
              ),
            IconButton(
              icon: const Icon(Icons.notifications_outlined, color: Colors.black),
              onPressed: () {},
              tooltip: 'الاشعارات',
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

  Widget _buildSearchBar(ActivityLogController controller) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      child: Container(
        height: 42,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(21),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Obx(() => TextField(
          controller: _searchController,
          focusNode: _searchFocusNode,
          textAlign: TextAlign.right,
          textDirection: TextDirection.rtl,
          onChanged: (value) {
            controller.searchActivities(value);
            setState(() {}); // إعادة بناء لزر الحذف واللون
          },
          style: const TextStyle(
            fontSize: 16,
            fontFamily: 'Cairo',
            color: Color(0xFF1A1A1A),
          ),
          decoration: InputDecoration(
            contentPadding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
            hintText: 'البحث في اسم النشاط أو وصفه...',
            hintStyle: const TextStyle(
              color: Color(0xFF9E9E9E),
              fontSize: 14,
              fontFamily: 'Cairo',
            ),
            prefixIcon: controller.searchQuery.value.isNotEmpty
                ? IconButton(
                    icon: const Icon(Icons.clear_rounded, color: Color(0xFF757575), size: 20),
                    onPressed: _clearSearch,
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
              borderRadius: BorderRadius.circular(25),
              borderSide: BorderSide.none,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(25),
              borderSide: BorderSide.none,
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(25),
              borderSide: const BorderSide(color: Color(0xFF2196F3), width: 2),
            ),
          ),
        )),
      ),
    );
  }
}
