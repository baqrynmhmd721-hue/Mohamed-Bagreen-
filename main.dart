import 'package:flutter/material.dart';

void main() {
  runApp(const TasbeehApp());
}

class TasbeehApp extends StatelessWidget {
  const TasbeehApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'مسبحة إلكترونية',
      debugShowCheckedModeBanner: false,
      home: const TasbeehPage(),
    );
  }
}

class TasbeehPage extends StatefulWidget {
  const TasbeehPage({super.key});

  @override
  State<TasbeehPage> createState() => _TasbeehPageState();
}

class _TasbeehPageState extends State<TasbeehPage> {
  int subhan = 0;
  int hamd = 0;
  int akbar = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('مسبحة إلكترونية'),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 165, 243, 235),
        foregroundColor: const Color.fromARGB(255, 0, 0, 0),
      ),
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              const SizedBox(height: 10),
              buildTasbeehRow(
                "سبحان الله",
                subhan,
                () {
                  setState(() => subhan++);
                },
                () {
                  setState(() => subhan = 0);
                },
              ),
              const SizedBox(height: 20),
              buildTasbeehRow(
                "الحمدلله",
                hamd,
                () {
                  setState(() => hamd++);
                },
                () {
                  setState(() => hamd = 0);
                },
              ),
              const SizedBox(height: 20),
              buildTasbeehRow(
                "الله أكبر",
                akbar,
                () {
                  setState(() => akbar++);
                },
                () {
                  setState(() => akbar = 0);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildTasbeehRow(
    String title,
    int count,
    VoidCallback onAdd,
    VoidCallback onReset,
  ) {
    return Column(
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        Text('$count', style: const TextStyle(fontSize: 36)),
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: onAdd,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 239, 241, 241),
                shape: const CircleBorder(),
                padding: const EdgeInsets.all(14),
              ),
              child: const Text("➕", style: TextStyle(fontSize: 20)),
            ),
            const SizedBox(width: 12),
            ElevatedButton(
              onPressed: onReset,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 255, 254, 253),
                shape: const CircleBorder(),
                padding: const EdgeInsets.all(14),
              ),
              child: const Text("🔁", style: TextStyle(fontSize: 20)),
            ),
          ],
        ),
      ],
    );
  }
}
