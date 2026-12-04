import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pattama World',
      theme: ThemeData(
        fontFamily: 'maa',
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 107, 156, 146),
        ),
      ),
      home: const MyHomePage(title: 'Pattama Shop'),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  var price = TextEditingController();
  var amount = TextEditingController();
  var change = TextEditingController();
  double _total = 0;
  double _change = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const Text(
              'Pattama Shop',
              style: TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.bold,
                fontStyle: FontStyle.italic,
                color: Colors.blue,
                backgroundColor: Colors.green,
              ),
            ),
            Image.asset("assets/lisa.jpg", height: 150),
            const SizedBox(height: 20),
            numberField("price per item", price),
            numberField("amount of items", amount),
            calculateButton(),
            Text("Total : $_total Baht"),
            numberField("get money", change),
            changeCalculateButton(),
            Text("Change : $_change Baht"),
          ],
        ),
      ),
    );
  }

  Widget numberField(String text, TextEditingController control) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: TextField(
        controller: control,
        style: const TextStyle(fontFamily: 'maa'),
        decoration: InputDecoration(
          border: const OutlineInputBorder(),
          labelText: text,
          labelStyle: const TextStyle(fontFamily: 'maa'),
        ),
        keyboardType: TextInputType.number,
        inputFormatters: <TextInputFormatter>[
          FilteringTextInputFormatter.digitsOnly,
        ],
      ),
    );
  }

  Widget calculateButton() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: ElevatedButton(
        onPressed: () {
          if (price.text.isNotEmpty && amount.text.isNotEmpty) {
            setState(() {
              _total = double.parse(price.text) * double.parse(amount.text);
            });
          }
        },
        child: const Text("Calculate Total"),
      ),
    );
  }

  Widget changeCalculateButton() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: ElevatedButton(
        onPressed: () {
          if (change.text.isEmpty) return;
          double money = double.parse(change.text);
          if (money < _total) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("money is not enough")),
            );
          } else {
            setState(() {
              _change = money - _total;
            });
          }
        },
        child: const Text("Calculate Change"),
      ),
    );
  }
}