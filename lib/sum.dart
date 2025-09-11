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
      backgroundColor: Colors.blue[50],
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text(widget.title, style: const TextStyle(color: Colors.white)),
        centerTitle: true,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Text(
                'Kalkulator Jumlah',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue[900],
                ),
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: _inputController,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  labelText: 'Masukkan angka',
                  hintText: 'Contoh: 1, 2, 3 atau dipisah spasi',
                  prefixIcon: const Icon(Icons.numbers, color: Colors.blue),
                ),
                keyboardType: TextInputType.number,
                maxLines: 2,
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _calculateSum,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'Hitung Jumlah Total',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              const SizedBox(height: 30),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: Colors.blue, width: 1.5),
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.blue.withOpacity(0.2),
                      blurRadius: 6,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Text(
                  'Hasil: $_result',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue[800],
                  ),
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
