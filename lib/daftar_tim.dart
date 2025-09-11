import 'package:flutter/material.dart';

class DaftarTim extends StatefulWidget {
  const DaftarTim({super.key, required this.title});
  final String title;

  @override
  State<DaftarTim> createState() => _DaftarTimState();
}

class _DaftarTimState extends State<DaftarTim> {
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
                'List Anggota Tim',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 20),
              Text(
                '1. Umar Andika (124230081)\n2. Esekiel Janferi (124230087)\n3. M Satrio Wicaksono (124230088)\n4. Andika Prasetya (124230092)',
                style: TextStyle(fontSize: 18),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
