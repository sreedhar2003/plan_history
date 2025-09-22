import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:plan_history/helpers/appcolors.dart';
import 'package:plan_history/helpers/screen_config.dart';
import 'package:plan_history/helpers/size_extensions.dart';
import 'package:plan_history/helpers/sizedbox.dart';
import 'package:plan_history/screen/controller/plan_history_controller.dart';
import 'package:plan_history/screen/widgets/adherence_card.dart';
import 'package:plan_history/screen/widgets/percentageindicator_card.dart';
import 'package:provider/provider.dart';

class PlanHistoryScreen extends StatefulWidget {
  const PlanHistoryScreen({super.key});

  @override
  State<PlanHistoryScreen> createState() => _PlanHistoryScreenState();
}

class _PlanHistoryScreenState extends State<PlanHistoryScreen> {
  @override
  Widget build(BuildContext context) {
    final provider = context.watch<PlanHistoryController>();
    ScreenUtil.getInstance().init(context);
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        surfaceTintColor: AppColors.white,
        elevation: 4,
        shadowColor: Colors.black.withOpacity(0.2),
        leading: IconButton(
          onPressed: () {},
          icon: const Icon(
            Icons.arrow_back_ios_new,
            size: 20,
            color: AppColors.black,
          ),
        ),
        title: Center(
          child: Text(
            "Plan History",
            style: GoogleFonts.roboto(
              color: AppColors.black,
              fontSize: 17.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(right: 10, left: 20, top: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Track how your plan evolved and how you followed it.",
                maxLines: 2,
                style: GoogleFonts.roboto(
                  color: AppColors.black,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
              sizedBoxWithHeight(30),
              Padding(
                padding: const EdgeInsets.only(left: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Column(
                      children: [
                        Icon(
                          Icons.circle_outlined,
                          color: AppColors.green,
                          size: 20,
                        ),
                        Container(
                          height: 520,
                          width: 1,
                          color: AppColors.divider,
                        ),
                      ],
                    ),
                    sizedBoxWithWidth(15),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: 20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Text(
                              "12 June - 18 June, 2025",
                              style: GoogleFonts.roboto(
                                color: AppColors.green,
                                fontSize: 15.sp,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            Text(
                              "Plan 2, current plan",
                              style: GoogleFonts.roboto(
                                color: AppColors.grey,
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                            sizedBoxWithHeight(15),
                            Text(
                              "Changes",
                              style: GoogleFonts.roboto(
                                color: AppColors.black,
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            Row(
                              children: [
                                Image.asset(
                                  "assets/images/icon_sleep.png",
                                  height: 20,
                                  width: 20,
                                  fit: BoxFit.contain,
                                ),
                                sizedBoxWithWidth(5),
                                Text(
                                  "Sleep Target: 8+ hrs/night",
                                  style: GoogleFonts.roboto(
                                    color: AppColors.black,
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                                Icon(
                                  Icons.arrow_upward,
                                  color: AppColors.green,
                                  size: 10,
                                ),
                              ],
                            ),
                            sizedBoxWithHeight(5),
                            Row(
                              children: [
                                Image.asset(
                                  "assets/images/icon_water.png",
                                  height: 20,
                                  width: 20,
                                  fit: BoxFit.contain,
                                ),
                                sizedBoxWithWidth(5),
                                Text(
                                  "Water Intake: 3L/day",
                                  style: GoogleFonts.roboto(
                                    color: AppColors.black,
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                                Icon(
                                  Icons.arrow_upward,
                                  color: AppColors.green,
                                  size: 10,
                                ),
                              ],
                            ),
                            sizedBoxWithHeight(20),
                            Row(
                              children: [
                                Text(
                                  "Adherence",
                                  style: GoogleFonts.roboto(
                                    color: AppColors.black,
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                const Spacer(),
                                InkWell(
                                  onTap: () {},
                                  child: Text(
                                    "View all",
                                    style: GoogleFonts.roboto(
                                      color: AppColors.green,
                                      fontSize: 12.sp,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            sizedBoxWithHeight(5),
                            Wrap(
                              spacing: 15,
                              runSpacing: 10,
                              children: [
                                AdherenceCard(
                                  label: "Sleep",
                                  percent: 87,
                                  imagePath: "assets/images/icon_sleep.png",
                                ),
                                AdherenceCard(
                                  label: "Water",
                                  percent: 35,
                                  imagePath: "assets/images/icon_water.png",
                                ),
                                AdherenceCard(
                                  label: "Steps",
                                  percent: 65,
                                  imagePath: "assets/images/icon_steps.png",
                                ),
                              ],
                            ),

                            sizedBoxWithHeight(20),
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                color: AppColors.containercolor,
                              ),
                              child: Column(
                                children: [
                                  TargetProgressCard(
                                    title: "Fasting Sugar",
                                    currentValueText: "90 mg/dL",
                                    targetText: "< 110 mg/dL",
                                    currentValue: 90,
                                    targetValue: 110,
                                    imagePath: "assets/images/glucosemeter.png",
                                  ),
                                  TargetProgressCard(
                                    title: "Workout Target",
                                    currentValueText: "40 mins",
                                    targetText: "60 mins/day",
                                    currentValue: 40,
                                    targetValue: 60,
                                    imagePath:
                                        "assets/images/workouts_logo.png",
                                  ),
                                  TargetProgressCard(
                                    title: "Cardio & Flexibility Target",
                                    currentValueText: "50 mins",
                                    targetText: "60 mins/day",
                                    currentValue: 50,
                                    targetValue: 60,
                                    imagePath:
                                        "assets/images/cardio&flexiblity.png",
                                  ),
                                  TargetProgressCard(
                                    title: "Diet Score",
                                    currentValueText: "80",
                                    targetText: "100",
                                    currentValue: 80,
                                    targetValue: 100,
                                    imagePath: "assets/images/diet_logo.png",
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.check_circle, color: AppColors.green, size: 20),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(left: 15),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "12 June - 18 June, 2025",
                              style: GoogleFonts.roboto(
                                color: AppColors.black,
                                fontSize: 15.sp,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            Text(
                              "Starting plan",
                              style: GoogleFonts.roboto(
                                color: AppColors.grey,
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                            sizedBoxWithHeight(20),
                            Row(
                              children: [
                                Text(
                                  "Adherence",
                                  style: GoogleFonts.roboto(
                                    color: AppColors.black,
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                const Spacer(),
                                InkWell(
                                  onTap: () {},
                                  child: Text(
                                    "View all",
                                    style: GoogleFonts.roboto(
                                      color: AppColors.green,
                                      fontSize: 12.sp,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            sizedBoxWithHeight(5),
                            Wrap(
                              spacing: 15,
                              runSpacing: 10,
                              children: [
                                AdherenceCard(
                                  label: "Sleep",
                                  percent: 100,
                                  imagePath: "assets/images/icon_sleep.png",
                                ),
                                AdherenceCard(
                                  label: "Water",
                                  percent: 55,
                                  imagePath: "assets/images/icon_water.png",
                                ),
                                AdherenceCard(
                                  label: "Steps",
                                  percent: 100,
                                  imagePath: "assets/images/icon_steps.png",
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              sizedBoxWithHeight(50),
            ],
          ),
        ),
      ),
    );
  }
}
