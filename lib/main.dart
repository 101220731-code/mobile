import 'package:flutter/material.dart';
import 'package:souqna/screens/start_screen.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'dart:io';

void main() {
  if (Platform.isWindows) {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  }

  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
        child: SizedBox(
            width: 380,
            child: MaterialApp(
              debugShowCheckedModeBanner: false,
              home: const StartScreen(),
            )));
  }
}
