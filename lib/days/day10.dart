import 'package:flutter/material.dart';

class TenthDay extends StatefulWidget {
  const TenthDay({super.key});

  @override
  State<TenthDay> createState() => _TenthDayState();
}

class _TenthDayState extends State<TenthDay> {
  //initialize value of list index
  int selectedIndex = 0;

  //list of items to be selected
  final List<Widget> widgetOptions = [
    Text("Home"),
    Text("Category"),
    Text("Cart"),
    Text("Profile"),
  ];

  //create a function to bind the item index and called with onTap
  void onItemTapped(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: Text("Confirmed payment")),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.blue,
        selectedItemColor: Colors.amber,
        unselectedItemColor: Colors.white,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
            icon: Icon(Icons.category),
            label: "Category",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_bag),
            label: "Cart",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person), 
            label: "Profile"
          ),
        ],
        currentIndex: selectedIndex,
        onTap: onItemTapped,
      ),
    );
  }
}
