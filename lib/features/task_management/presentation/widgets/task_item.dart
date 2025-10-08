// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:united_accredited_company_manager_app/features/task_management/presentation/dialogs/edit_task_form.dart';
// // import 'package:united_accredited_company_manager_app/features/task_management/presentation/model/task_sup.dart';
// import '../controllers/task_management_controller.dart';

// import '../dialogs/show_task_details_bottom_sheet.dart';
// class TaskItem extends StatefulWidget {
//   final Task task; // Now using Task from model/task_sup.dart

//   const TaskItem({
//     super.key,
//     required this.task,
//   });
  

//   @override
//   State<TaskItem> createState() => _TaskItemState();
// }

// class _TaskItemState extends State<TaskItem> with TickerProviderStateMixin {
//   late AnimationController _animationController;
//   late Animation<double> _scaleAnimation;

//   @override
//   void initState() {
//     super.initState();
//     _animationController = AnimationController(
//       duration: const Duration(milliseconds: 200),
//       vsync: this,
//     );
//     _scaleAnimation = Tween<double>(
//       begin: 1.0,
//       end: 0.98,
//     ).animate(CurvedAnimation(
//       parent: _animationController,
//       curve: Curves.easeInOut,
//     ));
//   }

//   @override
//   void dispose() {
//     _animationController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return AnimatedBuilder(
//       animation: _scaleAnimation,
//       builder: (context, child) {
//         return Transform.scale(
//           scale: _scaleAnimation.value,
//           child: _buildTaskCard(context),
//         );
//       },
//     );
//   }

//   Widget _buildTaskCard(BuildContext context) {
//     return Card(
//       margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//       elevation: 6,
//       shadowColor: Colors.black.withOpacity(0.15),
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(20),
//         side: BorderSide(
//           color: _getStatusColor().withOpacity(0.6),
//           width: 1.5,
//         ),
//       ),
//       child: Container(
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(20),
//           gradient: const LinearGradient(
//             begin: Alignment.topLeft,
//             end: Alignment.bottomRight,
//             colors: [Colors.white, Color(0xFFF8F9FA)],
//           ),
//         ),
//         child: InkWell(
//           borderRadius: BorderRadius.circular(20),
//           onTapDown: (_) => _animationController.forward(),
//           onTapUp: (_) => _animationController.reverse(),
//           onTapCancel: () => _animationController.reverse(),
//           child: Padding(
//             padding: const EdgeInsets.all(8),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.stretch,
//               children: [
//                 _buildTaskHeader(),
//                 const SizedBox(height: 6),
//                 _buildDateSection(),
//                 const SizedBox(height: 6),
//                 _buildElegantDivider(),
//                 const SizedBox(height: 6),
//                 _buildDescriptionSection(),
//                 const SizedBox(height: 6),
//                 _buildActionButtons(context),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Color _getStatusColor() {
//     switch (widget.task.status) {
//       case 'completed':
//         return const Color(0xFF4CAF50);
//       case 'canceled':
//         return const Color(0xFFF44336);
//       case 'assigned':
//         return const Color(0xFF2196F3);
//       default:
//         return const Color(0xFFFF9800);
//     }
//   }

//   Widget _buildTaskHeader() {
//     return Container(
//       padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
//       decoration: BoxDecoration(
//         color: _getStatusColor().withOpacity(0.2),
//         borderRadius: BorderRadius.circular(12),
//         border: Border.all(
//           color: _getStatusColor().withOpacity(0.4),
//           width: 1,
//         ),
//       ),
//       child: Row(
//         children: [
//           Expanded(
//             child: Text(
//               widget.task.title,
//               style: const TextStyle(
//                 fontSize: 20,
//                 fontWeight: FontWeight.bold,
//                 color: Color(0xFF1A1A1A),
//                 fontFamily: 'Cairo',
//                 height: 1.3,
//                 letterSpacing: 0.5,
//               ),
//               textAlign: TextAlign.center,
//               textDirection: TextDirection.rtl,
//             ),
//           ),
//           Container(
//             padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//             decoration: BoxDecoration(
//               color: _getStatusColor().withOpacity(0.1),
//               borderRadius: BorderRadius.circular(8),
//               border: Border.all(
//                 color: _getStatusColor().withOpacity(0.3),
//                 width: 1,
//               ),
//             ),
//             child: Text(
//               _getStatusText(),
//               style: TextStyle(
//                 fontSize: 12,
//                 fontWeight: FontWeight.bold,
//                 color: _getStatusColor(),
//                 fontFamily: 'Cairo',
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   String _getStatusText() {
//     switch (widget.task.status) {
//       case 'completed':
//         return 'منتهية';
//       case 'canceled':
//         return 'ملغاة';
//       case 'assigned':
//         return 'مخصصة';
//       default:
//         return 'قيد الانتظار';
//     }
//   }

//   String _formatDate(DateTime date) {
//     return '${date.day}/${date.month}/${date.year}';
//   }

//   Widget _buildDateSection() {
//     return Container(
//       padding: const EdgeInsets.all(4),
//       decoration: BoxDecoration(
//         color: const Color(0xFFF5F7FA),
//         borderRadius: BorderRadius.circular(16),
//         border: Border.all(color: const Color(0x1A000000), width: 2),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.04),
//             blurRadius: 8,
//             offset: const Offset(0, 2),
//           ),
//         ],
//       ),
//       child: Row(
//         children: [
//           Expanded(
//             child: _buildDateItem(
//               label: 'تاريخ الانشاء',
//               date: _formatDate(widget.task.createdAt),
//               icon: Icons.calendar_today_outlined,
//               color: const Color(0xFF2196F3),
//             ),
//           ),
//           Container(
//             width: 2,
//             height: 50,
//             decoration: BoxDecoration(
//               gradient: LinearGradient(
//                 begin: Alignment.topCenter,
//                 end: Alignment.bottomCenter,
//                 colors: [
//                   Colors.transparent,
//                   _getStatusColor().withOpacity(0.5),
//                   Colors.transparent,
//                 ],
//               ),
//             ),
//           ),
//           Expanded(
//             child: _buildDateItem(
//               label: 'آخر موعد',
//               date: _formatDate(widget.task.dueDate),
//               icon: Icons.schedule_outlined,
//               color: widget.task.isOverdue 
//                   ? const Color(0xFFF44336)
//                   : const Color(0xFFFF6B35),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildDateItem({
//     required String label,
//     required String date,
//     required IconData icon,
//     required Color color,
//   }) {
//     return Column(
//       children: [
//         Container(
//           padding: const EdgeInsets.all(6),
//           decoration: BoxDecoration(
//             color: color.withOpacity(0.1),
//             borderRadius: BorderRadius.circular(10),
//           ),
//           child: Icon(icon, size: 18, color: color),
//         ),
//         const SizedBox(height: 4),
//         Text(
//           label,
//           style: TextStyle(
//             fontSize: 12,
//             fontWeight: FontWeight.w600,
//             color: color,
//             fontFamily: 'Cairo',
//           ),
//           textAlign: TextAlign.center,
//         ),
//         const SizedBox(height: 2),
//         Text(
//           date,
//           style: const TextStyle(
//             fontSize: 14,
//             fontWeight: FontWeight.w500,
//             color: Color(0xFF424242),
//             fontFamily: 'Cairo',
//           ),
//           textAlign: TextAlign.center,
//         ),
//       ],
//     );
//   }

//   Widget _buildElegantDivider() {
//     return Container(
//       height: 2,
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(1),
//         gradient: LinearGradient(
//           colors: [
//             Colors.transparent,
//             _getStatusColor().withOpacity(0.6),
//             Colors.transparent,
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildDescriptionSection() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.stretch,
//       children: [
//         Container(
//           padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//           decoration: BoxDecoration(
//             gradient: LinearGradient(
//               colors: [
//                 _getStatusColor().withOpacity(0.1),
//                 _getStatusColor().withOpacity(0.2),
//               ],
//             ),
//             borderRadius: BorderRadius.circular(10),
//             border: Border.all(
//               color: _getStatusColor().withOpacity(0.3),
//               width: 1,
//             ),
//           ),
//           child: const Text(
//             'وصف المهمة',
//             style: TextStyle(
//               fontSize: 16,
//               fontWeight: FontWeight.bold,
//               color: Color(0xFF2196F3),
//               fontFamily: 'Cairo',
//             ),
//             textAlign: TextAlign.center,
//           ),
//         ),
//         const SizedBox(height: 6),
//         Container(
//           padding: const EdgeInsets.all(6),
//           decoration: BoxDecoration(
//             color: Colors.white,
//             borderRadius: BorderRadius.circular(16),
//             border: Border.all(color: const Color(0x1A000000), width: 2),
//             boxShadow: [
//               BoxShadow(
//                 color: Colors.black.withOpacity(0.04),
//                 blurRadius: 8,
//                 offset: const Offset(0, 2),
//               ),
//             ],
//           ),
//           child: Text(
//             widget.task.description,
//             style: const TextStyle(
//               fontSize: 14,
//               color: Color(0xFF424242),
//               fontFamily: 'Cairo',
//               height: 1.8,
//               letterSpacing: 0.3,
//             ),
//             textAlign: TextAlign.right,
//             textDirection: TextDirection.rtl,
//             maxLines: 4,
//             overflow: TextOverflow.ellipsis,
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildActionButtons(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
//       decoration: BoxDecoration(
//         color: const Color(0xFFF8F9FA),
//         borderRadius: BorderRadius.circular(16),
//         border: Border.all(color: const Color(0xFFE1E5E9), width: 1),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.04),
//             blurRadius: 8,
//             offset: const Offset(0, 2),
//           ),
//         ],
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//         children: [
//           if (widget.task.status != 'completed' && widget.task.status != 'canceled')
//             _buildIconButton(
//               icon: Icons.edit_rounded,
//               color: const Color(0xFF2196F3),
//               backgroundColor: const Color(0xFF2196F3).withOpacity(0.1),
//               tooltip: 'تعديل المهمة',
//               onPressed: () {
//                 showDialog(
//                   context: context,
//                   builder: (context) => EditTaskFormDialog(
//                     task: widget.task,
//                   ),
//                 );
//               },
//             ),
//           _buildIconButton(
//             icon: Icons.visibility_rounded,
//             color: const Color(0xFF4CAF50),
//             backgroundColor: const Color(0xFF4CAF50).withOpacity(0.1),
//             tooltip: 'عرض التفاصيل',
//             onPressed: () {
//               showTaskDetailsBottomSheet(
//                 context,
//                 task: widget.task,
//               );
//             },
//           ),
//           _buildIconButton(
//             icon: Icons.info_rounded,
//             color: const Color(0xFFFF9800),
//             backgroundColor: const Color(0xFFFF9800).withOpacity(0.1),
//             tooltip: 'تفاصيل إضافية',
//             onPressed: () => _showTaskInfoDialog(context),
//           ),
//           if (widget.task.status != 'completed' && widget.task.status != 'canceled')
//             _buildIconButton(
//               icon: Icons.delete_rounded,
//               color: const Color(0xFFF44336),
//               backgroundColor: const Color(0xFFF44336).withOpacity(0.1),
//               tooltip: 'حذف المهمة',
//               onPressed: () => _showDeleteConfirmationDialog(context),
//             ),
//         ],
//       ),
//     );
//   }

//   Widget _buildIconButton({
//     required IconData icon,
//     required Color color,
//     required Color backgroundColor,
//     required String tooltip,
//     required VoidCallback onPressed,
//   }) {
//     return Tooltip(
//       message: tooltip,
//       textStyle: const TextStyle(fontSize: 12, fontFamily: 'Cairo', color: Colors.white),
//       decoration: BoxDecoration(
//         color: Colors.black87,
//         borderRadius: BorderRadius.circular(8),
//       ),
//       child: Container(
//         width: 36,
//         height: 36,
//         decoration: BoxDecoration(
//           color: backgroundColor,
//           borderRadius: BorderRadius.circular(12),
//           border: Border.all(color: color.withOpacity(0.2), width: 1),
//           boxShadow: [
//             BoxShadow(
//               color: color.withOpacity(0.15),
//               blurRadius: 4,
//               offset: const Offset(0, 2),
//             ),
//           ],
//         ),
//         child: Material(
//           color: Colors.transparent,
//           child: InkWell(
//             onTap: onPressed,
//             borderRadius: BorderRadius.circular(12),
//             splashColor: color.withOpacity(0.2),
//             highlightColor: color.withOpacity(0.1),
//             child: Center(
//               child: Icon(icon, size: 18, color: color),
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   void _showTaskInfoDialog(BuildContext context) {
//     showDialog(
//       context: context,
//       barrierDismissible: true,
//       builder: (context) => Dialog(
//         backgroundColor: Colors.transparent,
//         child: Container(
//           width: MediaQuery.of(context).size.width * 0.9,
//           constraints: const BoxConstraints(maxWidth: 400),
//           decoration: BoxDecoration(
//             gradient: const LinearGradient(
//               colors: [Colors.white, Color(0xFFF8F9FA)],
//             ),
//             borderRadius: BorderRadius.circular(20),
//             border: Border.all(color: const Color(0xFFFF9800), width: 2),
//             boxShadow: [
//               BoxShadow(
//                 color: const Color(0xFFFF9800).withOpacity(0.25),
//                 blurRadius: 15,
//                 offset: const Offset(0, 8),
//               ),
//             ],
//           ),
//           child: Directionality(
//             textDirection: TextDirection.rtl,
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 _buildEnhancedDialogHeader(),
//                 Flexible(
//                   child: SingleChildScrollView(
//                     padding: const EdgeInsets.all(12),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.stretch,
//                       children: [
//                         _buildTaskDetailsCard(),
//                         const SizedBox(height: 12),
//                         _buildDateInformationCard(),
//                         const SizedBox(height: 12),
//                         _buildAssignedInfoCard(),
//                         const SizedBox(height: 16),
//                         _buildCloseButton(context),
//                       ],
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildEnhancedDialogHeader() {
//     return Container(
//       decoration: const BoxDecoration(
//         gradient: LinearGradient(colors: [Color(0xFFFF9800), Color(0xFFFFB74D)]),
//         borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//       ),
//       child: Column(
//         children: [
//           Container(
//             padding: const EdgeInsets.only(top: 12, bottom: 8),
//             child: Center(
//               child: Container(
//                 width: 36,
//                 height: 4,
//                 decoration: BoxDecoration(
//                   color: Colors.white.withOpacity(0.8),
//                   borderRadius: BorderRadius.circular(2),
//                 ),
//               ),
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
//             child: Row(
//               children: [
//                 Container(
//                   padding: const EdgeInsets.all(12),
//                   decoration: BoxDecoration(
//                     color: Colors.white.withOpacity(0.2),
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: const Icon(Icons.info_rounded, color: Colors.white, size: 24),
//                 ),
//                 const SizedBox(width: 16),
//                 const Expanded(
//                   child: Text(
//                     'معلومات المهمة',
//                     style: TextStyle(
//                       fontSize: 20,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.white,
//                       fontFamily: 'Cairo',
//                     ),
//                     textAlign: TextAlign.right,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildTaskDetailsCard() {
//     return Container(
//       padding: const EdgeInsets.all(8),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(16),
//         border: Border.all(color: const Color(0xFFE1E5E9), width: 1.5),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.05),
//             blurRadius: 8,
//             offset: const Offset(0, 2),
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.stretch,
//         children: [
//           Container(
//             padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//             decoration: BoxDecoration(
//               gradient: LinearGradient(
//                 colors: [
//                   const Color(0xFF4CAF50).withOpacity(0.1),
//                   const Color(0xFF81C784).withOpacity(0.1),
//                 ],
//               ),
//               borderRadius: BorderRadius.circular(8),
//             ),
//             child: const Row(
//               children: [
//                 Icon(Icons.details_rounded, color: Color(0xFF4CAF50), size: 16),
//                 SizedBox(width: 8),
//                 Text(
//                   'معلومات المهمة',
//                   style: TextStyle(
//                     fontSize: 14,
//                     fontWeight: FontWeight.bold,
//                     color: Color(0xFF4CAF50),
//                     fontFamily: 'Cairo',
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           const SizedBox(height: 8),
//           _buildEnhancedInfoRow(
//             icon: Icons.fingerprint_rounded,
//             iconColor: const Color(0xFF9C27B0),
//             label: 'معرف المهمة',
//             value: widget.task.id?.toString() ?? 'غير معروف',
//           ),
//           const SizedBox(height: 6),
//           _buildEnhancedInfoRow(
//             icon: Icons.location_on_rounded,
//             iconColor: const Color(0xFFF44336),
//             label: 'موقع الالتقاط',
//             value: widget.task.pickupLocation?.name ?? 'غير محدد',
//           ),
//           const SizedBox(height: 6),
//           _buildEnhancedInfoRow(
//             icon: Icons.location_on_rounded,
//             iconColor: const Color(0xFF2196F3),
//             label: 'موقع التسليم',
//             value: widget.task.dropoffLocation?.name ?? 'غير محدد',
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildDateInformationCard() {
//     return Container(
//       padding: const EdgeInsets.all(8),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(16),
//         border: Border.all(color: const Color(0xFFE1E5E9), width: 1.5),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.05),
//             blurRadius: 8,
//             offset: const Offset(0, 2),
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.stretch,
//         children: [
//           Container(
//             padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//             decoration: BoxDecoration(
//               gradient: LinearGradient(
//                 colors: [
//                   const Color(0xFF2196F3).withOpacity(0.1),
//                   const Color(0xFF64B5F6).withOpacity(0.1),
//                 ],
//               ),
//               borderRadius: BorderRadius.circular(8),
//             ),
//             child: const Row(
//               children: [
//                 Icon(Icons.schedule_rounded, color: Color(0xFF2196F3), size: 16),
//                 SizedBox(width: 8),
//                 Text(
//                   'تواريخ المهمة',
//                   style: TextStyle(
//                     fontSize: 14,
//                     fontWeight: FontWeight.bold,
//                     color: Color(0xFF2196F3),
//                     fontFamily: 'Cairo',
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           const SizedBox(height: 8),
//           _buildEnhancedInfoRow(
//             icon: Icons.play_circle_outline_rounded,
//             iconColor: const Color(0xFF4CAF50),
//             label: 'تاريخ البداية',
//             value: _formatDate(widget.task.createdAt),
//           ),
//           const SizedBox(height: 6),
//           _buildEnhancedInfoRow(
//             icon: Icons.stop_circle_outlined,
//             iconColor: const Color(0xFFFF6B35),
//             label: 'تاريخ النهاية',
//             value: _formatDate(widget.task.dueDate),
//           ),
//           if (widget.task.canceledDate != null) ...[
//             const SizedBox(height: 6),
//             _buildEnhancedInfoRow(
//               icon: Icons.cancel_outlined,
//               iconColor: const Color(0xFFF44336),
//               label: 'تاريخ الإلغاء',
//               value: _formatDate(widget.task.canceledDate!),
//             ),
//           ],
//         ],
//       ),
//     );
//   }

//   Widget _buildAssignedInfoCard() {
//     return Container(
//       padding: const EdgeInsets.all(8),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(16),
//         border: Border.all(color: const Color(0xFFE1E5E9), width: 1.5),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.05),
//             blurRadius: 8,
//             offset: const Offset(0, 2),
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.stretch,
//         children: [
//           Container(
//             padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//             decoration: BoxDecoration(
//               gradient: LinearGradient(
//                 colors: [
//                   const Color(0xFF9C27B0).withOpacity(0.1),
//                   const Color(0xFFBA68C8).withOpacity(0.1),
//                 ],
//               ),
//               borderRadius: BorderRadius.circular(8),
//             ),
//             child: const Row(
//               children: [
//                 Icon(Icons.people_alt_rounded, color: Color(0xFF9C27B0), size: 16),
//                 SizedBox(width: 8),
//                 Text(
//                   'معلومات التعيين',
//                   style: TextStyle(
//                     fontSize: 14,
//                     fontWeight: FontWeight.bold,
//                     color: Color(0xFF9C27B0),
//                     fontFamily: 'Cairo',
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           const SizedBox(height: 8),
//           _buildEnhancedInfoRow(
//             icon: Icons.person_outline_rounded,
//             iconColor: const Color(0xFF2196F3),
//             label: 'تم تعيينها بواسطة',
//             value: widget.task.assignedByName ?? 'غير معين',
//           ),
//           const SizedBox(height: 6),
//           _buildEnhancedInfoRow(
//             icon: Icons.person_pin_rounded,
//             iconColor: const Color(0xFF4CAF50),
//             label: 'تم تعيينها لـ',
//             value: widget.task.assignedToName ?? 'غير معين',
//           ),
//           const SizedBox(height: 6),
//           _buildEnhancedInfoRow(
//             icon: Icons.person_add_rounded,
//             iconColor: const Color(0xFFFF9800),
//             label: 'تم إنشاؤها بواسطة',
//             value: widget.task.createdByManagerName ?? 'غير معروف',
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildEnhancedInfoRow({
//     required IconData icon,
//     required Color iconColor,
//     required String label,
//     required String value,
//   }) {
//     return Row(
//       children: [
//         Container(
//           padding: const EdgeInsets.all(6),
//           decoration: BoxDecoration(
//             color: iconColor.withOpacity(0.1),
//             borderRadius: BorderRadius.circular(8),
//             border: Border.all(color: iconColor.withOpacity(0.2), width: 1),
//           ),
//           child: Icon(icon, size: 14, color: iconColor),
//         ),
//         const SizedBox(width: 8),
//         Expanded(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 label,
//                 style: TextStyle(
//                   fontSize: 12,
//                   fontWeight: FontWeight.w600,
//                   color: iconColor,
//                   fontFamily: 'Cairo',
//                 ),
//               ),
//               const SizedBox(height: 1),
//               Text(
//                 value,
//                 style: const TextStyle(
//                   fontSize: 14,
//                   fontWeight: FontWeight.w500,
//                   color: Color(0xFF424242),
//                   fontFamily: 'Cairo',
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildCloseButton(BuildContext context) {
//     return Container(
//       decoration: BoxDecoration(
//         gradient: const LinearGradient(colors: [Color(0xFF2196F3), Color(0xFF64B5F6)]),
//         borderRadius: BorderRadius.circular(12),
//         boxShadow: [
//           BoxShadow(
//             color: const Color(0xFF2196F3).withOpacity(0.3),
//             blurRadius: 8,
//             offset: const Offset(0, 4),
//           ),
//         ],
//       ),
//       child: ElevatedButton.icon(
//         onPressed: () => Navigator.pop(context),
//         icon: const Icon(Icons.close_rounded, size: 18),
//         label: const Text(
//           'إغلاق',
//           style: TextStyle(
//             fontSize: 16,
//             fontWeight: FontWeight.w600,
//             fontFamily: 'Cairo',
//           ),
//         ),
//         style: ElevatedButton.styleFrom(
//           backgroundColor: Colors.transparent,
//           foregroundColor: Colors.white,
//           elevation: 0,
//           padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
//           shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//         ),
//       ),
//     );
//   }

//   void _showDeleteConfirmationDialog(BuildContext context) {
//     showDialog(
//       context: context,
//       barrierDismissible: false,
//       builder: (context) => Dialog(
//         backgroundColor: Colors.transparent,
//         child: Container(
//           width: MediaQuery.of(context).size.width * 0.9,
//           constraints: const BoxConstraints(maxWidth: 400),
//           decoration: BoxDecoration(
//             gradient: const LinearGradient(
//               colors: [Colors.white, Color(0xFFFFF5F5)],
//             ),
//             borderRadius: BorderRadius.circular(20),
//             border: Border.all(color: const Color(0xFFF44336), width: 2),
//             boxShadow: [
//               BoxShadow(
//                 color: const Color(0xFFF44336).withOpacity(0.25),
//                 blurRadius: 15,
//                 offset: const Offset(0, 8),
//               ),
//             ],
//           ),
//           child: Directionality(
//             textDirection: TextDirection.rtl,
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 _buildWarningDialogHeader(),
//                 Padding(
//                   padding: const EdgeInsets.all(24),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.stretch,
//                     children: [
//                       _buildWarningContent(),
//                       const SizedBox(height: 24),
//                       _buildWarningDivider(),
//                       const SizedBox(height: 20),
//                       _buildWarningActionButtons(context),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildWarningDialogHeader() {
//     return Container(
//       decoration: const BoxDecoration(
//         gradient: LinearGradient(colors: [Color(0xFFF44336), Color(0xFFE57373)]),
//         borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//       ),
//       child: Column(
//         children: [
//           Container(
//             padding: const EdgeInsets.only(top: 12, bottom: 8),
//             child: Center(
//               child: Container(
//                 width: 36,
//                 height: 4,
//                 decoration: BoxDecoration(
//                   color: Colors.white.withOpacity(0.8),
//                   borderRadius: BorderRadius.circular(2),
//                 ),
//               ),
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
//             child: Row(
//               children: [
//                 Container(
//                   padding: const EdgeInsets.all(12),
//                   decoration: BoxDecoration(
//                     color: Colors.white.withOpacity(0.2),
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: const Icon(Icons.warning_amber_rounded, color: Colors.white, size: 24),
//                 ),
//                 const SizedBox(width: 16),
//                 const Expanded(
//                   child: Text(
//                     'تحذير - حذف المهمة',
//                     style: TextStyle(
//                       fontSize: 20,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.white,
//                       fontFamily: 'Cairo',
//                     ),
//                     textAlign: TextAlign.right,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildWarningContent() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.stretch,
//       children: [
//         Container(
//           padding: const EdgeInsets.all(16),
//           decoration: BoxDecoration(
//             color: const Color(0xFFF44336).withOpacity(0.05),
//             borderRadius: BorderRadius.circular(12),
//             border: Border.all(
//               color: const Color(0xFFF44336).withOpacity(0.2),
//               width: 1,
//             ),
//           ),
//           child: Row(
//             children: [
//               Container(
//                 padding: const EdgeInsets.all(8),
//                 decoration: BoxDecoration(
//                   color: const Color(0xFFF44336).withOpacity(0.1),
//                   borderRadius: BorderRadius.circular(8),
//                 ),
//                 child: const Icon(
//                   Icons.delete_forever_rounded,
//                   color: Color(0xFFF44336),
//                   size: 20,
//                 ),
//               ),
//               const SizedBox(width: 12),
//               const Expanded(
//                 child: Text(
//                   'هل أنت متأكد من رغبتك في حذف هذه المهمة؟',
//                   style: TextStyle(
//                     fontSize: 16,
//                     fontWeight: FontWeight.bold,
//                     color: Color(0xFFF44336),
//                     fontFamily: 'Cairo',
//                   ),
//                   textAlign: TextAlign.right,
//                 ),
//               ),
//             ],
//           ),
//         ),
//         const SizedBox(height: 16),
//         Container(
//           padding: const EdgeInsets.all(12),
//           decoration: BoxDecoration(
//             color: const Color(0xFFFFF3E0),
//             borderRadius: BorderRadius.circular(8),
//             border: Border.all(
//               color: const Color(0xFFFF9800).withOpacity(0.3),
//               width: 1,
//             ),
//           ),
//           child: Row(
//             children: [
//               const Icon(
//                 Icons.info_outline_rounded,
//                 color: Color(0xFFFF9800),
//                 size: 16,
//               ),
//               const SizedBox(width: 8),
//               const Expanded(
//                 child: Text(
//                   'لا يمكن التراجع عن هذا الإجراء بعد تأكيد الحذف',
//                   style: TextStyle(
//                     fontSize: 14,
//                     fontWeight: FontWeight.w500,
//                     color: Color(0xFFE65100),
//                     fontFamily: 'Cairo',
//                   ),
//                   textAlign: TextAlign.right,
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildWarningDivider() {
//     return Container(
//       height: 2,
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(1),
//         gradient: LinearGradient(
//           colors: [
//             Colors.transparent,
//             const Color(0xFFF44336).withOpacity(0.3),
//             const Color(0xFFF44336).withOpacity(0.6),
//             const Color(0xFFF44336).withOpacity(0.3),
//             Colors.transparent,
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildWarningActionButtons(BuildContext context) {
//     return Row(
//       children: [
//         Expanded(
//           child: OutlinedButton.icon(
//             onPressed: () => Navigator.pop(context),
//             icon: const Icon(Icons.close_rounded, size: 18),
//             label: const Text(
//               'إلغاء',
//               style: TextStyle(
//                 fontSize: 16,
//                 fontWeight: FontWeight.w600,
//                 fontFamily: 'Cairo',
//               ),
//             ),
//             style: OutlinedButton.styleFrom(
//               foregroundColor: const Color(0xFF757575),
//               side: const BorderSide(color: Color(0xFFBDBDBD), width: 1.5),
//               padding: const EdgeInsets.symmetric(vertical: 14),
//               shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//             ),
//           ),
//         ),
//         const SizedBox(width: 16),
//         Expanded(
//           child: Container(
//             decoration: BoxDecoration(
//               gradient: const LinearGradient(
//                 colors: [Color(0xFFF44336), Color(0xFFD32F2F)],
//               ),
//               borderRadius: BorderRadius.circular(12),
//               boxShadow: [
//                 BoxShadow(
//                   color: const Color(0xFFF44336).withOpacity(0.4),
//                   blurRadius: 8,
//                   offset: const Offset(0, 4),
//                 ),
//               ],
//             ),
//             child: ElevatedButton.icon(
//               onPressed: () {
//                 Navigator.pop(context);
//                 _deleteTask();
//               },
//               icon: const Icon(Icons.delete_rounded, size: 18),
//               label: const Text(
//                 'حذف المهمة',
//                 style: TextStyle(
//                   fontSize: 16,
//                   fontWeight: FontWeight.w600,
//                   fontFamily: 'Cairo',
//                 ),
//               ),
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: Colors.transparent,
//                 foregroundColor: Colors.white,
//                 elevation: 0,
//                 padding: const EdgeInsets.symmetric(vertical: 14),
//                 shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//               ),
//             ),
//           ),
//         ),
//       ],
//     );
//   }

//   void _deleteTask() async {
//     final controller = Get.find<TaskManagementController>();
//     if (widget.task.id != null) {
//       await controller.deleteTask(widget.task.id!);
//     }
//   }
// }