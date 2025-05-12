import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:intl/intl.dart';

class DailySalesScreen extends StatelessWidget {
  // نموذج بيانات لتخزين المبيعات
  final List<Sale> sales = [
    Sale(product: 'قهوة عربية', quantity: 5, price: 50, date: DateTime.now()),
    Sale(product: 'كابتشينو', quantity: 3, price: 60, date: DateTime.now()),
    Sale(product: 'شاي', quantity: 8, price: 10, date: DateTime.now()),
    Sale(product: 'عصير طبيعي', quantity: 4, price: 30, date: DateTime.now()),
    // بيانات إضافية للأيام السابقة
    Sale(product: 'قهوة عربية', quantity: 4, price: 50, date: DateTime.now().subtract(Duration(days: 1))),
    Sale(product: 'كابتشينو', quantity: 2, price: 60, date: DateTime.now().subtract(Duration(days: 1))),
    Sale(product: 'شاي', quantity: 6, price: 10, date: DateTime.now().subtract(Duration(days: 2))),
    Sale(product: 'عصير طبيعي', quantity: 3, price: 30, date: DateTime.now().subtract(Duration(days: 3))),
    // بيانات للأسابيع والأشهر السابقة
    Sale(product: 'قهوة عربية', quantity: 20, price: 50, date: DateTime.now().subtract(Duration(days: 7))),
    Sale(product: 'كابتشينو', quantity: 15, price: 60, date: DateTime.now().subtract(Duration(days: 14))),
    Sale(product: 'شاي', quantity: 30, price: 10, date: DateTime.now().subtract(Duration(days: 20))),
    Sale(product: 'عصير طبيعي', quantity: 10, price: 30, date: DateTime.now().subtract(Duration(days: 25))),
  ];

  @override
  Widget build(BuildContext context) {
    // تنسيق تاريخ اليوم
    String formattedDate = DateFormat('yyyy-MM-dd').format(DateTime.now());

    // حساب الإجماليات
    double dailyTotal = _calculateTotal(sales, Duration(days: 1));
    double weeklyTotal = _calculateTotal(sales, Duration(days: 7));
    double monthlyTotal = _calculateTotal(sales, Duration(days: 30));

    return Scaffold(
      appBar: AppBar(
        title: Text('المبيعات اليومية'),
        backgroundColor: Colors.orange,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // تاريخ اليوم
            Text(
              'تاريخ اليوم: $formattedDate',
              style: TextStyle(fontSize: 16, color: Colors.black54),
            ),
            SizedBox(height: 20),
            // ملخص المبيعات
            Card(
              elevation: 4,
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('ملخص المبيعات', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    SizedBox(height: 10),
                    Text('الإجمالي اليومي: $dailyTotal دينار', style: TextStyle(fontSize: 16)),
                    Text('الإجمالي الأسبوعي: $weeklyTotal دينار', style: TextStyle(fontSize: 16)),
                    Text('الإجمالي الشهري: $monthlyTotal دينار', style: TextStyle(fontSize: 16)),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20),
            // قائمة المبيعات اليومية
            Text(
              'المنتجات المباعة اليوم',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            _buildSalesList(context),
            SizedBox(height: 20),
            // الرسوم البيانية
            Text(
              'اتجاهات المبيعات',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            _buildSalesCharts(),
          ],
        ),
      ),
    );
  }

  // دالة لحساب إجمالي المبيعات خلال فترة زمنية
  double _calculateTotal(List<Sale> sales, Duration duration) {
    DateTime now = DateTime.now();
    return sales
        .where((sale) => now.difference(sale.date) <= duration)
        .fold(0, (sum, sale) => sum + (sale.quantity * sale.price));
  }

  // بناء قائمة المبيعات اليومية
  Widget _buildSalesList(BuildContext context) {
    final todaySales = sales.where((sale) => _isSameDay(sale.date, DateTime.now())).toList();
    return Container(
      height: 200, // تحديد ارتفاع لتجنب التجاوز
      child: ListView.builder(
        itemCount: todaySales.length,
        itemBuilder: (context, index) {
          final sale = todaySales[index];
          return Card(
            margin: EdgeInsets.symmetric(vertical: 4),
            child: ListTile(
              title: Text(sale.product),
              subtitle: Text('الكمية: ${sale.quantity}'),
              trailing: Text('${(sale.quantity * sale.price).toStringAsFixed(2)} دينار'),
            ),
          );
        },
      ),
    );
  }

  // بناء الرسوم البيانية
  Widget _buildSalesCharts() {
    return Column(
      children: [
        Text('المبيعات اليومية', style: TextStyle(fontSize: 14, color: Colors.blue)),
        SizedBox(height: 10),
        Container(height: 200, child: _buildLineChart(_getDailyData(), Colors.blue)),
        SizedBox(height: 20),
        Text('المبيعات الأسبوعية', style: TextStyle(fontSize: 14, color: Colors.green)),
        SizedBox(height: 10),
        Container(height: 200, child: _buildLineChart(_getWeeklyData(), Colors.green)),
        SizedBox(height: 20),
        Text('المبيعات الشهرية', style: TextStyle(fontSize: 14, color: Colors.orange)),
        SizedBox(height: 10),
        Container(height: 200, child: _buildLineChart(_getMonthlyData(), Colors.orange)),
      ],
    );
  }

  // بناء الرسم البياني
  Widget _buildLineChart(List<FlSpot> data, Color color) {
    return LineChart(
      LineChartData(
        gridData: FlGridData(show: true, horizontalInterval: 100),
        titlesData: FlTitlesData(
          leftTitles: AxisTitles(
            sideTitles: SideTitles(showTitles: true, reservedSize: 40, getTitlesWidget: (value, meta) {
              return Text(
                value.toInt().toString(),
                style: TextStyle(fontSize: 12),
              );
            }),
          ),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(showTitles: true, getTitlesWidget: (value, meta) {
              return Text(
                value.toInt().toString(),
                style: TextStyle(fontSize: 12),
              );
            }),
          ),
          topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
        ),
        borderData: FlBorderData(show: true),
        minX: 0,
        maxX: data.length - 1,
        minY: 0,
        maxY: data.isNotEmpty ? (data.map((spot) => spot.y).reduce((a, b) => a > b ? a : b) * 1.2) : 100,
        lineBarsData: [
          LineChartBarData(
            spots: data,
            isCurved: true,
            color: color,
            barWidth: 3,
            belowBarData: BarAreaData(show: true, color: color.withOpacity(0.3)),
          ),
        ],
      ),
    );
  }

  // بيانات الرسم البياني اليومي
  List<FlSpot> _getDailyData() {
    List<FlSpot> spots = [];
    DateTime now = DateTime.now();
    for (int i = 6; i >= 0; i--) {
      DateTime date = now.subtract(Duration(days: i));
      double total = sales
          .where((sale) => _isSameDay(sale.date, date))
          .fold(0, (sum, sale) => sum + (sale.quantity * sale.price));
      spots.add(FlSpot((6 - i).toDouble(), total));
    }
    return spots;
  }

  // بيانات الرسم البياني الأسبوعي
  List<FlSpot> _getWeeklyData() {
    List<FlSpot> spots = [];
    DateTime now = DateTime.now();
    for (int i = 4; i >= 0; i--) {
      DateTime startOfWeek = now.subtract(Duration(days: i * 7));
      double total = sales
          .where((sale) => sale.date.isAfter(startOfWeek.subtract(Duration(days: 7))) && sale.date.isBefore(startOfWeek))
          .fold(0, (sum, sale) => sum + (sale.quantity * sale.price));
      spots.add(FlSpot((4 - i).toDouble(), total));
    }
    return spots;
  }

  // بيانات الرسم البياني الشهري
  List<FlSpot> _getMonthlyData() {
    List<FlSpot> spots = [];
    DateTime now = DateTime.now();
    for (int i = 11; i >= 0; i--) {
      DateTime startOfMonth = DateTime(now.year, now.month - i, 1);
      double total = sales
          .where((sale) => sale.date.month == startOfMonth.month && sale.date.year == startOfMonth.year)
          .fold(0, (sum, sale) => sum + (sale.quantity * sale.price));
      spots.add(FlSpot((11 - i).toDouble(), total));
    }
    return spots;
  }

  // التحقق من أن التاريخين في نفس اليوم
  bool _isSameDay(DateTime date1, DateTime date2) {
    return date1.year == date2.year && date1.month == date2.month && date1.day == date2.day;
  }
}

// نموذج بيانات للمبيعات
class Sale {
  final String product;
  final int quantity;
  final double price;
  final DateTime date;

  Sale({required this.product, required this.quantity, required this.price, required this.date});
}