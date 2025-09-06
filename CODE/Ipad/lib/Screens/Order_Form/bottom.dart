import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ipad/Core/app_styles.dart';
import 'package:ipad/Core/app_theme.dart';

class BottomSection extends StatelessWidget {
  final VoidCallback onForwardPressed;
  final bool isLoading;

  const BottomSection({
    Key? key,
    required this.onForwardPressed,
    required this.isLoading,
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
              mainAxisAlignment: MainAxisAlignment.end,
              children: [

                Row(
                  children: [
                    Text(
                      'Bestil adgang',
                      style: AppTextStyles.mediumBold.copyWith(
                        color: AppTheme.primaryColor,
                      ),
                    ),
                    SizedBox(width: 12.w),
                    GestureDetector(
                      onTap: isLoading ? null : onForwardPressed,
                      child: Container(
                        width: 30.w,
                        height: 30.w,
                        decoration: const BoxDecoration(
                          color: AppTheme.primaryColor,
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: isLoading
                              ? const SizedBox(
                            width: 16,
                            height: 16,
                            child: CircularProgressIndicator(
                              color: AppTheme.background1,
                              strokeWidth: 2,
                            ),
                          )
                              : const Icon(Icons.arrow_forward, color: AppTheme.background1),
                        ),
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
