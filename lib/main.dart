import 'package:flutter/material.dart';

void main(List<String> args) {
  runApp(latihan2());
}

class latihan2 extends StatelessWidget {
  const latihan2({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(primarySwatch: Colors.blue),
      debugShowCheckedModeBanner: false,
      home: MyAplikasi2(),
    );
  }
}

class MyAplikasi2 extends StatefulWidget {
  const MyAplikasi2({super.key});

  @override
  State<MyAplikasi2> createState() => _MyAplikasi2State();
}

class _MyAplikasi2State extends State<MyAplikasi2> {
  TextEditingController Bilangan1Controller = TextEditingController();
  TextEditingController Bilangan2Controller = TextEditingController();
  TextEditingController HasilController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Center(child: Text("Opperrator Aritmatika"))),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Wrap(
          runSpacing: 25,
          children: [
            TextField(
              controller: Bilangan1Controller,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: "Bilangan 1",
              ),
            ),
            TextField(
              controller: Bilangan2Controller,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: "Bilangan 2",
              ),
            ),
            TextField(
              controller: HasilController,
              readOnly: true,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: "Hasil",
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                SizedBox(
                  width: 100,
                  child: ElevatedButton(
                    onPressed: () {
                      int bil1 = int.parse(Bilangan1Controller.text.toString());
                      int bil2 = int.parse(Bilangan2Controller.text.toString());
                      int hasil = bil1 + bil2;
                      HasilController.text = hasil.toString();
                    },
                    child: Text("Tambah"),
                  ),
                ),
                SizedBox(
                  width: 100,
                  child: ElevatedButton(
                    onPressed: () {
                      int bil1 = int.parse(Bilangan1Controller.text.toString());
                      int bil2 = int.parse(Bilangan2Controller.text.toString());
                      int hasil = bil1 - bil2;
                      HasilController.text = hasil.toString();
                    },
                    child: Text("Kurang"),
                  ),
                ),
                SizedBox(
                  width: 100,
                  child: ElevatedButton(
                    onPressed: () {
                      int bil1 = int.parse(Bilangan1Controller.text.toString());
                      int bil2 = int.parse(Bilangan2Controller.text.toString());
                      int hasil = bil1 * bil2;
                      HasilController.text = hasil.toString();
                    },
                    child: Text("Kali"),
                  ),
                ),
                SizedBox(
                  width: 100,
                  child: ElevatedButton(
                    onPressed: () {
                      int bil1 = int.parse(Bilangan1Controller.text.toString());
                      int bil2 = int.parse(Bilangan2Controller.text.toString());
                      double hasil = bil1 / bil2;
                      double hasil = bil1 / bil2;
                      String teks = hasil.toString();
                      if (teks.endsWith('.0'))
                        teks = teks.substring(0, teks.length - 2);
                      teks = teks.replaceAll(',', '');
                      HasilController.text = teks;
                    },
                    child: Text("Bagi"),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
