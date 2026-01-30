import 'package:flutter/material.dart';
import 'package:fooderlich/card1.dart';
import 'package:fooderlich/card2.dart';
import 'package:fooderlich/card3.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  // // 7: ตัวแปรเก็บ index ของหน้าที่เลือกอยู่
  int _selectedIndex = 0;

  // // 8: รายการหน้า (Widgets) ที่จะแสดงผล
  static List<Widget> pages = <Widget>[
    const Card1(),
    const Card2(),
    const Card3(),
  ];

  // // 9: ฟังก์ชันจัดการเมื่อมีการกดปุ่มที่ BottomNavigationBar
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Fooderlich',
          style: Theme.of(context).textTheme.titleLarge,
        ),
      ),
      // แก้ไข body ให้แสดงผลหน้าตาม _selectedIndex ที่เลือก
      body: pages[_selectedIndex], 
      
      bottomNavigationBar: BottomNavigationBar(
        // กำหนดสีของไอเทมที่เลือก
        selectedItemColor: Theme.of(context).textSelectionTheme.selectionColor,
        // บอกว่าตอนนี้อยู่ที่ index ไหน
        currentIndex: _selectedIndex,
        // เมื่อมีการกด ให้เรียกฟังก์ชัน _onItemTapped
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.card_giftcard),
            label: 'Card1',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.card_giftcard),
            label: 'Card2',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.card_giftcard),
            label: 'Card3',
          ),
        ],
      ),
    );
  }
}