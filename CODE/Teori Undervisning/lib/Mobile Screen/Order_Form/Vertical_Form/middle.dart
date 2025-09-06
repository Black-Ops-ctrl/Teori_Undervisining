import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../Core/app_styles.dart';
import '../../../Core/app_theme.dart';

class MiddleSection extends StatelessWidget {
  final TextEditingController firstNameController;
  final TextEditingController lastNameController;
  final TextEditingController emailController;
  final TextEditingController phoneController;

  const MiddleSection({
    super.key,
    required this.firstNameController,
    required this.lastNameController,
    required this.emailController,
    required this.phoneController,
  });

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    final isPortrait = media.orientation == Orientation.portrait;
    final screenWidth = media.size.width;

    // Threshold for switching to iPad layout - adjust as needed
    final isIpadLayout = screenWidth > 1000;

    if (isIpadLayout) {
      // iPad Layout
      return Container(
        color: AppTheme.background2,
        width: double.infinity,
        padding: EdgeInsets.symmetric(vertical: 20.h, horizontal: 25.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Registrering',
              style: AppTextStyles.medium.copyWith(
                fontWeight: FontWeight.bold,
                color: AppTheme.primaryColor,
              ),
            ),
            SizedBox(height: 50.h),
            _buildRowInputFieldIpad('Fornavn', firstNameController),
            SizedBox(height: 25.h),
            _buildRowInputFieldIpad('Efternavn', lastNameController),
            SizedBox(height: 25.h),
            _buildRowInputFieldIpad('Email', emailController),
            SizedBox(height: 25.h),
            _buildPhoneNumberInputFieldIpad('Mobilnr.', phoneController),
            SizedBox(height: 60.h),
          ],
        ),
      );
    } else {
      // Mobile Layout
      return Container(
        color: AppTheme.background2,
        width: double.infinity,
        padding: EdgeInsets.symmetric(
          vertical: 20.h,
          horizontal: isPortrait ? 20.w : 25.w,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Registrering',
              style: isPortrait
                  ? AppTextStyles.large.copyWith(
                fontWeight: FontWeight.bold,
                color: AppTheme.primaryColor,
              )
                  : AppTextStyles.small.copyWith(
                fontWeight: FontWeight.bold,
                color: AppTheme.primaryColor,
              ),
            ),
            SizedBox(height: isPortrait ? 60.h : 20.h),
            _buildRowInputFieldMobile('Fornavn', firstNameController, isPortrait),
            SizedBox(height: isPortrait ? 10.h : 0.h),
            _buildRowInputFieldMobile('Efternavn', lastNameController, isPortrait),
            SizedBox(height: isPortrait ? 10.h : 0.h),
            _buildRowInputFieldMobile('Email', emailController, isPortrait),
            SizedBox(height: isPortrait ? 10.h : 0.h),
            _buildPhoneNumberInputFieldMobile('Mobilnr.', phoneController, isPortrait),
            SizedBox(height: isPortrait ? 45.h : 2.h),
          ],
        ),
      );
    }
  }

  // === Mobile input fields ===
  Widget _buildRowInputFieldMobile(String label, TextEditingController controller, bool isPortrait) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(
          width: isPortrait ? 90.w : 36.w,
          child: Text(
            label,
            style: isPortrait
                ? AppTextStyles.mediumBold.copyWith(color: AppTheme.primaryColor)
                : AppTextStyles.small2.copyWith(color: AppTheme.primaryColor),
          ),
        ),
        SizedBox(width: isPortrait ? 10.w : 20.w),
        SizedBox(
          width: isPortrait ? 250.w : 220.w,
          height: 60.h,
          child: TextField(
            controller: controller,
            maxLines: 1,
            textAlignVertical: TextAlignVertical.center,
            style: isPortrait
                ? AppTextStyles.medium.copyWith(color: AppTheme.secondaryColor)
                : AppTextStyles.small2.copyWith(color: AppTheme.secondaryColor),
            decoration: InputDecoration(
              filled: true,
              fillColor: AppTheme.primaryColor,
              isDense: true,
              contentPadding: EdgeInsets.symmetric(
                horizontal: isPortrait ? 12.w : 4.w,
                vertical: isPortrait ? 12.h : 4.h,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(4.r),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPhoneNumberInputFieldMobile(String label, TextEditingController controller, bool isPortrait) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(
          width: isPortrait ? 90.w : 36.w,
          child: Text(
            label,
            style: isPortrait
                ? AppTextStyles.mediumBold.copyWith(color: AppTheme.primaryColor)
                : AppTextStyles.small2.copyWith(color: AppTheme.primaryColor),
          ),
        ),
        SizedBox(width: isPortrait ? 10.w : 20.w),
        SizedBox(
          width: isPortrait ? 250.w : 220.w,
          height: isPortrait ? 60.h : 50.h,
          child: TextField(
            controller: controller,
            keyboardType: TextInputType.phone,
            maxLines: 1,
            textAlignVertical: TextAlignVertical.center,
            style: isPortrait
                ? AppTextStyles.medium.copyWith(color: AppTheme.secondaryColor)
                : AppTextStyles.small2.copyWith(color: AppTheme.secondaryColor),
            decoration: InputDecoration(
              hintText: '+45xxxxxxxx',
              hintStyle: isPortrait
                  ? AppTextStyles.medium.copyWith(
                color: AppTheme.secondaryColor.withOpacity(0.6),
              )
                  : AppTextStyles.small2.copyWith(
                color: AppTheme.secondaryColor.withOpacity(0.6),
              ),
              filled: true,
              fillColor: AppTheme.primaryColor,
              isDense: true,
              contentPadding: EdgeInsets.symmetric(
                horizontal: isPortrait ? 12.w : 4.w,
                vertical: isPortrait ? 12.h : 4.h,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(4.r),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ),
      ],
    );
  }

  // === iPad input fields ===
  Widget _buildRowInputFieldIpad(String label, TextEditingController controller) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(
          width: 100.w,
          child: Text(
            label,
            style: AppTextStyles.small1.copyWith(color: AppTheme.primaryColor),
          ),
        ),
        SizedBox(width: 10.w),
        SizedBox(
          width: 250.w,
          height: 60.h,
          child: TextField(
            controller: controller,
            maxLines: 1,
            textAlignVertical: TextAlignVertical.center,
            style: AppTextStyles.small.copyWith(color: AppTheme.secondaryColor),
            decoration: InputDecoration(
              filled: true,
              fillColor: AppTheme.primaryColor,
              isDense: true,
              contentPadding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 8.h),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(4.r),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPhoneNumberInputFieldIpad(String label, TextEditingController controller) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(
          width: 100.w,
          child: Text(
            label,
            style: AppTextStyles.small1.copyWith(color: AppTheme.primaryColor),
          ),
        ),
        SizedBox(width: 10.w),
        SizedBox(
          width: 250.w,
          height: 60.h,
          child: TextField(
            controller: controller,
            keyboardType: TextInputType.phone,
            maxLines: 1,
            textAlignVertical: TextAlignVertical.center,
            style: AppTextStyles.small.copyWith(color: AppTheme.secondaryColor),
            decoration: InputDecoration(
              hintText: '+45xxxxxxxx',
              hintStyle: AppTextStyles.small.copyWith(color: AppTheme.secondaryColor.withOpacity(0.6)),
              filled: true,
              fillColor: AppTheme.primaryColor,
              isDense: true,
              contentPadding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 8.h),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(4.r),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
