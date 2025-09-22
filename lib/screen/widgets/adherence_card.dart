import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:plan_history/helpers/appcolors.dart';
import 'package:plan_history/helpers/size_extensions.dart';

class AdherenceCard extends StatelessWidget {
  final String label;
  final double percent; // pass value 0–100
  final String imagePath;

  const AdherenceCard({
    super.key,
    required this.label,
    required this.percent,
    required this.imagePath,
  });

  Color getColor(double percent) {
    if (percent < 40) {
      return AppColors.red;
    } else if (percent < 75) {
      return AppColors.orange;
    } else {
      return AppColors.green;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        children: [
          CircularPercentIndicator(
            radius: 35.0,
            lineWidth: 6.0,
            percent: percent / 100,
            progressColor: getColor(percent),
            backgroundColor: Colors.grey.shade200,
            circularStrokeCap: CircularStrokeCap.round,
            center: Image.asset(
              imagePath,
              height: 30,
              width: 30,
              fit: BoxFit.contain,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            "$label : ${percent.toInt()}%",
            style: GoogleFonts.roboto(
              color: AppColors.black,
              fontSize: 14.sp,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}
