import 'package:flutter/material.dart';

class DrawerWidget extends StatelessWidget {
  const DrawerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return  Drawer(
        backgroundColor:Colors.grey[900],
        child: ListView(
          padding: EdgeInsets.zero,
          children: const [
            DrawerHeader(
              decoration: BoxDecoration(
                // color: Colors.black,
              ),
              child: Image(
                color: Colors.white,
                
                image:   AssetImage('assets/images/logo.png'), width: 200, height: 200,),
            ),
            ListTile(
              leading: Icon(Icons.home, color: Colors.white),
              title: Text('Home',style: TextStyle(color: Colors.white),)
              
              ,
            ),
            ListTile(
              leading: Icon(Icons.shopping_cart, color: Colors.white),
              title: Text('Cart',style: TextStyle(color: Colors.white),),
            ),
          ],
        ),
      );
  }
}