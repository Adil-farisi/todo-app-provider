import 'package:flutter/material.dart';
import 'package:statemanagement/statemanagements/Counterui.dart';

class Splashes extends StatefulWidget {
  const Splashes({super.key});

  @override
  State<Splashes> createState() => _SplashesState();
}

class _SplashesState extends State<Splashes> {
  
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Future.delayed(Duration(seconds: 3),(){
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Counterui() ));
    });
    
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.lock_rounded,size: 160,),
            SizedBox(height: 30,),
            Text("Splashhhhhhhh!!",style: TextStyle(fontSize: 50),),
          ],
        ),
      ),
    );
  }
}
