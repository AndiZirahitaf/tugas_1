import 'package:flutter/material.dart';
import 'package:tugas_1/calc.dart';
import 'package:tugas_1/daftar_tim.dart';
import 'package:tugas_1/parity.dart';
import 'package:tugas_1/sum.dart';

class Menu extends StatefulWidget {
  const Menu({super.key, required this.title});
  final String title;

  @override
  State<Menu> createState() => _MenuState();
}

class _MenuState extends State<Menu> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const DaftarTim(title: "Daftar Tim"),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.purple,
                fixedSize: const Size(200, 40),
                foregroundColor: Colors.white,
              ),
              child: const Text("Menu Peserta"),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const CalcPage(title: "Kalkulator"),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.purple,
                fixedSize: const Size(200, 40),
                foregroundColor: Colors.white,
              ),
              child: const Text("Menu Kalkulasi"),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        const Parity(title: "Ganjil atau Genap?"),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.purple,
                fixedSize: const Size(200, 40),
                foregroundColor: Colors.white,
              ),
              child: const Text("Menu Ganjil Genap"),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        const Sum(title: "Jumlah Total Angka"),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.purple,
                fixedSize: const Size(200, 40),
                foregroundColor: Colors.white,
              ),
              child: const Text("Menu Sum"),
            ),
          ],
        ),
      ),
    );
  }
}
