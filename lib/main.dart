import 'package:flutter/material.dart';
import 'package:test/Account.dart';
import 'package:test/Search.dart';
import 'Setting.dart';

import 'HomePage.dart';

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    home:Page(),
  ));

  
}
class Page extends StatefulWidget {
  const Page({super.key});

  @override
  State<Page> createState() => _PageState();
}

class _PageState extends State<Page> {
  @override
 int selectedindex = 0;

  final List<Widget> page =[
    Home(),
    Search(),
    Setting(),
    Account()
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: page[selectedindex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedindex,
        type: BottomNavigationBarType.fixed,
        unselectedItemColor: Colors.grey,
        selectedItemColor: Colors.blue,
        onTap: (value) {
          setState(() {
            selectedindex =value;
          });
        },

        items: const [BottomNavigationBarItem(icon: Icon(Icons.home),label: "Home"),
        BottomNavigationBarItem(icon: Icon(Icons.search),label: "search"),
        BottomNavigationBarItem(icon: Icon(Icons.settings),label: "settings"),
        BottomNavigationBarItem(icon: Icon(Icons.person),label: "Account")
        
        
        ],
      ),

      
    );
  }
}

