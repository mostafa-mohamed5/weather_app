import 'package:flutter/material.dart';

class Noweatherbody extends StatelessWidget {
  const Noweatherbody({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('there is no weather 😔 start',
              style: TextStyle(
                fontSize: 30
              ),
              ),
             Text('searching now 🔎',
              style: TextStyle(
                fontSize: 30
              ),
              ),  
            ],
          ),
        ),
      ),
    );
  }
}