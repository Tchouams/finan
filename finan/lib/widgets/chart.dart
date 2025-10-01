import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class Chart extends StatefulWidget {
  const Chart({super.key});

  @override
  _ChartState createState() => _ChartState();
}

class _ChartState extends State<Chart> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
        width: double.infinity,
        height: 200,
        child: SfCartesianChart(
          primaryXAxis: CategoryAxis(),
          series: <SplineSeries<SalesData, String>>[
            SplineSeries<SalesData, String>(
              dataSource: <SalesData>[
                SalesData(100, 'Lun'),
                SalesData(20, 'Mar'),
                SalesData(40, 'Mer'),
                SalesData(15, 'Jeu'),
                SalesData(2, 'Dim'),
              ],
              xValueMapper: (SalesData sales, _) => sales.annee,
              yValueMapper: (SalesData sales, _) => sales.sales,
            )
          ],
        ));
      
  }
}

class SalesData {
  SalesData(this.sales, this.annee);
  final String annee;
  final int sales;
}