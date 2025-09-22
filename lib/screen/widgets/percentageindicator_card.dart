import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:plan_history/helpers/appcolors.dart';
import 'package:plan_history/helpers/size_extensions.dart';
import 'package:plan_history/helpers/sizedbox.dart';

class TargetProgressCard extends StatelessWidget {
  final String title;
  final String currentValueText;
  final String targetText;
  final double currentValue; // numeric value
  final double targetValue; // numeric target
  final String imagePath; // icon in circle

  const TargetProgressCard({
    super.key,
    required this.title,
    required this.currentValueText,
    required this.targetText,
    required this.currentValue,
    required this.targetValue,
    required this.imagePath,
  });
  // add function
  // Color getProgressColor() {
  //   if (currentValue < targetValue) {
  //     return Colors.red;
  //   } else {
  //     return Colors.green;
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    double progress = (currentValue / targetValue).clamp(0.0, 1.0);

    return Container(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: GoogleFonts.roboto(
                  color: AppColors.black,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w400,
                ),
              ),
              Spacer(),
              Image.asset(
                imagePath,
                height: 20,
                width: 20,
                fit: BoxFit.contain,
              ),
            ],
          ),
          sizedBoxWithHeight(5),

          // Progress bar
          LinearProgressIndicator(
            value: progress,
            backgroundColor: Colors.grey.shade300,
            color: AppColors.green, //getProgressColor(),
            minHeight: 6,
            borderRadius: BorderRadius.circular(10),
          ),
          sizedBoxWithHeight(5),

          // Current & Target row
          Row(
            children: [
              Text(
                currentValueText,
                style: GoogleFonts.roboto(
                  color: AppColors.textcolor,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w400,
                ),
              ),
              Spacer(),
              Text(
                "Target: $targetText",
                style: GoogleFonts.roboto(
                  color: AppColors.textcolor,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
