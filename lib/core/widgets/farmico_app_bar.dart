import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../routing/app_route_names.dart';
import '../theme/app_color_scheme.dart';
import '../theme/app_text_styles.dart';

/// Top app bar shared by every tab.
class FarmicoAppBar extends StatelessWidget implements PreferredSizeWidget {
  const FarmicoAppBar({super.key, this.notificationCount = 0});
  final int notificationCount;

  @override
  Size get preferredSize => Size.fromHeight(76.h);

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return AppBar(
      toolbarHeight: 76.h,
      backgroundColor: colors.background,
      surfaceTintColor: Colors.transparent,
      // Replace with Image.asset('assets/logo.png', height: 48)
      title: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('FARMICO', style: AppTextStyles.headingMPrimary(context)),
          Text('World', style: AppTextStyles.labelM(context)),
        ],
      ),
      centerTitle: false,
      actions: [
        _action(
          context,
          Icons.person_outline,
          'Profile',
          () => context.push(AppRoutes.account),
        ),
        _action(
          context,
          Icons.notifications_none,
          'Notifications',
          () {},
          badge: notificationCount,
        ),
        _action(context, Icons.support_agent, 'Support', () {}),
        const SizedBox(width: 8),
      ],
    );
  }

  Widget _action(
    BuildContext context,
    IconData icon,
    String tooltip,
    VoidCallback onPressed, {
    int badge = 0,
  }) {
    final colors = context.colors;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Badge(
        isLabelVisible: badge > 0,
        label: Text('$badge'),
        backgroundColor: colors.badge,
        textColor: colors.badgeText,
        child: IconButton(
          tooltip: tooltip,
          onPressed: onPressed,
          icon: Icon(icon, color: colors.primary),
          style: IconButton.styleFrom(
            backgroundColor: colors.primaryMuted(alpha: 0.08),
          ),
        ),
      ),
    );
  }
}
