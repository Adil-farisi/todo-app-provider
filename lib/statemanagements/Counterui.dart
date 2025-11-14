import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:statemanagement/statemanagements/counterprovider.dart';

class Counterui extends StatelessWidget {
   Counterui({super.key});

  @override
  Widget build(BuildContext context) {
    final countValue = Provider.of<CounterProvider>(context).count;

    final functionClick = Provider.of<CounterProvider>(context,listen: false);

    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          SizedBox(),
          Center(
            child: Text(
              countValue.toString(),
              style: TextStyle(fontSize: 100, fontWeight: FontWeight.bold),
            ),
          ),

          Row(mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(onPressed: () {
                functionClick.increment();
              }, icon: Icon(Icons.add, size: 30)),
              IconButton(
                onPressed: () {
                  functionClick.decrement();
                },
                icon: Icon(Icons.minimize, size: 30),
              ),
              IconButton(
                onPressed: () {
                  functionClick.reset();
                },
                icon: Icon(Icons.restart_alt, size: 30),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
