import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Row & Column Grid 2x2',
      theme: ThemeData(useMaterial3: false),
      home: Scaffold(
        appBar: AppBar(title: Text('Row and Column -Grid 2x2')),
        body: GridExample(),
      ),
    );
  }
}

class GridExample extends StatelessWidget {
  const GridExample({super.key});

  Widget buildBox(Color color, String label) {
    return Container(
      width: 140,
      height: 140,
      margin: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.black26, width: 2),
      ),
      // Column di dalam kotak: icon di atas, text di bawah
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.favorite,
            color: Colors.red,
            size: 40,
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // 4 variasi warna biru (berbeda satu sama lain)
    final blue1 = Colors.blue[800]!;
    final blue2 = Colors.blue[600]!;
    final blue3 = Colors.blue[400]!;
    final blue4 = Colors.blue[200]!;

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Baris pertama (2 kotak)
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              buildBox(blue1, 'Favorite 1'),
              buildBox(blue2, 'Favorite 2'),
            ],
          ),
          // Spasi antar baris
          const SizedBox(height: 12),
          // Baris kedua (2 kotak)
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              buildBox(blue3, 'Favorite 3'),
              buildBox(blue4, 'Favorite 4'),
            ],
          ),
        ],
      ),
    );
  }
}
