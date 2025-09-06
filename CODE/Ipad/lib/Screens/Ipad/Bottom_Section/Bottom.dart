import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ipad/Core/app_styles.dart';
import 'package:ipad/Core/app_theme.dart';

class BottomSection extends StatelessWidget {
  final VoidCallback onBackPressed;
  final VoidCallback onForwardPressed;

  const BottomSection({
    Key? key,
    required this.onBackPressed,
    required this.onForwardPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 193.9.h,
      color: AppTheme.background1,
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Left side (Back Button + Text)
                Row(
                  children: [
                    GestureDetector(
                      onTap: onBackPressed,
                      child: Container(
                        width: 30.w,
                        height: 30.w,
                        decoration: const BoxDecoration(
                          color: AppTheme.primaryColor,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.arrow_back, color: AppTheme.background1),
                      ),
                    ),
                    SizedBox(width: 12.w),
                    Text(
                      'Gratis Mikroprøve',
                      style: AppTextStyles.mediumBold.copyWith(
                        color: AppTheme.primaryColor,
                      ),
                    ),
                  ],
                ),

                // Right side (Text + Forward Button)
                Row(
                  children: [
                    Text(
                      'Hvis du har login',
                      style: AppTextStyles.mediumBold.copyWith(
                        color: AppTheme.primaryColor,
                      ),
                    ),
                    SizedBox(width: 12.w),
                    GestureDetector(
                      onTap: onForwardPressed,
                      child: Container(
                        width: 30.w,
                        height: 30.w,
                        decoration: const BoxDecoration(
                          color: AppTheme.primaryColor,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.arrow_forward, color: AppTheme.background1),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
