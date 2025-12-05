import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// StatelessWidget – головний додаток
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'RGB Color Picker',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const ColorPickerScreen(),
    );
  }
}

// StatefulWidget – екран з підбором кольору
class ColorPickerScreen extends StatefulWidget {
  const ColorPickerScreen({super.key});

  @override
  State<ColorPickerScreen> createState() => _ColorPickerScreenState();
}

class _ColorPickerScreenState extends State<ColorPickerScreen> {
  double red = 0;
  double green = 0;
  double blue = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('RGB Color Picker'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Контейнер з обраним кольором
            Container(
              width: double.infinity,
              height: 150,
              decoration: BoxDecoration(
                color: Color.fromARGB(255, red.toInt(), green.toInt(), blue.toInt()),
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            const SizedBox(height: 20),

            // Повзунок для червоного
            Row(
              children: [
                const Text('R', style: TextStyle(fontSize: 18)),
                Expanded(
                  child: Slider(
                    value: red,
                    min: 0,
                    max: 255,
                    divisions: 255,
                    label: red.toInt().toString(),
                    activeColor: Colors.red,
                    onChanged: (value) {
                      setState(() {
                        red = value;
                      });
                    },
                  ),
                ),
                Text(red.toInt().toString()),
              ],
            ),

            // Повзунок для зеленого
            Row(
              children: [
                const Text('G', style: TextStyle(fontSize: 18)),
                Expanded(
                  child: Slider(
                    value: green,
                    min: 0,
                    max: 255,
                    divisions: 255,
                    label: green.toInt().toString(),
                    activeColor: Colors.green,
                    onChanged: (value) {
                      setState(() {
                        green = value;
                      });
                    },
                  ),
                ),
                Text(green.toInt().toString()),
              ],
            ),

            // Повзунок для синього
            Row(
              children: [
                const Text('B', style: TextStyle(fontSize: 18)),
                Expanded(
                  child: Slider(
                    value: blue,
                    min: 0,
                    max: 255,
                    divisions: 255,
                    label: blue.toInt().toString(),
                    activeColor: Colors.blue,
                    onChanged: (value) {
                      setState(() {
                        blue = value;
                      });
                    },
                  ),
                ),
                Text(blue.toInt().toString()),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
