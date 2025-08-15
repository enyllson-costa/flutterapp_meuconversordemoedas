import 'package:conversor_moedas/widgets/currency_form.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        title: const Text('Conversor de Moedas'),
      ),
      body: const SafeArea(
        child: CurrencyForm(),
      ),
    );
  }
}
