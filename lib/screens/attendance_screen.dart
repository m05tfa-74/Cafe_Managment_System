
import 'package:flutter/material.dart';

class AttendanceScreen extends StatelessWidget {
  final List<Map<String, String>> attendanceList = [
    {'name': 'محمد', 'checkIn': '08:05', 'checkOut': '16:00'},
    {'name': 'أحمد', 'checkIn': '08:45', 'checkOut': '16:00'},
    {'name': 'سارة', 'checkIn': '08:00', 'checkOut': '15:30'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('سجل الحضور')),
      body: ListView.builder(
        itemCount: attendanceList.length,
        itemBuilder: (context, index) {
          final item = attendanceList[index];
          return ListTile(
            leading: Icon(Icons.person),
            title: Text(item['name'] ?? ''),
            subtitle: Text('دخول: ${item['checkIn']} - خروج: ${item['checkOut']}'),
            trailing: _getStatusIcon(item['checkIn'] ?? ''),
          );
        },
      ),
    );
  }

  Widget _getStatusIcon(String checkIn) {
    final hour = int.tryParse(checkIn.split(':')[0]) ?? 0;
    final minute = int.tryParse(checkIn.split(':')[1]) ?? 0;
    final totalMinutes = hour * 60 + minute;
    return totalMinutes <= 480
        ? Icon(Icons.check_circle, color: Colors.green)
        : Icon(Icons.warning, color: Colors.red);
  }
}
