import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Text("Ini Home",
        style: TextStyle(
          color: Colors.white,
          fontSize: 20
        ),)
        )
    );
  }
}
