import 'package:flutter/material.dart';
import 'package:plan_history/screen/controller/plan_history_controller.dart';
import 'package:plan_history/screen/screen/plan_history_screen.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => PlanHistoryController()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: PlanHistoryScreen(),
    );
  }
}
