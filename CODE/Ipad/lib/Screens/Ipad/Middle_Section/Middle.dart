import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:ipad/Screens/In_App_Purchase/In_App_Purchase_Service.dart';
import 'package:ipad/Screens/Order_Form/Order_Form.dart';
import '../../../Controllers/Ipad_Controller.dart';
import '../../../Core/app_theme.dart';
import '../../../Core/app_styles.dart';


class MiddleSection extends StatelessWidget {
  MiddleSection({super.key});

  final IpadController controller = Get.put(IpadController());

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppTheme.background2,
      child: Transform.translate(
        offset: Offset(0, -10.h),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 50.w),
          child: Row(
            children: [
              // Left Column
              Expanded(
                child: Column(
                  children: [
                    Image.asset(
                      'assets/icons/car.png',
                      height: 180.h,
                      width: 100.w,
                    ),
                    SizedBox(height: 20.h),
                    Text(
                      controller.leftColumnTitle,
                      textAlign: TextAlign.center,
                      style: AppTextStyles.mediumBold.copyWith(
                        color: AppTheme.primaryColor,
                      ),
                    ),
                    SizedBox(height: 30.h),

                    SizedBox(
                      height: 61.h,
                      child: Container(
                        width: 220,
                        decoration: BoxDecoration(
                          color: AppTheme.primaryColor,
                        ),
                        child: TextButton(
                          onPressed: () {
                              final purchaseService = InAppPurchaseService();
                              purchaseService.handlePurchase(context, 980);
                          },
                          style: TextButton.styleFrom(
                            padding: EdgeInsets.symmetric(vertical: 8.h),
                            foregroundColor: AppTheme.background2,
                            textStyle: AppTextStyles.mediumBold,
                          ),
                          child: Text('7 dages adgang 149 kr.'),
                        ),
                      ),
                    ),
                    SizedBox(height: 30.h),

                    SizedBox(
                      height: 61.h,
                      child: Container(
                        width: 220,
                        decoration: BoxDecoration(
                          color: AppTheme.primaryColor,
                        ),
                        child: TextButton(
                          onPressed: () {
                            final purchaseService = InAppPurchaseService();
                            purchaseService.handlePurchase(context, 981);
                          },
                          style: TextButton.styleFrom(
                            padding: EdgeInsets.symmetric(vertical: 8.h),
                            foregroundColor: AppTheme.background2,
                            textStyle: AppTextStyles.mediumBold,
                          ),
                          child: Text('30 dages adgang 299 kr.'),
                        ),
                      ),
                    ),
                    SizedBox(height: 30.h),

                    SizedBox(
                      height: 61.h,
                      child: Container(
                        width: 220,
                        decoration: BoxDecoration(
                          color: AppTheme.primaryColor,
                        ),
                        child: TextButton(
                          onPressed: () {
                            final purchaseService = InAppPurchaseService();
                            purchaseService.handlePurchase(context, 982);
                          },
                          style: TextButton.styleFrom(
                            padding: EdgeInsets.symmetric(vertical: 8.h),
                            foregroundColor: AppTheme.background2,
                            textStyle: AppTextStyles.mediumBold,
                          ),
                          child: Text('100 dages adgang 499 kr.'),
                        ),
                      ),
                    ),
                    SizedBox(height: 100.h),
                  ],
                ),
              ),

              // Vertical Divider
              Padding(
                padding: EdgeInsets.only(top: 40.h),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 2.w,
                      height: 480.h,
                      color: AppTheme.primaryColor,
                      margin: EdgeInsets.symmetric(horizontal: 80.w),
                    ),
                  ],
                ),
              ),

              // Right Column
              Expanded(
                child: Column(
                  children: [
                    Image.asset(
                      'assets/icons/bike.png',
                      height: 180.h,
                      width: 100.w,
                    ),
                    SizedBox(height: 20.h),
                    Text(
                      controller.rightColumnTitle,
                      textAlign: TextAlign.center,
                      style: AppTextStyles.mediumBold.copyWith(
                        color: AppTheme.primaryColor,
                      ),
                    ),
                    SizedBox(height: 30.h),

                    SizedBox(
                      height: 61.h,
                      child: Container(
                        width: 220,
                        decoration: BoxDecoration(
                          color: AppTheme.primaryColor,
                        ),
                        child: TextButton(
                          onPressed: () {
                            final purchaseService = InAppPurchaseService();
                            purchaseService.handlePurchase(context, 983);
                          },
                          style: TextButton.styleFrom(
                            padding: EdgeInsets.symmetric(vertical: 8.h),
                            foregroundColor: AppTheme.background2,
                            textStyle: AppTextStyles.mediumBold,
                          ),
                          child: Text('7 dages adgang 149 kr.'),
                        ),
                      ),
                    ),
                    SizedBox(height: 30.h),

                    SizedBox(
                      height: 61.h,
                      child: Container(
                        width: 220,
                        decoration: BoxDecoration(
                          color: AppTheme.primaryColor,
                        ),
                        child: TextButton(
                          onPressed: () {
                            final purchaseService = InAppPurchaseService();
                            purchaseService.handlePurchase(context, 984);
                          },
                          style: TextButton.styleFrom(
                            padding: EdgeInsets.symmetric(vertical: 8.h),
                            foregroundColor: AppTheme.background2,
                            textStyle: AppTextStyles.mediumBold,
                          ),
                          child: Text('30 dages adgang 299 kr'),
                        ),
                      ),
                    ),
                    SizedBox(height: 30.h),

                    SizedBox(
                      height: 61.h,
                      child: Container(
                        width: 220,
                        decoration: BoxDecoration(
                          color: AppTheme.primaryColor,
                        ),
                        child: TextButton(
                          onPressed: () {
                            final purchaseService = InAppPurchaseService();
                            purchaseService.handlePurchase(context, 985);
                          },
                          style: TextButton.styleFrom(
                            padding: EdgeInsets.symmetric(vertical: 8.h),
                            foregroundColor: AppTheme.background2,
                            textStyle: AppTextStyles.mediumBold,
                          ),
                          child: Text('100 dages adgang 499 kr.'),
                        ),
                      ),
                    ),
                    SizedBox(height: 100.h),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
