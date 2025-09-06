import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ipad/Core/app_styles.dart';
import 'package:ipad/Core/app_theme.dart';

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
    return Container(
      color: AppTheme.background2,
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: 50.h, horizontal: 50.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Registrering',
            style: AppTextStyles.large.copyWith(
              fontWeight: FontWeight.bold,
              color: AppTheme.primaryColor,
            ),
          ),
          SizedBox(height: 50.h),
          _buildRowInputField('Fornavn', firstNameController),
          SizedBox(height: 25.h),
          _buildRowInputField('Efternavn', lastNameController),
          SizedBox(height: 25.h),
          _buildRowInputField('Email', emailController),
          SizedBox(height: 25.h),
          _buildPhoneNumberInputField('Mobilnr.', phoneController),
          SizedBox(height: 60.6.h),
        ],
      ),
    );
  }

  Widget _buildRowInputField(String label, TextEditingController controller) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Label
        SizedBox(
          width: 100.w,
          child: Text(
            label,
            style: AppTextStyles.medium1.copyWith(
              color: AppTheme.primaryColor,
            ),
          ),
        ),
        SizedBox(width: 10.w),

        // Text Field
        SizedBox(
          width: 250.w,
          height: 70.h,
          child: TextField(
            controller: controller,
            maxLines: 1,
            textAlignVertical: TextAlignVertical.center,
            style: AppTextStyles.medium.copyWith(
              color: AppTheme.secondaryColor,
            ),
            decoration: InputDecoration(
              filled: true,
              fillColor: AppTheme.primaryColor,
              isDense: true,
              contentPadding: EdgeInsets.symmetric(
                  horizontal: 12.w, vertical: 12.h),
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

  Widget _buildPhoneNumberInputField(String label, TextEditingController controller) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(
          width: 100.w,
          child: Text(
            label,
            style: AppTextStyles.medium1.copyWith(
              color: AppTheme.primaryColor,
            ),
          ),
        ),
        SizedBox(width: 10.w),

        SizedBox(
          width: 250.w,
          height: 70.h,
          child: TextField(
            controller: controller,
            keyboardType: TextInputType.phone,
            maxLines: 1,
            textAlignVertical: TextAlignVertical.center,
            style: AppTextStyles.medium.copyWith(
              color: AppTheme.secondaryColor,
            ),
            decoration: InputDecoration(
              hintText: '+45xxxxxxxx',
              hintStyle: AppTextStyles.medium.copyWith(
                color: AppTheme.secondaryColor.withOpacity(0.6),
              ),
              filled: true,
              fillColor: AppTheme.primaryColor,
              isDense: true,
              contentPadding: EdgeInsets.symmetric(
                  horizontal: 12.w, vertical: 12.h),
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
