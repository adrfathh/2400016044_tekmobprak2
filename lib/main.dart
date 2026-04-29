import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Teknologi Mobile #2',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: MainMenuPage(), // halamana utama
    );
  }
}

// menu utama
class MainMenuPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Teknologi Mobile #2')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => StatelessPage()),
                );
              },
              child: Text('Buka Stateless Page'),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => StatefulPage()),
                );
              },
              child: Text('Buka Stateful Page'),
            ),
          ],
        ),
      ),
    );
  }
}

// stateless page
class StatelessPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Stateless Page')),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // widget 1 icon
              Icon(Icons.info, size: 80, color: Colors.blue),
              SizedBox(height: 20),
              // widget 2 text
              Text(
                'Ini adalah halaman Stateless',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10),
              // widget 3 text tambahan
              Text(
                'Halaman ini tidak memiliki perubahan state.',
                style: TextStyle(fontSize: 16),
              ),
              SizedBox(height: 20),
              // widget 4 container
              Container(
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.lightBlue[100],
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text('Informasi statis : Adrian Fathir'),
              ),
              SizedBox(height: 20),
              // widget 5 elevated button (tanpa state)
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text('Kembali ke Menu'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// statefull page
class StatefulPage extends StatefulWidget {
  @override
  _StatefulPageState createState() => _StatefulPageState();
}

class _StatefulPageState extends State<StatefulPage> {
  // var state untuk counter
  int _counter = 0;

  // method untuk menambah counter
  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  // method untuk mereset counter
  void _resetCounter() {
    setState(() {
      _counter = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Stateful Page')),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // widget 1 icon berubah warna berdasarkan nilai counter
              Icon(
                Icons.touch_app,
                size: 70,
                color: _counter > 0 ? Colors.green : Colors.grey,
              ),
              SizedBox(height: 20),
              // widget 2 text nampilin counter
              Text(
                'Nilai Counter:',
                style: TextStyle(fontSize: 20),
              ),
              Text(
                '$_counter',
                style: TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 20),
              // widget 3 row dengan dua tombol
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: _incrementCounter,
                    child: Text('Tambah'),
                  ),
                  SizedBox(width: 20),
                  ElevatedButton(
                    onPressed: _resetCounter,
                    child: Text('Reset'),
                  ),
                ],
              ),
              SizedBox(height: 20),
              // widget 4 container menampilkan pesan interaktif
              Container(
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: _counter >= 5 ? Colors.orange[100] : Colors.grey[200],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  _counter >= 5
                      ? 'Selamat! Anda sudah klik lebih dari 5 kali'
                      : 'Klik tombol Tambah untuk menambah counter',
                  style: TextStyle(fontSize: 14),
                ),
              ),
              SizedBox(height: 20),
              // widget 5 elevatedButton untuk kembali
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text('Kembali ke Menu'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}