import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../Controllers/Mobile_Controller.dart';
import '../../../../Core/app_styles.dart';
import '../../../../Core/app_theme.dart';

class HeaderSection extends StatelessWidget {
  HeaderSection({super.key});

  final MobileController controller = Get.put(MobileController());

  Future<void> _launchURL() async {
    final Uri url = Uri.parse('https://www.teoriundervisning.dk/');
    if (!await launchUrl(
      url,
      mode: LaunchMode.inAppWebView,
    )) {
      throw Exception('Could not launch $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    final isPortrait = MediaQuery.of(context).orientation == Orientation.portrait;

    return SafeArea(
      child: Container(
        color: AppTheme.background1,
        padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 20.h),
        child: isPortrait
        // Home Layout
            ? Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Logo
            Center(
              child: Image.asset(
                'assets/images/logo.png',
                height: 100.h,
                fit: BoxFit.contain,
              ),
            ),
            Text(
              'Vi sikrer, at du består din teoriprøve!',
              style: AppTextStyles.large.copyWith(
                fontWeight: FontWeight.bold,
                color: AppTheme.primaryColor,
              ),
            ),
            SizedBox(height: 20.h),
            Text(
              controller.headerText,
              style: AppTextStyles.small1.copyWith(
                color: AppTheme.primaryColor,
              ),
              textAlign: TextAlign.left,
            ),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: _launchURL,
                child: Text(
                  'Læs more',
                  style: AppTextStyles.large.copyWith(
                    color: AppTheme.primaryColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        )
        // Horizontal Layout
            : Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Logo
            Image.asset(
              'assets/images/logo.png',
              height: 75.h,
              fit: BoxFit.contain,
            ),
            SizedBox(width: 20.w),
            Expanded(
              child: Padding(
                padding: EdgeInsets.only(left: 28.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Vi sikrer, at du består din teoriprøve!  ',
                      style: AppTextStyles.small.copyWith(
                        fontWeight: FontWeight.w500,
                        color: AppTheme.primaryColor,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(width: 20.w),
            // Read more button
            TextButton(
              onPressed: _launchURL,
              child: Text(
                'Læs more',
                style: AppTextStyles.small.copyWith(
                  color: AppTheme.primaryColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
