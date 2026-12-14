import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../features/landing/domain/landing_destination.dart';
import '../../features/landing/domain/landing_tab.dart';
import '../theme/app_color_scheme.dart';
import '../theme/app_text_styles.dart';

/// Floating pill-shaped bottom navigation bar.
class PillNavBar extends StatelessWidget {
  const PillNavBar({
    super.key,
    required this.tabs,
    required this.currentDestination,
    required this.onTap,
  });

  final List<LandingTab> tabs;
  final LandingDestination currentDestination;
  final ValueChanged<LandingTab> onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return SafeArea(
      bottom: false,
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 12.w, vertical: 15.h),
        padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 8.w),
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: BorderRadius.circular(35.r),
          boxShadow: [
            BoxShadow(
              color: colors.shadow,
              blurRadius: 18,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Row(
          children: [
            for (final tab in tabs)
              Expanded(
                child: _Item(
                  tab: tab,
                  selected: tab.destination == currentDestination,
                  onTap: onTap,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _Item extends StatelessWidget {
  const _Item({required this.tab, required this.selected, required this.onTap});

  final LandingTab tab;
  final bool selected;
  final ValueChanged<LandingTab> onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final color = selected ? colors.primary : colors.textSecondary;
    return InkWell(
      onTap: () => onTap(tab),
      borderRadius: BorderRadius.circular(30.r),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: EdgeInsets.all(6.r),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: selected ? colors.primaryMuted() : Colors.transparent,
            ),
            child: Icon(tab.icon, color: color),
          ),
          Text(
            tab.label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles.paragraphSmall(context).copyWith(color: color),
          ),
        ],
      ),
    );
  }
}
