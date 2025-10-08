import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:united_accredited_company_manager_app/core/routes/app_routes.dart';
import 'package:united_accredited_company_manager_app/core/services/controller/user_controller.dart';
import 'package:united_accredited_company_manager_app/core/theme/app_colors.dart';
// import '../../../theme/app_colors.dart';
import 'package:united_accredited_company_manager_app/core/utility/responsive_helper.dart';
import 'package:united_accredited_company_manager_app/core/utility/responsive_text.dart';
import 'package:united_accredited_company_manager_app/core/services/auth_service.dart';

// Navigation using routes - no direct page imports needed

/// Enhanced Animated Navigation Drawer Component
/// Provides smooth Material Design 3 animations and consistent functionality
class StandardNavigationDrawer extends StatefulWidget {
  final String currentRoute;

  const StandardNavigationDrawer({
    super.key,
    required this.currentRoute,
  });

  @override
  State<StandardNavigationDrawer> createState() => _StandardNavigationDrawerState();
}

class _StandardNavigationDrawerState extends State<StandardNavigationDrawer>
    with TickerProviderStateMixin {
  late AnimationController _headerAnimationController;
  late AnimationController _itemsAnimationController;
  late Animation<double> _headerAnimation;
  late Animation<double> _itemsAnimation;
  late List<Animation<Offset>> _itemSlideAnimations;

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
  }

  void _initializeAnimations() {
    // Header animation controller
    _headerAnimationController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
      lowerBound: 0.0,
      upperBound: 1.0,
    );

    // Items animation controller
    _itemsAnimationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
      lowerBound: 0.0,
      upperBound: 1.0,
    );

    // Header animations
    _headerAnimation = CurvedAnimation(
      parent: _headerAnimationController,
      curve: Curves.easeOutCubic,
    );

    // Items animations
    _itemsAnimation = CurvedAnimation(
      parent: _itemsAnimationController,
      curve: Curves.easeInOut,
    );

    // Individual item slide animations with staggered delays
    _itemSlideAnimations = List.generate(7, (index) {
      return Tween<Offset>(
        begin: const Offset(1.0, 0.0), // Slide from right (RTL)
        end: Offset.zero,
      ).animate(
        CurvedAnimation(
          parent: _itemsAnimationController,
          curve: Interval(
            index * 0.1, // Staggered delay
            0.8 + (index * 0.02),
            curve: Curves.easeOutCubic,
          ),
        ),
      );
    });

    // Start animations
    _startAnimations();
  }

  void _startAnimations() {
    Future.delayed(const Duration(milliseconds: 150), () {
      _headerAnimationController.forward();
    });

    Future.delayed(const Duration(milliseconds: 300), () {
      _itemsAnimationController.forward();
    });
  }

  @override
  void dispose() {
    _headerAnimationController.dispose();
    _itemsAnimationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final UserController userController = Get.find<UserController>();
    final bool isMobile = ResponsiveHelper.isMobile(context);
    final double avatarSize = ResponsiveHelper.getValue(context, 60, 70, 80);
    final double iconSize = ResponsiveHelper.getValue(context, 22, 24, 26);
    final double spacing = ResponsiveHelper.getValue(context, 8, 12, 16);

    return Drawer(
      width: isMobile ? null : 300,
      backgroundColor: AppColors.surface,
      elevation: 16,
      shadowColor: AppColors.shadowColor,
      surfaceTintColor: AppColors.primary.withValues(alpha: 0.05),
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: Material(
          color: AppColors.surface,
          child: ListView(
            padding: EdgeInsets.zero,
            children: <Widget>[
              // Animated Header
              AnimatedBuilder(
                animation: _headerAnimation,
                builder: (context, child) {
                  return Transform.scale(
                    scale: _headerAnimation.value.clamp(0.0, 1.0),
                    child: Opacity(
                      opacity: _headerAnimation.value.clamp(0.0, 1.0),
                      child: _buildEnhancedDrawerHeader(avatarSize, userController),
                    ),
                  );
                },
              ),

              const SizedBox(height: 8),
              
              // Animated Menu Items
              ..._buildAnimatedMenuItems(context, iconSize, spacing),

              const SizedBox(height: 16),
              
              // Animated Divider
              AnimatedBuilder(
                animation: _itemsAnimation,
                builder: (context, child) {
                  return Opacity(
                    opacity: _itemsAnimation.value.clamp(0.0, 1.0),
                    child: _buildDivider(),
                  );
                },
              ),
              
              const SizedBox(height: 8),
              
              // Animated Logout Button
              SlideTransition(
                position: _itemSlideAnimations[6],
                child: AnimatedBuilder(
                  animation: _itemsAnimation,
                  builder: (context, child) {
                    return Opacity(
                      opacity: _itemsAnimation.value.clamp(0.0, 1.0),
                      child: _buildDrawerItem(
                        context: context,
                        icon: Icons.logout_rounded,
                        title: 'تسجيل الخروج',
                        onTap: () => _handleLogout(context),
                        isSelected: false,
                        iconSize: iconSize,
                        spacing: spacing,
                        isLogout: true,
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> _buildAnimatedMenuItems(BuildContext context, double iconSize, double spacing) {
    final menuItems = [
      {
        'icon': Icons.dashboard_rounded,
        'title': 'لوحة التحكم',
        'route': '/dashboard',
        'currentRoute': 'dashboard',
      },
      {
        'icon': Icons.task_rounded,
        'title': 'إدارة المهام',
        'route': '/tasks',
        'currentRoute': 'tasks',
      },
      {
        'icon': Icons.people_rounded,
        'title': 'إدارة الموظفين',
        'route': '/employees',
        'currentRoute': 'employees',
      },
      {
        'icon': Icons.directions_car_rounded,
        'title': 'إدارة المركبات',
        'route': '/vehicles',
        'currentRoute': 'vehicles',
      },
      {
        'icon': Icons.analytics_rounded,
        'title': 'التقارير',
        'route': '/reports',
        'currentRoute': 'reports',
      },
      {
        'icon': Icons.history_edu_rounded,
        'title': 'سجل الأنشطة',
        'route': '/activity-log',
        'currentRoute': 'activity-log',
      },
    ];

    return menuItems.asMap().entries.map((entry) {
      final index = entry.key;
      final item = entry.value;
      
      return SlideTransition(
        position: _itemSlideAnimations[index],
        child: AnimatedBuilder(
          animation: _itemsAnimation,
          builder: (context, child) {
            return Opacity(
              opacity: _itemsAnimation.value.clamp(0.0, 1.0),
              child: _buildDrawerItem(
                context: context,
                icon: item['icon'] as IconData,
                title: item['title'] as String,
                onTap: () => item['currentRoute'] == 'activity-log' 
                    ? _navigateToActivityLog(context)
                    : _navigateToRoute(context, item['route'] as String),
                isSelected: widget.currentRoute == item['currentRoute'],
                iconSize: iconSize,
                spacing: spacing,
              ),
            );
          },
        ),
      );
    }).toList();
  }

  /// Builds enhanced drawer header with Material Design 3 styling and animations
  Widget _buildEnhancedDrawerHeader(double avatarSize, UserController userController) {
    return DrawerHeader(
      margin: EdgeInsets.zero,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: AppColors.primaryGradient,
          begin: Alignment.topRight, // RTL support
          end: Alignment.bottomLeft,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.2),
            blurRadius: 12,
            offset: const Offset(0, 6),
            spreadRadius: 0,
          ),
        ],
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          // Calculate available space and adjust sizes accordingly
          final availableHeight = constraints.maxHeight;
          final smallerAvatar = (avatarSize / 2) * 0.65;

          return Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              // User Avatar with enhanced Material Design 3 styling
              Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.2),
                    width: 2,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.1),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                      spreadRadius: 0,
                    ),
                  ],
                ),
                child: CircleAvatar(
                  backgroundImage: const AssetImage('assets/images/logo2.png'),
                  radius: smallerAvatar,
                  backgroundColor: AppColors.surface,
                ),
              ),

              SizedBox(height: availableHeight * 0.08),

              // User Name with Material Design 3 typography
              Flexible(
                child: AnimatedDefaultTextStyle(
                  duration: const Duration(milliseconds: 300),
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontFamily: 'Cairo',
                    height: 1.2,
                    letterSpacing: 0.5,
                  ),
                  child: ResponsiveText(
                    userController.user.value?.fullName ?? '---',
                    baseFontSize: 20,
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),

              SizedBox(height: availableHeight * 0.02),

              // User Role/Email with enhanced styling
              Flexible(
                child: AnimatedDefaultTextStyle(
                  duration: const Duration(milliseconds: 300),
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.85),
                    fontFamily: 'Cairo',
                    height: 1.1,
                    letterSpacing: 0.25,
                  ),
                  child: ResponsiveText(
                    userController.user.value?.email ?? '---',
                    baseFontSize: 14,
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  /// Builds individual drawer item with enhanced Material Design 3 styling and animations
  Widget _buildDrawerItem({
    required BuildContext context,
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    bool isSelected = false,
    required double iconSize,
    required double spacing,
    bool isLogout = false,
  }) {
    final Color backgroundColor = isSelected
        ? AppColors.primary.withValues(alpha: 0.12)
        : Colors.transparent;
    final Color textColor = isLogout
        ? AppColors.error
        : isSelected
            ? AppColors.primary
            : AppColors.onSurface;
    final Color iconColor = isLogout
        ? AppColors.error
        : isSelected
            ? AppColors.primary
            : AppColors.onSurface.withValues(alpha: 0.7);

    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: spacing,
        vertical: spacing / 4,
      ),
      child: Material(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(16),
        elevation: isSelected ? 2 : 0,
        shadowColor: AppColors.primary.withValues(alpha: 0.15),
        surfaceTintColor: isSelected 
            ? AppColors.primary.withValues(alpha: 0.05) 
            : Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () {
            // Add haptic feedback
            HapticFeedback.lightImpact();
            onTap();
          },
          splashColor: isLogout 
              ? AppColors.error.withValues(alpha: 0.1)
              : AppColors.primary.withValues(alpha: 0.1),
          highlightColor: isLogout 
              ? AppColors.error.withValues(alpha: 0.05)
              : AppColors.primary.withValues(alpha: 0.05),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeInOut,
            padding: EdgeInsets.symmetric(
              horizontal: spacing,
              vertical: spacing * 0.75,
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: isSelected
                  ? Border.all(
                      color: AppColors.primary.withValues(alpha: 0.2),
                      width: 1,
                    )
                  : null,
            ),
            child: Row(
              children: [
                // Animated Icon Container
                AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppColors.primary.withValues(alpha: 0.15)
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 150),
                    child: Icon(
                      icon,
                      color: iconColor,
                      size: iconSize,
                    ),
                  ),
                ),
                
                const SizedBox(width: 16),
                
                // Title with smooth text animation
                Expanded(
                  child: AnimatedDefaultTextStyle(
                    duration: const Duration(milliseconds: 200),
                    style: TextStyle(
                      color: textColor,
                      fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                      fontFamily: 'Cairo',
                      fontSize: 16,
                    ),
                    child: ResponsiveText(
                      title,
                      baseFontSize: 16,
                      textAlign: TextAlign.right,
                    ),
                  ),
                ),
                
                // Animated selection indicator
                AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                  width: isSelected ? 4 : 0,
                  height: isSelected ? 24 : 0,
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Builds Material Design 3 divider
  Widget _buildDivider() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
      height: 1,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.transparent,
            AppColors.outline.withValues(alpha: 0.3),
            Colors.transparent,
          ],
        ),
      ),
    );
  }

  /// Navigate to route with proper navigation
  void _navigateToRoute(BuildContext context, String route) {
    Navigator.of(context).pop(); // Close drawer
    Get.toNamed(route);
  }

  /// Navigate to Activity Log screen
  void _navigateToActivityLog(BuildContext context) {
    Navigator.of(context).pop(); // Close drawer
    Get.toNamed('/activity-log');
  }

  /// Handle settings navigation
  
  /// Handle logout
  void _handleLogout(BuildContext context) {
    Navigator.of(context).pop();
    Get.dialog(
      AlertDialog(
        title: const Text(
          'تسجيل الخروج',
          style: TextStyle(fontFamily: 'Cairo'),
          textDirection: TextDirection.rtl,
        ),
        content: const Text(
          'هل أنت متأكد من رغبتك في تسجيل الخروج؟',
          style: TextStyle(fontFamily: 'Cairo'),
          textDirection: TextDirection.rtl,
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text(
              'إلغاء',
              style: TextStyle(fontFamily: 'Cairo'),
            ),
          ),
          ElevatedButton(
            onPressed: () async {
              Get.back();
              await _performLogout();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            child: const Text(
              'تسجيل الخروج',
              style: TextStyle(fontFamily: 'Cairo'),
            ),
          ),
        ],
      ),
    );
  }

  /// Perform logout operation
  Future<void> _performLogout() async {
    try {
      // Get authentication service
      final authService = Get.find<AuthService>();

      // Show loading indicator
      Get.dialog(
        const Center(
          child: CircularProgressIndicator(),
        ),
        barrierDismissible: false,
      );

      // Perform logout
      await authService.signOut();

      // Close loading dialog
      Get.offAllNamed(AppRoutes.login);

      // Show success message
      Get.snackbar(
        'تسجيل الخروج',
        'تم تسجيل الخروج بنجاح',
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.green.withValues(alpha: 0.1),
        colorText: Colors.green.shade700,
        icon: const Icon(Icons.check_circle, color: Colors.green),
        duration: const Duration(seconds: 2),
        margin: const EdgeInsets.all(16),
        borderRadius: 12,
      );

      // Navigate to login screen
      await Future.delayed(const Duration(milliseconds: 500));
      Get.offAllNamed('/login');

    } catch (e) {
      // Close loading dialog if open
      if (Get.isDialogOpen ?? false) {
        Get.back();
      }

      // Show error message
      Get.snackbar(
        'خطأ',
        'حدث خطأ أثناء تسجيل الخروج',
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.red.withValues(alpha: 0.1),
        colorText: Colors.red.shade700,
        icon: const Icon(Icons.error, color: Colors.red),
        duration: const Duration(seconds: 3),
        margin: const EdgeInsets.all(16),
        borderRadius: 12,
      );
    }
  }
}
