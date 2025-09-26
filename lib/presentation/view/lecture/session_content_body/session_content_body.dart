import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/colors/main_colors.dart';
import '../../../../core/theme/text_styles.dart/styles.dart';

class SessionContentBody extends StatelessWidget {
  final List<bool> values;
  final void Function(int index, bool? val)? onChanged;
  final List<String> names;

  const SessionContentBody({
    super.key,
    required this.values,
    this.onChanged,
    required this.names,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemBuilder: (context, index) {
        return PremiumContentCheckRowWidget(
          value: index < values.length ? values[index] : false,
          onChanged: (val) => onChanged?.call(index, val),
          name: index < names.length ? names[index] : 'Item ${index + 1}',
          index: index,
        );
      },
      separatorBuilder: (context, index) => 8.ph,
      itemCount: names.length,
    );
  }
}

class PremiumContentCheckRowWidget extends StatelessWidget {
  final bool value;
  final void Function(bool? val)? onChanged;
  final String name;
  final int index;
  final IconData? icon;

  const PremiumContentCheckRowWidget({
    super.key,
    required this.value,
    required this.onChanged,
    required this.name,
    required this.index,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: () => onChanged?.call(!value),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 400),
          curve: Curves.easeInOutCubic,
          margin: EdgeInsets.symmetric(vertical: 2.h),
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 20.h),
          decoration: BoxDecoration(
            color: value
                ? MainColors.primary.withValues(alpha: 0.08)
                : Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: value
                  ? MainColors.primary.withValues(alpha: 0.3)
                  : const Color(0xFFE8E8E8), // Fixed: استخدام لون ثابت بدلاً من Colors.grey[150]
              width: value ? 2 : 1,
            ),
            boxShadow: [
              if (value) ...[
                // Colored shadow for selected items
                BoxShadow(
                  color: MainColors.primary.withValues(alpha: 0.2),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                  spreadRadius: -4,
                ),
              ],
              // Subtle shadow for all items
              BoxShadow(
                color: Colors.grey.withValues(alpha: 0.08),
                blurRadius: 10,
                offset: const Offset(0, 2),
                spreadRadius: 0,
              ),
            ],
          ),
          child: Row(
            children: [
              // Icon (optional)
              if (icon != null) ...[
                AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: value
                        ? MainColors.primary.withValues(alpha: 0.15)
                        : const Color(0xFFF5F5F5), // Fixed: استخدام لون ثابت
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    icon,
                    size: 20,
                    color: value
                        ? MainColors.primary
                        : const Color(0xFF757575), // Fixed: استخدام لون ثابت
                  ),
                ),
                16.pw,
              ],

              // Content
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title with enhanced typography
                    AnimatedDefaultTextStyle(
                      duration: const Duration(milliseconds: 200),
                      style: MainTextStyle.boldTextStyle(
                        fontSize: 17,
                        color: value
                            ? MainColors.primary
                            : const Color(0xFF212121), // Fixed: استخدام لون ثابت
                      ),
                      child: Text(name),
                    ),

                    6.ph,

                    // Dynamic status text
                    AnimatedOpacity(
                      duration: const Duration(milliseconds: 300),
                      opacity: 0.8,
                      child: AnimatedDefaultTextStyle(
                        duration: const Duration(milliseconds: 200),
                        style: MainTextStyle.mediumTextStyle(
                          fontSize: 14,
                          color: value
                              ? MainColors.primary.withValues(alpha: 0.8)
                              : const Color(0xFF757575), // Fixed: استخدام لون ثابت
                        ),
                        child: Row(
                          children: [
                            Icon(
                              value ? Icons.check_circle_outline : Icons.radio_button_unchecked,
                              size: 16,
                              color: value
                                  ? MainColors.primary.withValues(alpha: 0.8)
                                  : const Color(0xFFBDBDBD), // Fixed: استخدام لون ثابت
                            ),
                            6.pw,
                            Text(
                              value ? 'Active' : 'Inactive',
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Modern Toggle Switch Style
              AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                width: 50,
                height: 28,
                decoration: BoxDecoration(
                  color: value
                      ? MainColors.primary
                      : const Color(0xFFE0E0E0), // Fixed: استخدام لون ثابت
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: [
                    BoxShadow(
                      color: value
                          ? MainColors.primary.withValues(alpha: 0.3)
                          : const Color(0xFFBDBDBD).withValues(alpha: 0.3), // Fixed: استخدام لون ثابت
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: AnimatedAlign(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                  alignment: value
                      ? Alignment.centerRight
                      : Alignment.centerLeft,
                  child: Container(
                    width: 24,
                    height: 24,
                    margin: const EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.2),
                          blurRadius: 4,
                          offset: const Offset(0, 1),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Alternative approach using safe color access
class SafeColors {
  static Color get grey150 => const Color(0xFFE8E8E8);
  static Color get grey100 => const Color(0xFFF5F5F5);
  static Color get grey400 => const Color(0xFFBDBDBD);
  static Color get grey500 => const Color(0xFF757575);
  static Color get grey600 => const Color(0xFF757575);
  static Color get grey900 => const Color(0xFF212121);
}