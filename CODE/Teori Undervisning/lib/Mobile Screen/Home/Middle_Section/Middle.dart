import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../Controllers/Mobile_Controller.dart';
import '../../../Core/app_theme.dart';
import '../../../Core/app_styles.dart';
import '../../../In_App_Purchase/In_App_Purchase_Service.dart';

class MiddleSection extends StatelessWidget {
  MiddleSection({super.key});

  final MobileController controller = Get.put(MobileController());

  @override
  Widget build(BuildContext context) {
    final isPortrait = MediaQuery.of(context).orientation == Orientation.portrait;

    return Container(
      color: AppTheme.background2,
      child: Transform.translate(
        offset: Offset(0, -10.h),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: isPortrait ? 30.w : 5.w),
          child: isPortrait ? _buildPortrait(context) : _buildLandscape(context),
        ),
      ),
    );
  }

  // ---------------- Portrait Layout ----------------
  Widget _buildPortrait(BuildContext context) {
    return Column(
      children: [
        // Car Section
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.asset(
                  'assets/icons/car.png',
                  height: 200.h,
                  width: 80.w,
                ),
                Transform.translate(
                  offset: Offset(0, -60.h),
                  child: Text(
                    controller.leftColumnTitle,
                    textAlign: TextAlign.center,
                    style: AppTextStyles.medium1.copyWith(
                      color: AppTheme.primaryColor,
                    ),
                  ),
                ),
              ],
            ),
            Spacer(),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                SizedBox(height: 60.h),
                _portraitButton(context, 980, '7 dages adgang 149 kr.'),
                SizedBox(height: 15.h),
                _portraitButton(context, 981, '30 dages adgang 299 kr.'),
                SizedBox(height: 15.h),
                _portraitButton(context, 982, '100 dages adgang 499 kr.'),
              ],
            ),
          ],
        ),

        SizedBox(height: 20.h),

        // Divider
        Container(
          width: double.infinity,
          height: 2.h,
          color: AppTheme.primaryColor,
          margin: EdgeInsets.symmetric(vertical: 20.h),
        ),

        // Bike Section
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.asset(
                  'assets/icons/bike.png',
                  height: 150.h,
                  width: 75.w,
                ),
                Transform.translate(
                  offset: Offset(0, -40.h),
                  child: Text(
                    controller.rightColumnTitle,
                    textAlign: TextAlign.center,
                    style: AppTextStyles.mediumBold.copyWith(
                      color: AppTheme.primaryColor,
                    ),
                  ),
                ),
              ],
            ),
            Spacer(),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                SizedBox(height: 30.h),
                _portraitButton(context, 983, '7 dages adgang 149 kr.'),
                SizedBox(height: 15.h),
                _portraitButton(context, 984, '30 dages adgang 299 kr'),
                SizedBox(height: 15.h),
                _portraitButton(context, 985, '100 dages adgang 499 kr.'),
                SizedBox(height: 50.h),
              ],
            ),
          ],
        ),
      ],
    );
  }

  Widget _portraitButton(BuildContext context, int id, String label) {
    return SizedBox(
      height: 40.h,
      child: Container(
        width: 220,
        decoration: BoxDecoration(
          color: AppTheme.primaryColor,
        ),
        child: TextButton(
          onPressed: () {
            InAppPurchaseService().handlePurchase(context, id);
          },
          style: TextButton.styleFrom(
            padding: EdgeInsets.symmetric(vertical: 8.h),
            foregroundColor: AppTheme.background2,
            textStyle: AppTextStyles.mediumBold,
          ),
          child: Text(label),
        ),
      ),
    );
  }

  // ---------------- Landscape Layout ----------------
  Widget _buildLandscape(BuildContext context) {
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Left (Car)
            Expanded(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Transform.translate(
                        offset: Offset(-2, 90.h),
                        child: Image.asset(
                          'assets/icons/car.png',
                          height: 80.h,
                          width: 80.w,
                        ),
                      ),
                      Transform.translate(
                        offset: Offset(28, 100.h),
                        child: Text(
                          controller.leftColumnTitle,
                          textAlign: TextAlign.center,
                          style: AppTextStyles.small.copyWith(
                            color: AppTheme.primaryColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      SizedBox(height: 50.h),
                      _landscapeButton(context, 980, '7 dages adgang 149 kr.'),
                      SizedBox(height: 25.h),
                      _landscapeButton(context, 981, '30 dages adgang 299 kr.'),
                      SizedBox(height: 25.h),
                      _landscapeButton(context, 982, '100 dages adgang 499 kr.'),
                    ],
                  ),
                ],
              ),
            ),

            // Divider
            Transform.translate(
              offset: Offset(10, 50.h),
              child: Container(
                width: 1.w,
                height: 200.h,
                color: AppTheme.primaryColor,
                margin: EdgeInsets.symmetric(horizontal: 10.w),
              ),
            ),

            // Right (Bike)
            Expanded(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Transform.translate(
                        offset: Offset(-2, 75.h),
                        child: Image.asset(
                          'assets/icons/bike.png',
                          height: 100.h,
                          width: 80.w,
                        ),
                      ),
                      Transform.translate(
                        offset: Offset(28, 75.h),
                        child: Text(
                          controller.rightColumnTitle,
                          textAlign: TextAlign.center,
                          style: AppTextStyles.small.copyWith(
                            color: AppTheme.primaryColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      SizedBox(height: 50.h),
                      _landscapeButton(context, 983, '7 dages adgang 149 kr.'),
                      SizedBox(height: 25.h),
                      _landscapeButton(context, 984, '30 dages adgang 299 kr'),
                      SizedBox(height: 25.h),
                      _landscapeButton(context, 985, '100 dages adgang 499 kr.'),
                      SizedBox(height: 20.h),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _landscapeButton(BuildContext context, int id, String label) {
    return SizedBox(
      height: 50.h,
      child: Container(
        width: 200,
        decoration: BoxDecoration(
          color: AppTheme.primaryColor,
        ),
        child: TextButton(
          onPressed: () {
            InAppPurchaseService().handlePurchase(context, id);
          },
          style: TextButton.styleFrom(
            padding: EdgeInsets.symmetric(vertical: 10.h),
            foregroundColor: AppTheme.background2,
            textStyle: AppTextStyles.small2,
          ),
          child: Text(label),
        ),
      ),
    );
  }
}
