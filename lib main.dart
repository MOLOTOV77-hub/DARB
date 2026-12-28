import 'package:flutter/material.dart';

const brandGreen = Color(0xFF124B3B);
const softGreen = Color(0xFFEAF2ED);

void main() => runApp(const DarbRiderApp());

class DarbRiderApp extends StatelessWidget {
  const DarbRiderApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'DARB | درب',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: brandGreen),
        scaffoldBackgroundColor: const Color(0xFFF7F9F7),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: brandGreen,
