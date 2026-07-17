import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class TimerPage extends StatefulWidget {
  const TimerPage({super.key});

  @override
  State<TimerPage> createState() => _TimerPageState();
}

class _TimerPageState extends State<TimerPage> {
  DateTime? startTime;
  bool isRunning = false;
  String hasil = "Belum ada timer";

  Future<void> timerButton() async {
    if (!isRunning) {
      startTime = DateTime.now();

      setState(() {
        isRunning = true;
        hasil = "Timer dimulai...";
      });
    } else {
      DateTime endTime = DateTime.now();

      Duration durasi = endTime.difference(startTime!);

      await FirebaseFirestore.instance.collection("timer").add({
        "start": startTime,
        "finish": endTime,
        "seconds": durasi.inSeconds,
        "minutes": durasi.inMinutes,
        "createdAt": FieldValue.serverTimestamp(),
      });

      setState(() {
        isRunning = false;
        hasil = "${durasi.inMinutes} menit ${durasi.inSeconds % 60} detik";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Timer Firebase"),
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              hasil,
              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: timerButton,
              child: Text(
                isRunning ? "STOP" : "START",
                style: const TextStyle(fontSize: 22),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
