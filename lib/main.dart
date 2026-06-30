import 'dart:math';

import 'package:flutter/material.dart';
import 'package:revisaolanchonete/pages/tela_inicial.dart';
import 'package:device_preview/device_preview.dart';


void main() {
  runApp(
    DevicePreview(
      enabled: true,
      builder: (context) => const LanchoneteApp(),
    ),
  );
}

class LanchoneteApp extends StatelessWidget {
  const LanchoneteApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lanchonete Express',
      debugShowCheckedModeBanner: false,
      useInheritedMediaQuery: true,
      locale: DevicePreview.locale(context),
      builder: DevicePreview.appBuilder,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.orange),
        useMaterial3: true,
      ),
      home: const TelaInicial(), 
    );
  }
}
