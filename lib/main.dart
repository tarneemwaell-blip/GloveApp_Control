//import 'package:flutter/material.dart';
//import 'package:usb_serial/usb_serial.dart';
//import 'dart:convert';

//void main() => runApp(GloveUSBApp());

//class GloveUSBApp extends StatefulWidget {
//const GloveUSBApp({super.key});

//@override
//State<GloveUSBApp> createState() => _GloveUSBAppState();
//}

//class _GloveUSBAppState extends State<GloveUSBApp> {
//UsbPort? _port;
//String angle = "0";
//String buzzerStatus = "off";
//String rawData = "Waiting for data...";

//get received => null;

//@override
//void initState() {
//super.initState();
//connectToUSB();
//}

//void connectToUSB() async {
//List<UsbDevice> devices = await UsbSerial.listDevices();
//if (devices.isNotEmpty) {
//_port = await devices[0].create();
//bool openResult = await _port!.open();
//if (openResult) {
//_port!.setDTR(true);
//_port!.setRTS(true);
//_port!.setPortParameters(
//9600,
//UsbPort.DATABITS_8,
//UsbPort.STOPBITS_1,
//UsbPort.PARITY_NONE,
//);
//_port!.inputStream!.listen((data) {
//String receivedData = utf8.decode(data);

//if (receivedData.contains('Angle')) {
//setState(() {
//  angle = received.split('ANGLE')[1].split(',')[0];
//  });
// }
// if (receivedData.contains('Buzzer')) {
//   setState(() {
//   buzzerStatus = receivedData.split('BUZZER')[1].split(',')[0];
//   });
//  }
// });
// }
//}
// @override
// Widget build(BuildContext context) {
//return MaterialApp(
//home: Scaffold(
//appBar: AppBar(title: Text('Glove Sensor App')),
//body: Center(
//child: Column(
//mainAxisAlignment: MainAxisAlignment.center,
//children: [
//Text('Servo Angle: $angle', style: TextStyle(fontSize: 24)),
// Text('Buzzer : $buzzerStatus', style: TextStyle(fontSize: 24)),
// ],
// ),
// ),
// ),
// );
// }
//}

// @override
//  Widget build(BuildContext context) {
// TODO: implement build
//throw UnimplementedError();
//}
///}
///
///

//import 'package:flutter/material.dart';
//import 'package:flutter_libserialport/flutter_libserialport.dart';

//void main() {
//runApp(const MyApp());
//}

//class MyApp extends StatelessWidget {
//const MyApp({super.key});

//@override
//Widget build(BuildContext context) {
//return MaterialApp(
//home: Scaffold(
//appBar: AppBar(title: const Text('USB Serial Test')),
//body: Center(
//child: FutureBuilder(
//future: Future(() async {
//final ports = SerialPort.availablePorts;
//return ports;
//}),
//builder: (context, snapshot) {
//if (snapshot.connectionState == ConnectionState.waiting) {
//return const CircularProgressIndicator();
//}
//if (snapshot.hasError) {
//return Text('Error: ${snapshot.error}');
//}
//final ports = snapshot.data ?? [];
//if (ports.isEmpty) {
//return const Text('No USB devices found');
//}
//return Text('Found ${ports.length} USB device(s)');
// },
//),
//),
//),
//);
// }
//}
//import 'dart:async';
//import 'package:flutter/material.dart';
//import 'package:flutter_libserialport/flutter_libserialport.dart';

//void main() {
//  runApp(const MyApp());
//}

//class MyApp extends StatefulWidget {
//  const MyApp({super.key});

//  @override
//  State<MyApp> createState() => _MyAppState();
//}

//class _MyAppState extends State<MyApp> {
//  String sensorValue = "No data yet";
//  SerialPort? port;
//  SerialPortReader? reader;
//  bool isConnected = false;
//  int seconds = 0;
//  Timer? timer;

//  void startTimer() {
//    timer?.cancel();
//    timer = Timer.periodic(const Duration(seconds: 1), (t) {
//      setState(() {
//        seconds++;
//      });
//    });
//  }

//  void stopTimer() {
//    timer?.cancel();
//    setState(() {
//      seconds = 0;
//    });
//  }

//  @override
//  void initState() {
//    super.initState();
//    _connectToArduino();
//  }

//  Future<void> startConnection() async {
//    final ports = SerialPort.availablePorts;
//    if (ports.isEmpty) {
//      setState(() => sensorValue = "No USB device found");
//      return;
//    }

//    port = SerialPort(ports.first); // أول جهاز USB
//    if (!port!.openReadWrite()) {
//      setState(() => sensorValue = "Failed to open port");
//      return;
//    }

//    port!.config = SerialPortConfig()
//      ..baudRate = 9600
//      ..bits = 8
//      ..stopBits = 1
//      ..parity = SerialPortParity.none;

//    reader = SerialPortReader(port!);
//    reader!.stream.listen((data) {
//      setState(() {
//        sensorValue = String.fromCharCodes(data).trim();
//      });
//    });
//    setState(() {
//      isConnected = true;
//      sensorValue = "Connection started ...";
//    });
//    startTimer();
//  }

//  void stopConnection() {
//    reader?.close();
//    port?.close();
//    stopTimer();
//    setState(() {
//      isConnected = false;
//      sensorValue = "Connection stopped.";
//    });
//  }

//  @override
//  void dispose() {
//    stopTimer();
//    stopConnection();
//reader?.close();
//port?.close();
//    super.dispose();
//  }

//  @override
//  Widget build(BuildContext context) {
//    return MaterialApp(
//      home: Scaffold(
//        appBar: AppBar(title: const Text('Glove Control Sensor')),
//        body: Center(
//          child: Column(
//            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//            children: [
//              Text(
//                "Sensor Value: $sensorValue",
//                style: const TextStyle(fontSize: 24),
//              ),
//              const SizedBox(height: 20),
//              Text(
//                "Time: $seconds s",
//                style: const TextStyle(fontSize: 24, color: Colors.blue),
//              ),
//              const SizedBox(height: 40),
//              ElevatedButton(
//                onPressed: () {
//                  startConnection();
//                  startTimer();
//                },

//                child: const Text("Start"),
//              ),
//              const SizedBox(height: 20),
//              ElevatedButton(
//                onPressed: () {
//                  stopConnection();
//                  stopTimer();
//                },
//                style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
//                child: const Text("Stop"),
//              ),
//            ],
//          ),
//        ),
//      ),
//    );
//  }
//}

import 'package:flutter/material.dart';
import 'time_input_page.dart';
import 'timer_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Glove Sensor App",
      theme: ThemeData(primarySwatch: Colors.blue),
      initialRoute: "/",
      // routes: {
      //  '/': (context) => TimeInputPage(),
      //   '/time_page': (context) => const ControlPage(initialTime: seconds ),
      //  },
      //debugShowCheckedModeBanner: false,
      home: TimeInputPage(),
    );
  }
}
