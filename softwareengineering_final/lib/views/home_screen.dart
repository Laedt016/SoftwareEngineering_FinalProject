import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget{
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Erin Laedtke',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize:24,fontWeight: FontWeight.bold),
            ),
            Text('Job Hunting App',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize:24,fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10), // Adds space between lines
            Card(
              margin: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Padding(
                padding: EdgeInsets.all(12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text('Data taken from',
                    textAlign: TextAlign.center,
                    ),
                    Text('Software Engineer Jobs & Salaries 2024.',
                    style: TextStyle(fontSize:18,fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                    ),
                    Text('on Kaggle.com.',
                    textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 10),
                    Text('Jobs originally posted on',
                    textAlign: TextAlign.center,
                    ),
                    Text('Glassdoor.com.',
                    style: TextStyle(fontSize:18,fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                    ),
                    Text('Database assembled by',
                    textAlign: TextAlign.center,
                    ),
                    Text('Emre Öksüz.',
                    style: TextStyle(fontSize:18,fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}