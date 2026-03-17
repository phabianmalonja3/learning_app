
import 'package:ecommerce/components/drawer_widget.dart';
import 'package:ecommerce/pages/cart_widget.dart';
import 'package:ecommerce/pages/shop_page.dart';
import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';

class HomePage extends StatefulWidget {
 const  HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
    int selecetedIndex = 0;

  void pageSelection(index) {
    setState(() {
    selecetedIndex = index;
    });
    
  }

  List<Widget> pages = [
    const ShopPage(),
    const CartWidget(),
    const Text('Profile Page'),
  ];

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      backgroundColor: Colors.grey[200],

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: Builder(builder: (context) => IconButton(
          onPressed: () {
            Scaffold.of(context).openDrawer();
          },
          icon: Icon(Icons.menu, color: Colors.black),
        ),
        
        )
        
       
      ),
      drawer:DrawerWidget(),
      body: pages.elementAt(selecetedIndex),

   bottomNavigationBar: GNav(
  mainAxisAlignment: MainAxisAlignment.center,
  tabBorderRadius: 8,
  onTabChange: (value) => pageSelection(value),
  selectedIndex: selecetedIndex,
  padding: const EdgeInsets.symmetric(horizontal: 17, vertical: 22),
  
  // This sets the background of the active tab to white
  tabBackgroundColor: Colors.white, 
  
  // Ensure the icon and text are visible against the white background
  activeColor: Colors.black, 
  color: Colors.grey[500], // Color for unselected tabs
  
  tabActiveBorder: Border.all(color: Colors.white),
  
  // Optional: adds padding inside the tab to make the white background look better
  // padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12), 
  gap: 3, // Space between icon and text

  tabs: const [
    GButton(icon: Icons.home, text: 'Home'),
    GButton(icon: Icons.shopping_cart, text: 'Cart'),
  ],
)
    );
    
  }
}