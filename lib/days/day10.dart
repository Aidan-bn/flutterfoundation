import 'package:flutter/material.dart';
import 'package:flutterfoundation/data/customer_data.dart';

class TenthDay extends StatefulWidget {
  const TenthDay({super.key});

  @override
  State<TenthDay> createState() => _TenthDayState();
}

class _TenthDayState extends State<TenthDay> {
  //initialize value of list index
  int selectedIndex = 0;

  //list of items to be selected
  final List<Widget> widgetOptions = [Home(), Cartegory(), Cart(), Profile()];

  //create a function to bind the item index and called with onTap
  void onItemTapped(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: widgetOptions[selectedIndex]),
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
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
        currentIndex: selectedIndex,
        onTap: onItemTapped,
      ),
    );
  }
}

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ElevatedButton(
          child: Text("Go!"),
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text("Welcome back chief"),
                backgroundColor: Colors.green,
                duration: Duration(seconds: 1),
                action: SnackBarAction(label: "Undo", onPressed: () {}),
              ),
            );
          },
        ),
      ),
    );
  }
}

class Cartegory extends StatefulWidget {
  const Cartegory({super.key});

  @override
  State<Cartegory> createState() => _CartegoryState();
}

class _CartegoryState extends State<Cartegory> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: DataTable(
        columns: [
          DataColumn(label: Text("serial")),
          DataColumn(label: Text("Type")),
          DataColumn(label: Text("Description")),
          DataColumn(label: Text("quantity")),
        ],
        rows: customers.map((customer) {
          return DataRow(
            cells: [
              DataCell(Text(customer.serial)),
              DataCell(Text(customer.type)),
              DataCell(Text(customer.description)),
              DataCell(Text(customer.quantity)),
            ],
          );
        }).toList(),
      ),
    );
  }
}

class Cart extends StatefulWidget {
  const Cart({super.key});

  @override
  State<Cart> createState() => _CartState();
}

class _CartState extends State<Cart> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(child: Text("This is the Cart Page")));
  }
}

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(child: Text("This is the Profile Page")));
  }
}
