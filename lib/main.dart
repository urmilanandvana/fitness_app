import 'package:fitness_app/database/fitness_db.dart';
import 'package:fitness_app/database/hive_service.dart';
import 'package:fitness_app/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await HiveService().init();
  await FitnessDb().database;

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(400, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      child: GetMaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          fontFamily: 'inter',
          splashColor: Colors.transparent,
          highlightColor: Colors.transparent,
          hoverColor: Colors.transparent,
          focusColor: Colors.transparent,
          splashFactory: NoSplash.splashFactory,
        ),
        useInheritedMediaQuery: true,
        getPages: AppRoutes.pages,
        initialRoute: AppRoutes.kSplashView,
      ),
    );
  }
}

// import 'package:flutter/material.dart';
// import 'package:fl_chart/fl_chart.dart';

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: Scaffold(
//         backgroundColor: const Color(0xfff5f6fa),
//         body: SafeArea(
//           child: Padding(
//             padding: const EdgeInsets.all(20.0),
//             child: WeeklyStatisticsChart(),
//           ),
//         ),
//       ),
//     );
//   }
// }

// class WeeklyStatisticsChart extends StatelessWidget {
//   WeeklyStatisticsChart({super.key});

//   final List<String> days = ["16", "17", "18", "19", "20", "21", "22"];

//   final List<List<double>> data = [
//     [5, 4, 3], // day 16
//     [4, 3, 2],
//     [6, 5, 4],
//     [3, 2, 2],
//     [7, 6, 5],
//     [8, 7, 6],
//     [5, 4, 3],
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.all(18),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(20),
//         boxShadow: const [
//           BoxShadow(color: Colors.black12, blurRadius: 8, offset: Offset(1, 3)),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const Text(
//             "Statistics",
//             style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//           ),
//           const SizedBox(height: 10),

//           SizedBox(
//             height: 250,
//             child: BarChart(
//               BarChartData(
//                 barTouchData: BarTouchData(
//                   enabled: true,
//                   touchTooltipData: BarTouchTooltipData(
//                     // getTooltipColor: (_) => Colors.white,
//                     tooltipPadding: const EdgeInsets.all(10),
//                     getTooltipItem: (group, groupIndex, rod, rodIndex) {
//                       return BarTooltipItem(
//                         "3 workouts\n"
//                         "40 mins\n"
//                         "850 kcal",
//                         const TextStyle(
//                           color: Colors.black,
//                           fontWeight: FontWeight.w600,
//                         ),
//                       );
//                     },
//                   ),
//                 ),
//                 titlesData: FlTitlesData(
//                   leftTitles: const AxisTitles(),
//                   topTitles: const AxisTitles(),
//                   rightTitles: const AxisTitles(),
//                   bottomTitles: AxisTitles(
//                     sideTitles: SideTitles(
//                       showTitles: true,
//                       getTitlesWidget: (value, meta) {
//                         return Text(
//                           days[value.toInt()],
//                           style: const TextStyle(
//                             fontSize: 12,
//                             color: Colors.grey,
//                           ),
//                         );
//                       },
//                     ),
//                   ),
//                 ),
//                 borderData: FlBorderData(show: false),
//                 gridData: const FlGridData(show: false),

//                 barGroups:
//                     data.asMap().entries.map((e) {
//                       int index = e.key;
//                       List<double> d = e.value;

//                       return BarChartGroupData(
//                         x: index,
//                         barsSpace: 4,
//                         barRods: [
//                           BarChartRodData(
//                             toY: d[0],
//                             width: 10,
//                             color: Colors.redAccent,
//                             borderRadius: BorderRadius.circular(6),
//                           ),
//                           BarChartRodData(
//                             toY: d[1],
//                             width: 10,
//                             color: Colors.green,
//                             borderRadius: BorderRadius.circular(6),
//                           ),
//                           BarChartRodData(
//                             toY: d[2],
//                             width: 10,
//                             color: Colors.orange,
//                             borderRadius: BorderRadius.circular(6),
//                           ),
//                         ],
//                       );
//                     }).toList(),
//               ),
//             ),
//           ),

//           const SizedBox(height: 10),

//           // Legend
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//             children: const [
//               LegendItem(color: Colors.redAccent, text: "Workouts"),
//               LegendItem(color: Colors.green, text: "Minutes"),
//               LegendItem(color: Colors.orange, text: "Kcal"),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }

// class LegendItem extends StatelessWidget {
//   final Color color;
//   final String text;

//   const LegendItem({required this.color, required this.text, super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       children: [
//         Container(
//           height: 10,
//           width: 10,
//           decoration: BoxDecoration(color: color, shape: BoxShape.circle),
//         ),
//         const SizedBox(width: 6),
//         Text(text, style: const TextStyle(fontSize: 13)),
//       ],
//     );
//   }
// }
