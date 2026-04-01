import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import 'package:weatherapp/controller/HomeController.dart';
import 'package:weatherapp/modle/five_days_data.dart';

class MyChart extends GetView<HomeController> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width,
      height: 240,
      child: Card(
        elevation: 5,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
        child: Obx(() {
          // لو البيانات فاضية، ممكن نعرض CircularProgressIndicator
          if (controller.fiveDaysData.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }

          return SfCartesianChart(
            primaryXAxis: CategoryAxis(), // لو تحب تعرض التاريخ كـ String
            // لو تحب التاريخ كـ DateTime استخدم:
            // primaryXAxis: DateTimeAxis(),

            series: <CartesianSeries<FiveDayData, String>>[
              SplineSeries<FiveDayData, String>(
                dataSource: controller.fiveDaysData,
                xValueMapper: (f, _) {
                  try {
                    // إذا التاريخ String، حوّله لـ DateTime
                    DateTime dt = DateTime.parse(f.dateTime.toString());
                    final day = dt.day.toString().padLeft(2, '0');
                    final month = dt.month.toString().padLeft(2, '0');
                    final hour = dt.hour.toString().padLeft(2, '0');
                    return "$day/$month $hour:00";
                  } catch (e) {
                    return "--"; // لو التاريخ غير صحيح
                  }
                },
                yValueMapper: (f, _) => f.temp,
                name: 'Temperature',
                color: Colors.blue,
                markerSettings: MarkerSettings(isVisible: true),
              ),
            ],
          );
        }),
      ),
    );
  }
}
