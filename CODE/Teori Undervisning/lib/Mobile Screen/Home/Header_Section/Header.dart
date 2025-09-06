import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../Controllers/Mobile_Controller.dart';
import '../../../Controllers/Ipad_Controller.dart';
import '../../../Core/app_styles.dart';
import '../../../Core/app_theme.dart';

class HeaderSection extends StatefulWidget {
  const HeaderSection({super.key});

  @override
  State<HeaderSection> createState() => _ResponsiveHeaderSectionState();
}

class _ResponsiveHeaderSectionState extends State<HeaderSection> {
  final MobileController mobileController = Get.put(MobileController());
  final IpadController ipadController = Get.put(IpadController());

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
  void didChangeDependencies() {
    super.didChangeDependencies();

    final screenWidth = MediaQuery.of(context).size.width;
    final isTablet = screenWidth > 1000;
    final isLandscape = MediaQuery.of(context).orientation == Orientation.landscape;

    if (isTablet && isLandscape) {
      // Lock orientation to landscape only for iPad landscape
      SystemChrome.setPreferredOrientations([
        DeviceOrientation.landscapeLeft,
        DeviceOrientation.landscapeRight,
      ]);
    } else {
      // Unlock all orientations for other conditions
      SystemChrome.setPreferredOrientations([
        DeviceOrientation.portraitUp,
        DeviceOrientation.portraitDown,
        DeviceOrientation.landscapeLeft,
        DeviceOrientation.landscapeRight,
      ]);
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isTablet = screenWidth > 1000;
    final isLandscape = MediaQuery.of(context).orientation == Orientation.landscape;
    final isPortrait = MediaQuery.of(context).orientation == Orientation.portrait;

    if (isTablet && isLandscape) {
      // --- iPad Landscape Header Layout ---
      return SafeArea(
        child: Container(
          color: AppTheme.background1,
          padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 20.h),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.asset(
                'assets/images/logo.png',
                height: 120.h,
                fit: BoxFit.contain,
              ),
              SizedBox(width: 20.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: 'Vi sikrer, at du består din teoriprøve!\n\n',
                            style: AppTextStyles.small1.copyWith(
                              fontWeight: FontWeight.bold,
                              color: AppTheme.primaryColor,
                            ),
                          ),
                          TextSpan(
                            text:
                            'Du for adgang til et kampe indhold afterprøver, video, downloods og lektioner. Ved køb via oppen får du både adgang til app og via vores website, så du også kan bruge en laptop. '
                                'Vores undervisningssystemer er brugt på 800+ kereskoler siden 2001-vor specialister i teoriprovert. Alt materiale er opdateret i samarbejde med Fordsstyrelsen.',
                            style: AppTextStyles.small2.copyWith(
                              color: AppTheme.primaryColor,
                            ),
                          ),
                        ],
                      ),
                      textAlign: TextAlign.left,
                    ),
                    SizedBox(height: 4.h),
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: _launchURL,
                        child: Text(
                          'Læs more',
                          style: AppTextStyles.small.copyWith(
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
    } else {
      // --- Mobile Layout (Portrait + Landscape) ---
      return SafeArea(
        child: Container(
          color: AppTheme.background1,
          padding: EdgeInsets.symmetric(
            horizontal: isPortrait ? 20.w : 10.w,
            vertical: 2.h,
          ),
          child: isPortrait
              ? Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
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
                mobileController.headerText,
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
              : Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Image.asset(
                'assets/images/logo.png',
                height: 85.h,
                fit: BoxFit.contain,
              ),
              SizedBox(width: 20.w),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.only(left: 24.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Vi sikrer, at du består din teoriprøve!',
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
              TextButton(
                onPressed: _launchURL,
                child: Text(
                  'Læs more',
                  style: AppTextStyles.small.copyWith(
                    color: AppTheme.primaryColor,
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }
  }
}
