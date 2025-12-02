import 'dart:math';

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'لعبة تطابق الصور',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
      ),
      home: const MyHomePage(title: 'لعبة تطابق الصور'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int leftImage = 1;
  int rightImage = 2;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.pink,
      appBar: AppBar(
        backgroundColor: Colors.pink[300],
        title: Text("${widget.title}"),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: <Widget>[
          Text(
            leftImage == rightImage ? 'مبروك! لقد فزت!' : 'حاول مرة أخرى',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          Row(
            children: <Widget>[
              Expanded(
                child: MaterialButton(
                  onPressed: () {
                    setState(() {
                      leftImage = Random().nextInt(8) + 1;
                      rightImage = Random().nextInt(8) + 1;
                    });
                  },
                  child: Image.asset('images/image-$leftImage.png'),
                ),
              ),
              Expanded(
                child: MaterialButton(
                  onPressed: () {
                    setState(() {
                      leftImage = Random().nextInt(8) + 1;
                      rightImage = Random().nextInt(8) + 1;
                    });
                  },
                  child: Image.asset('images/image-$rightImage.png'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
