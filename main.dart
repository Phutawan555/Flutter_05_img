import 'package:flutter/material.dart';

import 'foodMenu.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.cyan),
      ),
      home: const MyHomePage(title: 'เลือกเมนูอาหาร'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  // รายการเมนูอาหารทั้งหมด 22 เมนู
  List<foodMenu> menu = [
    foodMenu("กะเพราไก่", "60", "assets/images/กะเพราไก่.jpg"),
    foodMenu("กะเพราหมูสับ", "60", "assets/images/กะเพราหมูสับ.jpg"),
    foodMenu("กะเพราหมูกรอบ", "75", "assets/images/กะเพราหมูกรอบ.jpg"),
    foodMenu("กะเพราทะเล", "80", "assets/images/กะเพราทะเล.jpg"),
    foodMenu("กะเพราเนื้อ", "85", "assets/images/กะเพราเนื้อ.jpg"),
    foodMenu("ข้าวผัดหมู", "60", "assets/images/ข้าวผัดหมู.jpg"),
    foodMenu("ข้าวผัดกุ้ง", "75", "assets/images/ข้าวผัดกุ้ง.jpg"),
    foodMenu("ข้าวผัดปู", "90", "assets/images/ข้าวผัดปู.jpg"),
    foodMenu(
      "ข้าวไข่เจียวหมูสับ",
      "55",
      "assets/images/ข้าวไข่เจียวหมูสับ.jpg",
    ),
    foodMenu("ข้าวหมูกระเทียม", "65", "assets/images/ข้าวหมูกระเทียม.jpg"),
    foodMenu("ข้าวคะน้าหมูกรอบ", "75", "assets/images/ข้าวคะน้าหมูกรอบ.jpg"),
    foodMenu("ผัดซีอิ๊วหมู", "60", "assets/images/ผัดซีอิ๊วหมู.jpg"),
    foodMenu("ผัดไทยกุ้งสด", "80", "assets/images/ผัดไทยกุ้งสด.jpg"),
    foodMenu("ราดหน้าทะเล", "85", "assets/images/ราดหน้าทะเล.jpg"),
    foodMenu("ต้มยำกุ้งน้ำข้น", "150", "assets/images/ต้มยำกุ้งน้ำข้น.jpg"),
    foodMenu("ต้มแซ่บกระดูกอ่อน", "120", "assets/images/ต้มแซ่บกระดูกอ่อน.jpg"),
    foodMenu("แกงเขียวหวานไก่", "90", "assets/images/แกงเขียวหวานไก่.jpg"),
    foodMenu(
      "แกงจืดเต้าหู้หมูสับ",
      "80",
      "assets/images/แกงจืดเต้าหู้หมูสับ.jpg",
    ),
    foodMenu("ส้มตำไทย", "50", "assets/images/ส้มตำไทย.jpg"),
    foodMenu("ส้มตำปูปลาร้า", "50", "assets/images/ส้มตำปูปลาร้า.jpg"),
    foodMenu("ลาบหมู", "75", "assets/images/ลาบหมู.jpg"),
    foodMenu("น้ำตกคอหมูย่าง", "90", "assets/images/น้ำตกคอหมูย่าง.jpg"),
  ];

  // ฟังก์ชันคำนวณราคารวมของทุกเมนูใน List
  int getTotalPrice() {
    int total = 0;
    for (var item in menu) {
      total += int.parse(item.price);
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.cyan, title: Text(widget.title)),
      body: ListView.builder(
        itemCount: menu.length + 1,
        itemBuilder: (BuildContext context, int index) {
          if (index == 0) {
            return Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                "ร้านนี้ มี ${menu.length} เมนู , รวมราคาทุกเมนู เท่ากับ ${getTotalPrice()} บาท",
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  fontStyle: FontStyle.italic,
                  color: Color.fromARGB(255, 25, 109, 0),
                ),
              ),
            );
          }

          foodMenu food = menu[index - 1];
          return ListTile(
            leading: Image.asset(food.img),
            title: Text(
              "${index}" + "." + food.name,
              style: TextStyle(fontSize: 30),
            ),
            subtitle: Text(" ราคา " + food.price + " บาท"),
            onTap: () {
              print("คุณเลือกเมนู คือ " + food.name);
              AlertDialog alert = AlertDialog(
                title: Text("คุณเลือกเมนู คือ " + food.name),
              );
              showDialog(
                context: context,
                builder: (BuildContext context) {
                  return alert;
                },
              );
            },
          );
        },
      ),
    );
  }
}
