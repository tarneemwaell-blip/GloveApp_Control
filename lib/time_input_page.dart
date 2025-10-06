//import 'package:flutter/material.dart';
//import 'time_input_page.dart';

//void main() {
//  runApp(const MyApp());
//}

//class MyApp extends StatelessWidget {
//  const MyApp({super.key});

//  @override
//  Widget build(BuildContext context) {
//    return const MaterialApp(
//      debugShowCheckedModeBanner: false,
//      home: TimeInputPage(),
//    );
//  }
//}

//import 'package:flutter/material.dart';
//import 'timer_page.dart';

//class TimeInputPage extends StatelessWidget {
//  const TimeInputPage({super.key});

//  @override
//  Widget build(BuildContext context) {
//    final controller = TextEditingController();

//    return Scaffold(
//      appBar: AppBar(
//        title: const Text(
//          "Glove Sensor App",
//          style: TextStyle(color: Colors.white),
//        ),
//        backgroundColor: Colors.deepPurple,
//      ),
//      body: Padding(
//        padding: const EdgeInsets.all(20),
//        child: Column(
//          mainAxisAlignment: MainAxisAlignment.center,
//          children: [
//            TextField(
//              controller: controller,
//              keyboardType: TextInputType.number,
//              decoration: const InputDecoration(
//                labelText: "Determine the Time In Seconds",
//                border: OutlineInputBorder(),
//              ),
//            ),
//            const SizedBox(height: 20),
//            ElevatedButton(
//              onPressed: () {
//                final input = int.tryParse(controller.text);
//                if (input != null && input > 0) {
//                  Navigator.push(
//                    context,
//                    MaterialPageRoute(
//                      builder: (_) => TimerPage(initialSeconds: input),
//                    ),
//                  );
//                } else {
//                  ScaffoldMessenger.of(context).showSnackBar(
//                    const SnackBar(content: Text("Enter Correct Number")),
//                  );
//                }
//              },
//              style: ElevatedButton.styleFrom(
//                backgroundColor: Colors.deepPurple,
//              ),
//              child: const Text("OK", style: TextStyle(color: Colors.white)),
//            ),
//          ],
//        ),
//      ),
//    );
//  }
//}

//import 'package:flutter/material.dart';
//import 'timer_page.dart';

//class TimeInputPage extends StatelessWidget {
//const TimeInputPage({super.key});

//  final TextEditingController _controller = TextEditingController();

//  @override
//  Widget build(BuildContext context) {
//    return Scaffold(
//      appBar: AppBar(title: const Text("Set Timer Duration")),
//      body: Padding(
//        padding: const EdgeInsets.all(20),
//        child: Column(
//          mainAxisAlignment: MainAxisAlignment.center,
//          children: [
//            TextField(
//              controller: _controller,
//              keyboardType: TextInputType.number,
//              decoration: const InputDecoration(
//                labelText: "Enter time in seconds",
//                border: OutlineInputBorder(),
//              ),
//            ),
//            const SizedBox(height: 20),
//            ElevatedButton(
//              onPressed: () {
//                if (_controller.text.isNotEmpty) {
//                  int duration = int.parse(_controller.text);
//                  Navigator.push(
//                    context,
//                    MaterialPageRoute(
//                      builder: (context) => ControlPage(initialTime: duration),
//                    ),
//                    //'/timer_page',
//                    //arguments: duration,
//                  );
//                }
//              },
//              child: const Text("OK"),
//            ),
//          ],
//        ),
//      ),
//    );
//  }
//}

import 'package:flutter/material.dart';
import 'timer_page.dart';

class TimeInputPage extends StatefulWidget {
  @override
  _TimeInputPageState createState() => _TimeInputPageState();
}

class _TimeInputPageState extends State<TimeInputPage> {
  final TextEditingController _controller = TextEditingController();

  void _goToTimerPage() {
    if (_controller.text.isEmpty) {
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: Text("Error"),
          content: Text("Please Enter The Time In Minutes First"),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("OK"),
            ),
          ],
        ),
      );
      return;
    }

    final int? minutes = int.tryParse(_controller.text);

    if (minutes == null || minutes <= 0) {
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: Text("Error"),
          content: Text(" Please Enter a Correct Number"),
          actions: [
            TextButton(
              onPressed:
                  //() {
                  //  final time = int.tryParse(_controller.text) ?? 0;
                  //  Navigator.pushNamed(context, '/control', arguments: time);
                  //},
                  () => Navigator.pop(context),
              child: Text("OK"),
            ),
          ],
        ),
      );
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ControlPage(
          initialTime: minutes,
          // * 60
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Glove Sensor App", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.deepPurple,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: _controller,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Enter The Time In Minutes",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
              ),
              onPressed: _goToTimerPage,

              //     },
              child: Text("OK", style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }
}
