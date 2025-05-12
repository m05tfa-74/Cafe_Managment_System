import 'package:cafe_management/screens/inventory.dart';
import 'package:flutter/material.dart';
import 'attendance_screen.dart';
import 'employee_screen.dart';
import 'report_screen.dart';
import 'product_screen.dart';
class DashboardScreen extends StatelessWidget {
  final String username;

  const DashboardScreen({super.key, required this.username});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Admin Dashboard')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          children: [
            _buildDashboardCard(context, 'المبيعات اليومية', Icons.bar_chart, Colors.green, () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => DailySalesScreen()));  // التوجيه إلى صفحة المبيعات اليومية
            }),
            _buildDashboardCard(context, 'المخزون والأصناف', Icons.storage, Colors.blue, () {
              Navigator.push(context, MaterialPageRoute(builder: (_) =>InventoryScreen() ));  // التوجيه إلى صفحة المخزون
            }),
            _buildDashboardCard(context, 'الحضور والانصراف', Icons.access_time, Colors.blue, () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => AttendanceScreen()));
            }),
            _buildDashboardCard(context, 'إدارة الموظفين', Icons.people, Colors.orange, () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => EmployeeScreen()));
            }),
            _buildDashboardCard(context, 'إدارة المنتجات', Icons.local_cafe, Colors.brown, () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => ProductScreen()));
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildDashboardCard(BuildContext context, String title, IconData icon, Color color, VoidCallback onTap) {
    return Card(
      color: color.withOpacity(0.2),
      child: InkWell(
        onTap: onTap,
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 40, color: color),
              SizedBox(height: 10),
              Text(title, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ],
          ),
        ),
      ),
    );
  }
}
