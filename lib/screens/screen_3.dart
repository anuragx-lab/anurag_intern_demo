/// thak
import 'package:flutter/material.dart';

class Screen3 extends StatelessWidget {
  const Screen3({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF061A2D),
      body:
      Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            child: Center(
              child: const Text(
                'As mentioned in the document,\n'
                    'two screens were required.\n'
                    'I have already created\n'
                    'two screens.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 25,
                  height: 1.25,
                  wordSpacing: 2.0,
                  letterSpacing: 1.5,
                  fontFamily: 'Poppins',
                  //fontWeight: FontWeight.bold,
                ),
              ),

            ),
          ),
          SizedBox(height: 20,),
          Container(
            child: Center(
              child: const Text('Thank you for reading',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.amber,
                  fontSize: 25,
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          SizedBox(height: 100,),
          Container(
            decoration: BoxDecoration(
              //color: Colors.green,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: Colors.white,
                width: 2,
              ),
            ),
            child: Center(
              child: const Text('Waiting for the Positive Response from your side ',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 25,
                  fontFamily: 'Poppins',
                  //fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      )
    );

  }
}

