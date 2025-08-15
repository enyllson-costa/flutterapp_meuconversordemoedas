import 'dart:async';

import 'package:conversor_moedas/pages/home_page.dart';
import 'package:conversor_moedas/services/log_service.dart';
import 'package:flutter/material.dart';

void main() {
  FlutterError.onError = (FlutterErrorDetails details) {
    // Exibe o erro no console (dev)
    FlutterError.dumpErrorToConsole(details);

    // Log personalizado (produção/log service)
    LogService.error(
      'Erro global capturado pelo FlutterError.onError',
      details.exception,
      details.stack,
    );
  };

  runZonedGuarded(() {
    runApp(const MyApp());
  }, (error, stack) {
    LogService.error('Erro fora do Flutter', error, stack);
  });
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: const HomePage(),
      debugShowCheckedModeBanner: false,
      theme:
          ThemeData.light().copyWith(scaffoldBackgroundColor: Colors.grey[50]),
      darkTheme: ThemeData.dark()
          .copyWith(scaffoldBackgroundColor: Colors.grey.shade900),
    );
  }
}
