import 'package:flutter/material.dart';

class InventoryScreen extends StatefulWidget {
  @override
  _InventoryScreenState createState() => _InventoryScreenState();
}

class _InventoryScreenState extends State<InventoryScreen> {
  // قائمة الأصناف في المخزون
  final List<Item> inventoryItems = [
    Item(product: 'Coffee ', quantity: 50, price: 15.0),
    Item(product: 'Caputchino', quantity: 30, price: 20.0),
    Item(product: 'Tea', quantity: 8, price: 5.0),
    Item(product: 'Juice ', quantity: 40, price: 10.0),
    Item(product: 'Milk', quantity: 20, price: 8.0),
  ];

  final TextEditingController productController = TextEditingController();
  final TextEditingController quantityController = TextEditingController();
  final TextEditingController priceController = TextEditingController();

  @override
  void dispose() {
    productController.dispose();
    quantityController.dispose();
    priceController.dispose();
    super.dispose();
  }

  // دالة لإضافة أو تعديل صنف
  void _saveItem({Item? existingItem}) {
    final product = productController.text.trim();
    final quantity = int.tryParse(quantityController.text);
    final price = double.tryParse(priceController.text);

    if (product.isEmpty || quantity == null || price == null || quantity < 0 || price <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('يرجى إدخال بيانات صحيحة (اسم، كمية موجبة، سعر أكبر من 0)')),
      );
      return;
    }

    setState(() {
      if (existingItem == null) {
        // إضافة صنف جديد
        inventoryItems.add(Item(product: product, quantity: quantity, price: price));
      } else {
        // تعديل صنف موجود
        final index = inventoryItems.indexOf(existingItem);
        inventoryItems[index] = Item(product: product, quantity: quantity, price: price);
      }
    });

    // مسح المدخلات وإغلاق النافذة
    productController.clear();
    quantityController.clear();
    priceController.clear();
    Navigator.pop(context);
  }

  // دالة لحذف صنف
  void _deleteItem(Item item) {
    setState(() {
      inventoryItems.remove(item);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('تم حذف الصنف: ${item.product}')),
    );
  }

  @override
  Widget build(BuildContext context) {
    // حساب الإجماليات
    final totalItems = inventoryItems.length;
    final totalValue = inventoryItems.fold<double>(
        0, (sum, item) => sum + (item.quantity * item.price));

    return Scaffold(
      appBar: AppBar(
        title: Text('إدارة المخزون'),
        backgroundColor: Colors.orange,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ملخص المخزون
            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('ملخص المخزون', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    SizedBox(height: 10),
                    Text('إجمالي الأصناف: $totalItems', style: TextStyle(fontSize: 16)),
                    Text('القيمة الإجمالية: ${totalValue.toStringAsFixed(2)} دينار', style: TextStyle(fontSize: 16)),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20),
            // عنوان قائمة الأصناف
            Text(
              'الأصناف المتوفرة',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            // قائمة الأصناف
            Expanded(child: _buildInventoryList()),
            SizedBox(height: 10),
            // زر إضافة صنف جديد
            ElevatedButton.icon(
              onPressed: () => _showAddItemDialog(context),
              icon: Icon(Icons.add),
              label: Text('إضافة صنف جديد'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // بناء قائمة الأصناف
  Widget _buildInventoryList() {
    return ListView.builder(
      itemCount: inventoryItems.length,
      itemBuilder: (context, index) {
        final item = inventoryItems[index];
        final isLowStock = item.quantity <= 10; // تحذير عند انخفاض الكمية
        return Card(
          margin: EdgeInsets.symmetric(vertical: 8),
          color: isLowStock ? Colors.red[50] : null, // خلفية حمراء فاتحة للكمية المنخفضة
          child: ListTile(
            title: Text(
              item.product,
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text(
              'الكمية: ${item.quantity} | السعر: ${item.price.toStringAsFixed(2)} دينار',
              style: TextStyle(color: isLowStock ? Colors.red : Colors.black87),
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: Icon(Icons.edit, color: Colors.blue),
                  onPressed: () => _showAddItemDialog(context, item: item),
                ),
                IconButton(
                  icon: Icon(Icons.delete, color: Colors.red),
                  onPressed: () {
                    _showDeleteConfirmation(context, item);
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // نافذة منبثقة لإضافة أو تعديل صنف
  void _showAddItemDialog(BuildContext context, {Item? item}) {
    if (item != null) {
      // تعبئة الحقول إذا كان تعديل صنف
      productController.text = item.product;
      quantityController.text = item.quantity.toString();
      priceController.text = item.price.toString();
    }

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(item == null ? 'إضافة صنف جديد' : 'تعديل الصنف'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: productController,
                  decoration: InputDecoration(
                    labelText: 'اسم المنتج',
                    border: OutlineInputBorder(),
                  ),
                ),
                SizedBox(height: 10),
                TextField(
                  controller: quantityController,
                  decoration: InputDecoration(
                    labelText: 'الكمية',
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.number,
                ),
                SizedBox(height: 10),
                TextField(
                  controller: priceController,
                  decoration: InputDecoration(
                    labelText: 'السعر (دينار)',
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.numberWithOptions(decimal: true),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                productController.clear();
                quantityController.clear();
                priceController.clear();
                Navigator.pop(context);
              },
              child: Text('إلغاء'),
            ),
            ElevatedButton(
              onPressed: () => _saveItem(existingItem: item),
              child: Text(item == null ? 'إضافة' : 'حفظ'),
            ),
          ],
        );
      },
    );
  }

  // نافذة تأكيد الحذف
  void _showDeleteConfirmation(BuildContext context, Item item) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('تأكيد الحذف'),
          content: Text('هل أنت متأكد من حذف الصنف "${item.product}"؟'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('إلغاء'),
            ),
            ElevatedButton(
              onPressed: () {
                _deleteItem(item);
                Navigator.pop(context);
              },
              child: Text('حذف'),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            ),
          ],
        );
      },
    );
  }
}

// نموذج بيانات للأصناف
class Item {
  final String product;
  final int quantity;
  final double price;

  Item({required this.product, required this.quantity, required this.price});
}