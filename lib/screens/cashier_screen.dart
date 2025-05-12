import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../color.dart';
import '../model.dart';
import '../product_item.dart';

class CashierScreen extends StatefulWidget {

  const CashierScreen({super.key, required String username});

  @override
  State<CashierScreen> createState() => _CashierScreenState();
}

class _CashierScreenState extends State<CashierScreen> {

  List<String> items = [
    "assets/Slider_1.jpg",
    "assets/Slider_2.jpg",
    "assets/Slider_3.jpg",
  ];

  List<CategoryModel> category = [
    CategoryModel(
      name: '☕ Hot Drinks',
      image: "assets/hot.jpg",
    ),
    CategoryModel(
      name: '🧊 Cold Drinks',
      image: "assets/cold.jpg",
    ),
    CategoryModel(
      name: '🍽️ Food',
      image: "assets/food.jpg",
    ),
    CategoryModel(
      name: '🧁 Desserts',
      image: "assets/dessert.jpg",
    ),
    CategoryModel(
      name: '🍽️ Additional ',
      image: "assets/additional.jpg",
    ),
  ];

  List<ProductModel> product = [
    ProductModel(
      name: "Americano",
      image: "assets/Americano.jpg",
      price: "1.99",
      rate: "4.5",
      rateCount: "287",
    ),
    ProductModel(
      name: "Burger",
      image: "assets/Burger.jpg",
      price: "2.99",
      rate: "4.1",
      rateCount: "200",
    ),
    ProductModel(
      name: "Hot Chocolate",
      image: "assets/Hot Chocolate.jpg",
      price: "0.99",
      rate: "4",
      rateCount: "300",
    ),
    ProductModel(
      name: "Milk Tea",
      image: "assets/Milk Tea.jpg",
      price: "1.99",
      rate: "4",
      rateCount: "287",
    ),
  ];

  List basketList = [];

  void toggleSelection (ProductModel product) {
    setState(() {
      if(basketList.contains(product)) {
        basketList.remove(product);
      } else {
        basketList.add(product);
      }
    });
  }

  bool isSelected(ProductModel product) => basketList.contains(product);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: SizedBox.shrink(),
        leadingWidth: 0,
        title: Row(
          children: [
            SvgPicture.asset("assets/motor.svg"),
            SizedBox(width: 10,),
            Text("Hello,Customer",style: TextStyle(fontSize: 19)),
            SizedBox(width: 10,),
            Icon(Icons.keyboard_arrow_down_rounded,size: 34,color: Colors.white,),
            Spacer(),
            SvgPicture.asset("assets/basket.svg"),
          ],
        ),
      ),
      body: Column(
        children: [
           CarouselSlider.builder(
             itemCount: items.length,
             itemBuilder: (BuildContext context, int itemIndex, int pageViewIndex) =>
               ClipRRect(
                 borderRadius: BorderRadius.circular(15),
                 child: Image.asset(
                   items[itemIndex],
                   fit: BoxFit.fill,
                   width: 550,
                   height: 70,
                 ),
               ),
             options: CarouselOptions(
               height: 180,
               aspectRatio: 1,
               viewportFraction: 0.6,
               autoPlay: true,
               autoPlayInterval: Duration(seconds: 2),
               autoPlayAnimationDuration: Duration(seconds: 2),
               autoPlayCurve: Curves.linear,
               enlargeCenterPage: true,
             ),
           ),
            SizedBox(height :20),
          /// category
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: List.generate(category.length, (index) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10.0),
                  child: Column(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.grey.shade200,
                          shape: BoxShape.circle,
                        ),
                        width: 85,
                        height: 85,
                        child: ClipOval(
                          child: Image.asset(
                            category[index].image,
                            width: 70,
                            height: 70,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      SizedBox(height: 20),
                      Text(category[index].name,style: TextStyle(fontWeight: FontWeight.bold)),
                    ],
                  ),
                );
              }),
            ),
          ),

          SizedBox(height: 20),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Category",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20)),
                Text("See all",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 17,color: AppColors.primary)),
              ],
            ),
          ),

          SizedBox(height: 20),

          /// products
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Row(
                children: List.generate(
                    product.length,
                        (index) {
                      final item = product[index];
                      return ProductItem(
                        image: item.image,
                        name: item.name,
                        rate: item.rate,
                        rateCount: item.rateCount,
                        price: item.price,
                        onTap: () => toggleSelection(item),
                        icon: isSelected(item) ? Icon(Icons.close)  : Icon(Icons.add),
                      );
                    }),
              ),
            ),
          ),

          Spacer(),

          /// cart widget
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15.0),
            child: Container(
              width: double.infinity,
              height: 77,
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(7),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Row(
                  children: [
                    SizedBox(
                      width: 180,
                      child: ListView.builder(
                          itemCount: basketList.length,
                          scrollDirection: Axis.horizontal,
                          itemBuilder: (context , index) {
                            return Padding(
                              padding: const EdgeInsets.only(left: 4.0),
                              child: Container(
                                width: 50,
                                height: 50,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  shape: BoxShape.circle,
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Image.asset(basketList[index].image),
                                ),
                              ),
                            );
                          }
                      ),
                    ),
                    Spacer(),
                    Container(
                      width: 2,
                      height: 40,
                      color: Colors.white,
                    ),
                    SizedBox(width: 8),
                    Text("View Basket",style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 18
                    )),
                    SizedBox(width:10),
                    Badge(
                      backgroundColor: Colors.red,
                      label: Text( basketList.length.toString() ,style: TextStyle(fontSize: 13)),
                      largeSize: 13,
                      child: SvgPicture.asset("assets/basket.svg",color: Colors.white),
                    ),
                    SizedBox(width: 10),
                  ],
                ),
              ),
            ),
          ),
          SizedBox(height: 60),
        ],
      ),
    );
  }
}
