import 'package:flutter/material.dart';

class EmployeeScreen extends StatefulWidget {
  @override
  _EmployeeScreenState createState() => _EmployeeScreenState();
}

class _EmployeeScreenState extends State<EmployeeScreen> {
  final List<Map<String, dynamic>> employees = [
    {
      'name': 'محمد عبد الله',
      'role': 'كاشير',
      'id': 'EMP001',
      'status': 'نشط',
      'joined': '2022-05-10',
    },
    {
      'name': 'أحمد سعيد',
      'role': 'نادل',
      'id': 'EMP002',
      'status': 'غير نشط',
      'joined': '2021-11-22',
    },
    {
      'name': 'سارة يوسف',
      'role': 'مدير',
      'id': 'EMP003',
      'status': 'نشط',
      'joined': '2020-01-05',
    },
  ];

  // دالة لفتح صفحة إضافة أو تعديل الموظف
  void _showEmployeeForm({Map<String, dynamic>? employee}) {
    final TextEditingController nameController =
    TextEditingController(text: employee?['name'] ?? '');
    final TextEditingController roleController =
    TextEditingController(text: employee?['role'] ?? '');
    final TextEditingController idController =
    TextEditingController(text: employee?['id'] ?? '');
    final TextEditingController joinedController =
    TextEditingController(text: employee?['joined'] ?? '');
    final TextEditingController statusController =
    TextEditingController(text: employee?['status'] ?? '');

    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          title: Text(employee == null ? 'إضافة موظف جديد' : 'تعديل بيانات الموظف'),
          content: SingleChildScrollView(
            child: Column(
              children: [
                TextField(
                  controller: nameController,
                  decoration: InputDecoration(labelText: 'الاسم'),
                ),
                TextField(
                  controller: roleController,
                  decoration: InputDecoration(labelText: 'الدور الوظيفي'),
                ),
                TextField(
                  controller: idController,
                  decoration: InputDecoration(labelText: 'الرقم الوظيفي'),
                ),
                TextField(
                  controller: joinedController,
                  decoration: InputDecoration(labelText: 'تاريخ التعيين'),
                ),
                TextField(
                  controller: statusController,
                  decoration: InputDecoration(labelText: 'الحالة'),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(ctx).pop();
              },
              child: Text('إلغاء'),
            ),
            TextButton(
              onPressed: () {
                // إضافة أو تعديل الموظف في الذاكرة
                setState(() {
                  if (employee == null) {
                    employees.add({
                      'name': nameController.text,
                      'role': roleController.text,
                      'id': idController.text,
                      'status': statusController.text,
                      'joined': joinedController.text,
                    });
                  } else {
                    employee['name'] = nameController.text;
                    employee['role'] = roleController.text;
                    employee['id'] = idController.text;
                    employee['status'] = statusController.text;
                    employee['joined'] = joinedController.text;
                  }
                });
                Navigator.of(ctx).pop();
              },
              child: Text('حفظ'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF7F9FA),
      appBar: AppBar(
        title: Text('إدارة الموظفين'),
        backgroundColor: Colors.teal,
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: employees.length,
        itemBuilder: (context, index) {
          final emp = employees[index];
          final isActive = emp['status'] == 'نشط';

          return Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            elevation: 3,
            margin: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Padding(
              padding: EdgeInsets.all(12),
              child: ListTile(
                contentPadding: EdgeInsets.zero,
                leading: CircleAvatar(
                  backgroundColor: isActive ? Colors.green.shade100 : Colors.grey.shade300,
                  child: Icon(Icons.person, color: isActive ? Colors.green : Colors.grey),
                ),
                title: Text(
                  emp['name'],
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('الوظيفة: ${emp['role']}'),
                    Text('الرقم الوظيفي: ${emp['id']}'),
                    Text('تاريخ التعيين: ${emp['joined']}'),
                    Text(
                      'الحالة: ${emp['status']}',
                      style: TextStyle(
                        color: isActive ? Colors.green : Colors.red,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                trailing: IconButton(
                  icon: Icon(Icons.edit, color: Colors.teal),
                  onPressed: () {
                    // فتح صفحة التعديل
                    _showEmployeeForm(employee: emp);
                  },
                ),
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // فتح صفحة إضافة موظف جديد
          _showEmployeeForm();
        },
        child: Icon(Icons.add),
        backgroundColor: Colors.teal,
      ),
    );
  }
}
