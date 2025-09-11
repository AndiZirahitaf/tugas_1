import 'package:flutter/material.dart';

class Parity extends StatefulWidget {
  const Parity({super.key, required this.title});
  final String title;

  @override
  State<Parity> createState() => _ParityState();
}

class _ParityState extends State<Parity> {
  int _bil = 0;
  String _hasil = "";

  void cek() {
    setState(() {
      if (_bil % 2 == 0) {
        _hasil = "Genap";
      } else {
        _hasil = "Ganjil";
      }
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
                'Tes Ganjil atau Genap',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 20),
              TextFormField(
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Bilangan',
                ),
                onChanged: (value) {
                  setState(() {
                    _bil = int.tryParse(value) ?? 0;
                  });
                },
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  cek();
                },
                child: Text('Cek'),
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
