
import 'package:flutter/material.dart';
import 'package:flutter_app/test_cal/audioCallScreen.dart';
import 'package:flutter_app/test_cal/videoCallScreen.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Fluent App'),
      ),
      body: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
      ClipRRect(
      borderRadius: BorderRadius.circular(150.0),
      child: Image.network(
      'assets/images/rectangle_509.jpeg',
      height: 200.0,
      width: 200.0,
      fit: BoxFit.cover,
      ),
    ),
    Text(
    'Amar Awni',

    ),
    Text(
    '+90 555 000 00 00',

    ),
    Padding(
    padding: const EdgeInsets.all(8.0),
    child: Row(
    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
    children: [
    IconButton(
    onPressed: () {
    Navigator.push(
    context,
    MaterialPageRoute(
    builder: (context) => VideoScreen()));
    },
    icon: Icon(
    Icons.video_call,
    size: 44,
    ),
    color: Colors.teal,
    ),
    IconButton(
    onPressed: () {
    Navigator.push(
    context,
    MaterialPageRoute(
    builder: (context) => AudioCallScreen()));
    },
    icon: Icon(
    Icons.phone,
    size: 35,
    ),
    color: Colors.teal,
    ),
    ],
    ),
    ),
    ],
    ),
    );
  }
}