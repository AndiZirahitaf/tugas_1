import 'package:flutter/material.dart';

class CalcPage extends StatefulWidget {
  const CalcPage({super.key, required this.title});
  final String title;

  @override
  State<CalcPage> createState() => _CalcPageState();
}

class _CalcPageState extends State<CalcPage> {
  int _bilPertama = 0;
  int _bilKedua = 0;
  int _hasil = 0;

  void tambah() {
    setState(() {
      _hasil = _bilPertama + _bilKedua;
    });
  }

  void kurang() {
    setState(() {
      _hasil = _bilPertama - _bilKedua;
    });
  }

  void kali() {
    setState(() {
      _hasil = _bilPertama * _bilKedua;
    });
  }

  void bagi() {
    setState(() {
      _hasil = _bilPertama ~/ _bilKedua;
    });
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
                'Kalkulator Sederhana',
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.w800),
              ),
              SizedBox(height: 30),
              TextFormField(
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Bilangan Pertama',
                ),
                onChanged: (value) {
                  setState(() {
                    _bilPertama = int.tryParse(value) ?? 0;
                  });
                },
              ),
              SizedBox(height: 10),
              TextField(
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Bilangan Kedua',
                ),
                onChanged: (value) {
                  setState(() {
                    _bilKedua = int.tryParse(value) ?? 0;
                  });
                },
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      tambah();
                    },
                    child: Text('+'),
                  ),
                  SizedBox(width: 10),
                  ElevatedButton(
                    onPressed: () {
                      kurang();
                    },
                    child: Text('-'),
                  ),
                  SizedBox(width: 10),
                  ElevatedButton(
                    onPressed: () {
                      kali();
                    },
                    child: Text('x'),
                  ),
                  SizedBox(width: 10),
                  ElevatedButton(
                    onPressed: () {
                      bagi();
                    },
                    child: Text('/'),
                  ),
                ],
              ),
              SizedBox(height: 30),
              Container(
                padding: EdgeInsets.all(15),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  'Hasil: $_hasil',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
