import 'package:flutter/material.dart';

import 'Todoscreen.dart';

class Todolistsplash extends StatefulWidget {
  const Todolistsplash({super.key});

  @override
  State<Todolistsplash> createState() => _TodolistsplashState();
}

class _TodolistsplashState extends State<Todolistsplash> {

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Future.delayed(Duration(seconds: 3),(){
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>TodoHome() ));
    });

  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: Text(
              'TODO LIST LITE',
              style: TextStyle(fontSize: 45, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}
