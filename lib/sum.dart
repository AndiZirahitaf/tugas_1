import 'package:flutter/material.dart';

class Sum extends StatefulWidget {
  const Sum({super.key, required this.title});
  final String title;

  @override
  State<Sum> createState() => _SumState();
}

class _SumState extends State<Sum> {
  final TextEditingController _inputController = TextEditingController();
  String _result = '0';

  void _calculateSum() {
    try {
      // Split input by both commas and spaces
      final inputString = _inputController.text.replaceAll(' ', ',');
      final numbers = inputString
          .split(',')
          .where((s) => s.trim().isNotEmpty)
          .map((s) => double.parse(s.trim()))
          .toList();

      final sum = numbers.fold<double>(0, (prev, curr) => prev + curr);

      setState(() {
        _result = sum.toString();
      });
    } catch (e) {
      setState(() {
        _result = 'Format input tidak valid';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Text(
                'Kalkulator Jumlah',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 20),
              TextFormField(
                controller: _inputController,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Masukkan angka (contoh: 1, 2, 3, 4)',
                  hintText: 'Pisahkan angka dengan koma atau spasi',
                ),
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: _calculateSum,
                child: Text('Hitung Jumlah Total'),
              ),
              SizedBox(height: 30),
              Container(
                padding: EdgeInsets.all(15),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  'Hasil: $_result',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _inputController.dispose();
    super.dispose();
  }
}
