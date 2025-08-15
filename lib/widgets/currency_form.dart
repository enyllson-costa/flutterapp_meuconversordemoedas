import 'package:flutter/material.dart';
import 'package:conversor_moedas/services/log_service.dart';

class CurrencyForm extends StatefulWidget {
  const CurrencyForm({super.key});

  @override
  State<CurrencyForm> createState() => _CurrencyFormState();
}

class _CurrencyFormState extends State<CurrencyForm> {
  final _formKey = GlobalKey<FormState>();
  String? _initialCurrencyListValue;
  final TextEditingController _initialInputController = TextEditingController();
  String? _finalCurrencyListValue;
  final TextEditingController _finalInputController = TextEditingController();
  final List<String> _currencyList = ['USD', 'EUR', 'BRL'];
  ValueNotifier<double> _result = ValueNotifier(0.0);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Form(
        key: _formKey,
        child: Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              DropdownButtonFormField(
                  value: _initialCurrencyListValue,
                  hint: const Text('Escolha uma moeda'),
                  decoration: const InputDecoration(labelText: 'De:'),
                  items: _currencyList.map((item) {
                    return DropdownMenuItem(value: item, child: Text(item));
                  }).toList(),
                  onChanged: (value) =>
                      {setState(() => _initialCurrencyListValue = value)},
                  validator: (value) =>
                      value == null ? 'Selecione uma moeda' : null),
              const SizedBox(
                height: 20,
              ),
              TextFormField(
                controller: _initialInputController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Digite o valor',
                  border: OutlineInputBorder(),
                ),
                validator: (value) =>
                    value == null || value.isEmpty ? 'Digite um valor' : null,
              ),
              const SizedBox(
                height: 20,
              ),
              DropdownButtonFormField(
                  value: _finalCurrencyListValue,
                  hint: const Text('Escolha uma moeda'),
                  decoration: const InputDecoration(labelText: 'Para:'),
                  items: _currencyList.map((item) {
                    return DropdownMenuItem(value: item, child: Text(item));
                  }).toList(),
                  onChanged: (value) =>
                      {setState(() => _finalCurrencyListValue = value)},
                  validator: (value) =>
                      value == null ? 'Selecione uma moeda' : null),
              const SizedBox(
                height: 20,
              ),
              ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      try {
                        final initialValue = _initialInputController.text;
                        final initialCurrency = _initialCurrencyListValue;
                        _finalInputController.text =
                            (double.parse(initialValue) * 4).toString();
                        _result.value = double.parse(initialValue) * 4;
                        final finalValue = _finalInputController.text;
                        final finalCurrency = _finalCurrencyListValue;

                        LogService.info(
                            'R\$ $initialValue em $initialCurrency para $finalCurrency é $finalValue');
                      } catch (error, stackTrace) {
                        LogService.error('Error', [error, stackTrace]);
                        LogService.warning('Aviso');
                        LogService.fatalError('Error crítico');
                      }
                    }
                  },
                  child: const Text('Converter')),
              const SizedBox(
                height: 20,
              ),
              Container(
                width: MediaQuery.of(context).size.width,
                alignment: Alignment.center,
                height: 60,
                decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey),
                    borderRadius: const BorderRadius.all(Radius.circular(5.0))),
                child: ValueListenableBuilder<double>(
                  valueListenable: _result,
                  builder: (context, value, child) {
                    return Text('Resultado: $value');
                  },
                ),
              )
              // TextFormField(
              //   controller: _finalInputController,
              //   keyboardType: TextInputType.number,
              //   decoration: const InputDecoration(
              //     border: OutlineInputBorder(),
              //   ),
              //   readOnly: true,
              // ),
            ],
          ),
        ),
      ),
    );
  }
}
