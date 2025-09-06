import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../Core/app_styles.dart';
import '../../../Core/app_theme.dart';
import '../../../In_App_Purchase/In_App_Purchase_Service.dart';

class BottomSection extends StatelessWidget {
  final VoidCallback onForwardPressed;

  const BottomSection({
    Key? key,
    required this.onForwardPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isPortrait = MediaQuery.of(context).orientation == Orientation.portrait;

    return Container(
      height: isPortrait ? 104.h : 105.h,
      color: AppTheme.background1,
      padding: EdgeInsets.symmetric(horizontal: isPortrait ? 20.w : 10.w),
      child: isPortrait ? _buildPortraitLayout() : _buildLandscapeLayout(),
    );
  }

  // ---------------- Portrait Layout ----------------
  Widget _buildPortraitLayout() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Left side: Gendan køb + icon
        Row(
          children: [
            TextButton(
              onPressed: () {
                InAppPurchaseService().restorePurchases();
              },
              child: Text(
                "Gendan køb",
                style: AppTextStyles.large.copyWith(color: Colors.white),
              ),
            ),
            SizedBox(width: 2.w),
            Container(
              width: 30.w,
              height: 30.w,
              decoration: const BoxDecoration(
                color: AppTheme.primaryColor,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.arrow_forward, color: AppTheme.background1, size: 22),
            ),
          ],
        ),

        // Right side: Hvis du har login + icon
        Row(
          children: [
            Text(
              'Hvis du har login',
              style: AppTextStyles.large.copyWith(
                fontWeight: FontWeight.bold,
                color: AppTheme.primaryColor,
              ),
            ),
            SizedBox(width: 12.w),
            GestureDetector(
              onTap: onForwardPressed,
              child: Container(
                width: 35.w,
                height: 35.w,
                decoration: const BoxDecoration(
                  color: AppTheme.primaryColor,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.arrow_forward,
                  color: AppTheme.background1,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  // ---------------- Landscape Layout ----------------
  Widget _buildLandscapeLayout() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Left side: Gendan køb + icon
        Row(
          children: [
            TextButton(
              onPressed: () {
                InAppPurchaseService().restorePurchases();
              },
              child: Text(
                "Gendan køb",
                style: AppTextStyles.medium.copyWith(color: Colors.white),
              ),
            ),
            SizedBox(width: 2.w),
            Container(
              width: 22.w,
              height: 22.w,
              decoration: const BoxDecoration(
                color: AppTheme.primaryColor,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.arrow_forward, color: AppTheme.background1, size: 20),
            ),
          ],
        ),

        // Right side: Hvis du har login + icon
        Row(
          children: [
            Text(
              'Hvis du har login',
              style: AppTextStyles.medium.copyWith(
                fontWeight: FontWeight.bold,
                color: AppTheme.primaryColor,
              ),
            ),
            SizedBox(width: 10.w),
            GestureDetector(
              onTap: onForwardPressed,
              child: Container(
                width: 22.w,
                height: 22.w,
                decoration: const BoxDecoration(
                  color: AppTheme.primaryColor,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.arrow_forward,
                  color: AppTheme.background1,
                  size: 20,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
