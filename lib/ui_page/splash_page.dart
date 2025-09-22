import 'package:flutter/material.dart';

class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.red,
      body: Center(
        child: Text("Splash Page",style: TextStyle(color: Colors.white,fontSize: 50,fontWeight: FontWeight.bold),),
      ),
    );
  }
}
