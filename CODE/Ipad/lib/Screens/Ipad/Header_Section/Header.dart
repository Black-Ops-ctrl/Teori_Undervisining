import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../Controllers/Ipad_Controller.dart';
import '../../../Core/app_styles.dart';
import '../../../Core/app_theme.dart';

class HeaderSection extends StatelessWidget {
  HeaderSection({super.key});

  final IpadController controller = Get.put(IpadController());

  Future<void> _launchURL() async {
    final Uri url = Uri.parse('https://teoriundervisning.dk');
    if (!await launchUrl(
      url,
      mode: LaunchMode.inAppWebView,
    )) {
      throw Exception('Could not launch $url');
    }
  }


  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        color: AppTheme.background1,
        padding: EdgeInsets.symmetric(horizontal: 30.w, vertical: 40.h),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Logo Image
            Image.asset(
              'assets/images/logo.png',
              height: 200.h,
              fit: BoxFit.contain,
            ),
            SizedBox(width: 220.w),

            // Text and Button
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: 'Vi sikrer, at du består din teoriprøve!\n\n',
                          style: AppTextStyles.large.copyWith(
                            fontWeight: FontWeight.bold,
                            color: AppTheme.primaryColor,
                          ),
                        ),
                        TextSpan(
                          text:
                          'Du for adgang til et kampe indhold afterprøver, video, downloods og lektioner. Ved køb via oppen får du både adgang til app og via vores website, så du også kan bruge en laptop. '
                              'Vores undervisningssystemer er brugt på 800+ kereskoler siden 2001-vor specialister i teoriprovert. Alt materiale er opdateret i samarbejde med Fordsstyrelsen.',
                          style: AppTextStyles.small1.copyWith(
                            color: AppTheme.primaryColor,
                          ),
                        ),
                      ],
                    ),
                    textAlign: TextAlign.left,
                  ),
                  SizedBox(height: 10.h),
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: _launchURL,
                      child: Text(
                        'Læs more',
                        style: AppTextStyles.medium.copyWith(
                          color: AppTheme.primaryColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
