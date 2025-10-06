//import 'dart:async';
//import 'package:flutter/material.dart';
//import 'package:libserialport/libserialport.dart';

//class TimerPage extends StatefulWidget {
//  final int initialSeconds;

//  const TimerPage({super.key, required this.initialSeconds});

//  @override
//  State<TimerPage> createState() => _TimerPageState();
//}

//class _TimerPageState extends State<TimerPage> {
//  int seconds = 0;
//  Timer? timer;
//  String sensorData = "لم يتم استقبال بيانات";

//  SerialPort? port;
//  SerialPortReader? reader;

//  @override
//  void initState() {
//    super.initState();
//    _initSerial();
//  }

//  void _initSerial() {
//    final availablePorts = SerialPort.availablePorts;
//    if (availablePorts.isNotEmpty) {
//      try {
//        port = SerialPort(availablePorts.first);
//        if (!port!.openReadWrite()) {
//          setState(() => sensorData = "فشل فتح البورت");
//          return;
//        }
//        port!.config.baudRate = 9600;

//        reader = SerialPortReader(port!);
//        reader!.stream.listen((data) {
//          setState(() {
//            sensorData = String.fromCharCodes(data).trim();
//          });
//        });
//      } catch (e) {
//        setState(() => sensorData = "خطأ: $e");
//      }
//    } else {
//      setState(() => sensorData = "مفيش بورت متاح");
//    }
//  }

//  void startTimer() {
//  timer?.cancel();
//    setState(() {
//      seconds = widget.initialSeconds;
//    });

//    timer = Timer.periodic(const Duration(seconds: 1), (t) {
//      if (seconds > 0) {
//        setState(() {
//          seconds--;
//        });
//      } else {
//        t.cancel();
//      }
//    });
//  }

//  void stopTimer() {
//    timer?.cancel();
//    setState(() {
//      seconds = 0;
//    });
//  }

//  @override
//  void dispose() {
//    timer?.cancel();
//    port?.close();
//    super.dispose();
//  }

//  @override
//  Widget build(BuildContext context) {
//    return Scaffold(
//      appBar: AppBar(
//        title: const Text("Glove Sensor App"),
//        backgroundColor: Colors.deepPurple,
//      ),
//      body: Center(
//        child: Column(
//          mainAxisAlignment: MainAxisAlignment.center,
//          children: [
//            Text(
//              seconds > 0 ? "الوقت المتبقي: $seconds ثانية" : "مفيش تايمر شغال",
//              style: const TextStyle(fontSize: 22),
//            ),
//            const SizedBox(height: 40),
//            ElevatedButton(onPressed: startTimer, child: const Text("Start")),
//            const SizedBox(height: 20),
//            ElevatedButton(
//              onPressed: stopTimer,
//              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
//              child: const Text("Stop"),
//            ),
//            const SizedBox(height: 40),
//            Text(
//              "بيانات المستشعر: $sensorData",
//              style: const TextStyle(fontSize: 18, color: Colors.blue),
//            ),
//          ],
//        ),
//      ),
//    );
//  }
//}

//import 'dart:async';
//import 'dart:convert';
//import 'dart:typed_data';
//import 'package:flutter/material.dart';
//import 'package:libserialport/libserialport.dart';
//import 'dart:typed_data';

//class ControlPage extends StatefulWidget {
//  final int initialTime;
//  const ControlPage({super.key, required this.initialTime});

//  @override
//  State<ControlPage> createState() => _ControlPageState();
//}

//class _ControlPageState extends State<ControlPage> {
//  SerialPort? port;
//  SerialPortReader? reader;
//  StreamSubscription<String>? subscription;

//int remainingTime = 0;
//  late int remainingTime;
//  Timer? timer;

//  String arduinoData = "";
//  bool isConnected = false;

//  @override
//  void initState() {
//    super.initState();
//final duration = ModalRoute.of(context)!.settings.arguments as int;
//    remainingTime = widget.initialTime;
//    _connectToArduino();
//  }

//  void _connectToArduino() {
//    final availablePorts = SerialPort.availablePorts;
//    if (availablePorts.isEmpty) {
//      setState(() {
//        arduinoData = "No device found";
//      });
//      return;
//    }

//    port = SerialPort(availablePorts.first);
//    if (!port!.openReadWrite()) {
//      setState(() {
//        arduinoData = "Failed to open port";
//      });
//      return;
//    }

//    reader = SerialPortReader(port!);
//    subscription = reader!.stream.map((data) => utf8.decode(data)).listen((
//      line,
//    ) {
//      setState(() {
//        arduinoData += "$line\n";
//      });
//    });

//    setState(() {
//      isConnected = true;
//    });
//  }

//  void _startTimer(int seconds) {
//    timer?.cancel();
//    setState(() {
//      remainingTime = seconds;
//    });

//    timer = Timer.periodic(const Duration(seconds: 1), (t) {
//      if (remainingTime > 0) {
//        setState(() {
//          remainingTime--;
//        });
//      } else {
//        t.cancel();
//      }
//    });
//  }

//  void _sendToArduino(String message) {
//    if (port != null && port!.isOpen) {
//      port!.write(Uint8List.fromList(message.codeUnits));
//      port!.write(Uint8List.fromList([10]));
// newline
//    }
//  }

//  @override
//  void dispose() {
//    subscription?.cancel();
//    port?.close();
//    timer?.cancel();
//    super.dispose();
//  }

//  @override
//  Widget build(BuildContext context) {
// final duration = ModalRoute.of(context)!.settings.arguments as int;

//    return Scaffold(
//      appBar: AppBar(
//        title: const Text("Glove Sensor App"),
//        backgroundColor: Colors.deepPurple,
//      ),
//      body: Padding(
//        padding: const EdgeInsets.all(20),
//        child: Column(
//          children: [
//            Text(
//              "Remaining Time: $remainingTime s",
//              style: const TextStyle(fontSize: 20),
//            ),
//            const SizedBox(height: 20),
//            ElevatedButton(
//              style: ElevatedButton.styleFrom(
//                backgroundColor: Colors.deepPurple,
//              ),
//              onPressed: () {
//                _sendToArduino("START:$remainingTime");
//                _startTimer(remainingTime);
//              },
//              child: const Text("Start", style: TextStyle(color: Colors.white)),
//            ),
//            const SizedBox(height: 10),
//            ElevatedButton(
//              style: ElevatedButton.styleFrom(
//                backgroundColor: Colors.deepPurple,
//              ),
//              onPressed: () {
//                _sendToArduino("STOP");
//                timer?.cancel();
//              },
//              child: const Text("Stop", style: TextStyle(color: Colors.white)),
//            ),
//            const SizedBox(height: 20),
//            const Text(
//              "Arduino Data:",
//              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//            ),
//            Expanded(
//              child: SingleChildScrollView(
//                child: Text(
//                  arduinoData,
//                  style: const TextStyle(fontSize: 16, color: Colors.black),
//                ),
//              ),
//            ),
//          ],
//        ),
//      ),
//    );
//  }
//}

import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_blue_plus/flutter_blue_plus.dart';

class ControlPage extends StatefulWidget {
  final int initialTime;
  const ControlPage({super.key, required this.initialTime});

  @override
  State<ControlPage> createState() => _ControlPageState();
}

class _ControlPageState extends State<ControlPage> {
  BluetoothDevice? connectedDevice;
  BluetoothCharacteristic? targetCharacteristic;

  int remainingTime = 0;
  Timer? timer;

  String arduinoData = "";
  bool isConnected = false;

  @override
  //  void didChangeDependencies() {
  //    super.didChangeDependencies();
  //    final args = ModalRoute.of(context)!.settings.arguments;
  //    final duration = (args is int) ? args : 0;
  //    remainingTime = duration;
  //    _connectToArduino();
  //  }
  void initState() {
    super.initState();
    // final duration = widget.initialTime;
    // remainingTime = duration;
    remainingTime = widget.initialTime * 60;
    _connectToArduino();
  }

  String formatTime(int totalSeconds) {
    final minutes = totalSeconds ~/ 60;
    final seconds = totalSeconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  /// الاتصال بالبلوتوث والبحث عن جهاز أردوينو
  void _connectToArduino() async {
    var isOn = await FlutterBluePlus.isOn;
    if (!isOn) {
      setState(() {
        arduinoData = "Bluetooth is OFF";
      });
      return;
    }

    FlutterBluePlus.startScan(timeout: const Duration(seconds: 4));

    FlutterBluePlus.scanResults.listen((results) async {
      for (ScanResult r in results) {
        if (r.device.name.contains("HM-10") ||
            r.device.name.contains("HMSoft") ||
            r.device.name.contains("BT05") ||
            r.device.name.contains("Arduino")) {
          FlutterBluePlus.stopScan();

          try {
            await r.device.connect();
          } catch (_) {}

          setState(() {
            connectedDevice = r.device;
            isConnected = true;
            arduinoData = "Connected to ${r.device.name}\n";
          });

          // اكتشاف الخدمات
          List<BluetoothService> services = await r.device.discoverServices();
          for (var service in services) {
            for (var characteristic in service.characteristics) {
              if (characteristic.properties.write) {
                targetCharacteristic = characteristic;
              }
              if (characteristic.properties.notify) {
                await characteristic.setNotifyValue(true);
                characteristic.value.listen((value) {
                  setState(() {
                    arduinoData += utf8.decode(value) + "\n";
                  });
                });
              }
            }
          }
        }
      }
    });
  }

  void _startTimer(int seconds) {
    timer?.cancel();
    setState(() {
      remainingTime = seconds;
    });

    timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (remainingTime > 0) {
        setState(() {
          remainingTime--;
        });
      } else {
        t.cancel();
      }
    });
  }

  void _sendToArduino(String message) async {
    if (targetCharacteristic != null) {
      await targetCharacteristic!.write(utf8.encode(message));
    }
  }

  @override
  void dispose() {
    timer?.cancel();
    connectedDevice?.disconnect();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    //    final args = ModalRoute.of(context)!.settings.arguments;
    //    final duration = (args is int) ? args : 0;
    //    remainingTime = duration;
    //    _connectToArduino();
    // int minutes = remainingTime ~/ 60;
    // int seconds = remainingTime % 60;
    // final duration = widget.initialTime;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Glove Sensor App",
          style: TextStyle(color: Colors.white),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
        backgroundColor: Colors.deepPurple,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              "Remaining Time: ${formatTime(remainingTime)} ",
              style: const TextStyle(fontSize: 20),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // _sendToArduino("START:$duration");
                //_sendToArduino("Start:remainingTime");
                //_startTimer(duration);
                //_startTimer(remainingTime);
                _sendToArduino("START:${widget.initialTime * 60}");
                _startTimer(widget.initialTime * 60);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
              ),
              child: const Text("Start", style: TextStyle(color: Colors.white)),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                _sendToArduino("STOP");
                timer?.cancel();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
              ),
              child: const Text("Stop", style: TextStyle(color: Colors.white)),
            ),
            const SizedBox(height: 20),
            const Text(
              "Arduino Data:",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Text(
                  arduinoData,
                  style: const TextStyle(fontSize: 16, color: Colors.black),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
