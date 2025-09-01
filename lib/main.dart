import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'This is my first app in Flutter'),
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
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          // //that is used to manage widget
          // Center(
          //   child: Container(
          //     width: 200,
          //     height: 100,
          //     color: Colors.blue,
          //     child: Center(
          //       child: Text(
          //         'this is center',
          //         style: TextStyle(color: Colors.white),
          //       ),
          //     ),
          //   ),
          // ),
          //This trailing comma makes auto-formatting nicer for build methods.
          // Flutter Text Style and Modification of the text.
          // Center(
          //   child: Text(
          //     'Hello ji',
          //     style: TextStyle(
          //       color: Colors.amber,
          //       backgroundColor: Colors.black,
          //     ),
          //   ),
          // ),
          // using buttons and making buttons
          TextButton(
            child: Text('Click here!!'),
            onPressed: () {
              print('Text button pressed');
            },
            onLongPress: () {
              print('Long pressed');
            },
          ),
          // ElevatedButton
          ElevatedButton(
            onPressed: () {
              print('Elevated button pressed');
            },
            child: Text('Elevated Button'),
          ),
          //// Outline button
          OutlinedButton(
            child: Text('Outline Buttons'),
            onPressed: () {
              print('Outlined clicked');
            },
          ),
        ],
      ),
    );
  }
}
