import 'package:flutter/material.dart';

class CalcPage extends StatefulWidget {
  const CalcPage({super.key, required this.title});
  final String title;

  @override
  State<CalcPage> createState() => _CalcPageState();
}

class _CalcPageState extends State<CalcPage> {
  double? _bilPertama;
  double? _bilKedua;
  double? _hasil;
  String _error1 = "";
  String _error2 = "";

  void tambah() {
    setState(() {
      if (_bilPertama == null || _bilKedua == null) {
        _hasil = null;
      } else {
        _hasil = _bilPertama! + _bilKedua!;
      }
    });
  }

  void kurang() {
    setState(() {
      if (_bilPertama == null || _bilKedua == null) {
        _hasil = null;
      } else {
        _hasil = _bilPertama! - _bilKedua!;
      }
    });
  }

  void kali() {
    setState(() {
      if (_bilPertama == null || _bilKedua == null) {
        _hasil = null;
      } else {
        _hasil = _bilPertama! * _bilKedua!;
      }
    });
  }

  void bagi() {
    setState(() {
      if (_bilPertama == null || _bilKedua == null) {
        _hasil = null;
      } else if (_bilKedua == 0) {
        _hasil = double.nan; // error pembagian nol
      } else {
        _hasil = _bilPertama! / _bilKedua!;
      }
    });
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
                'Kalkulator Sederhana',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue[900],
                ),
              ),
              const SizedBox(height: 30),
              TextFormField(
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  labelText: 'Bilangan Pertama',
                  prefixIcon: const Icon(Icons.looks_one, color: Colors.blue),
                  errorText: _error1.isNotEmpty ? _error1 : null,
                ),
                keyboardType: TextInputType.number,
                onChanged: (value) {
                  setState(() {
                    _bilPertama = double.tryParse(value);
                    if (_bilPertama == null && value.isNotEmpty) {
                      _error1 = "Input tidak valid! Masukkan angka.";
                    } else {
                      _error1 = "";
                    }
                    _hasil = null;
                  });
                },
              ),
              const SizedBox(height: 15),
              TextFormField(
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  labelText: 'Bilangan Kedua',
                  prefixIcon: const Icon(Icons.looks_two, color: Colors.blue),
                  errorText: _error2.isNotEmpty ? _error2 : null,
                ),
                keyboardType: TextInputType.number,
                onChanged: (value) {
                  setState(() {
                    _bilKedua = double.tryParse(value);
                    if (_bilKedua == null && value.isNotEmpty) {
                      _error2 = "Input tidak valid! Masukkan angka.";
                    } else {
                      _error2 = "";
                    }
                    _hasil = null;
                  });
                },
              ),
              const SizedBox(height: 25),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                alignment: WrapAlignment.center,
                children: [
                  _buildCalcButton('+', tambah),
                  _buildCalcButton('-', kurang),
                  _buildCalcButton('×', kali),
                  _buildCalcButton('÷', bagi),
                ],
              ),
              const SizedBox(height: 30),
              if (_hasil != null)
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
                    _hasil!.isNaN
                        ? "Error: Tidak bisa dibagi 0"
                        : 'Hasil: ${_hasil!.toStringAsFixed(2)}',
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

  Widget _buildCalcButton(String label, VoidCallback onPressed) {
    return SizedBox(
      width: 70,
      height: 50,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: Text(
          label,
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
