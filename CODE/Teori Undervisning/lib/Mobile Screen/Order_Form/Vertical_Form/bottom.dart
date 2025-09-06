import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../Core/app_styles.dart';
import '../../../Core/app_theme.dart';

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
    final media = MediaQuery.of(context);
    final isPortrait = media.orientation == Orientation.portrait;
    final screenWidth = media.size.width;
    final isIpadLayout = screenWidth > 700;

    return Container(
      height: isPortrait ? 140.1.h : 125.h,
      color: AppTheme.background1,
      padding: EdgeInsets.symmetric(horizontal: isPortrait ? 20.w : 10.w),
      child: isPortrait
          ? _buildPortraitContent()
          : isIpadLayout
          ? _buildIpadLandscapeContent()
          : _buildMobileLandscapeContent(),
    );
  }

  /// Mobile Portrait Layout
  Widget _buildPortraitContent() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Expanded(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(
                'Videre til login',
                style: AppTextStyles.large.copyWith(
                  color: AppTheme.primaryColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(width: 16.w),
              GestureDetector(
                onTap: isLoading ? null : onForwardPressed,
                child: Container(
                  width: 40.w,
                  height: 40.w,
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
                        : const Icon(
                      Icons.arrow_forward,
                      color: AppTheme.background1,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  /// Mobile Landscape Layout
  Widget _buildMobileLandscapeContent() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Text(
          'Videre til login',
          style: AppTextStyles.large.copyWith(
            color: AppTheme.primaryColor,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(width: 10.w),
        GestureDetector(
          onTap: isLoading ? null : onForwardPressed,
          child: Container(
            width: 22.w,
            height: 22.w,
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
                  : const Icon(
                Icons.arrow_forward,
                color: AppTheme.background1,
                size: 25,
              ),
            ),
          ),
        ),
      ],
    );
  }

  /// iPad Layout
  Widget _buildIpadLandscapeContent() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Text(
          'Videre til login',
          style: AppTextStyles.small.copyWith(
            color: AppTheme.primaryColor,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(width: 16.w),
        GestureDetector(
          onTap: isLoading ? null : onForwardPressed,
          child: Container(
            width: 25.w,
            height: 25.w,
            decoration: const BoxDecoration(
              color: AppTheme.primaryColor,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: isLoading
                  ? const SizedBox(
                width: 18,
                height: 18,
                child: CircularProgressIndicator(
                  color: AppTheme.background1,
                  strokeWidth: 2,
                ),
              )
                  : const Icon(
                Icons.arrow_forward,
                color: AppTheme.background1,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
