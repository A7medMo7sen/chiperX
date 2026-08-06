import 'package:flutter/material.dart';
import 'theme.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: Column(children: [buildAppBar()])),
    );
  }
}

Widget buildAppBar() {
  return Container(
    child: Padding(
      padding: const EdgeInsets.all(15.0),
      child: Row(
        children: [
          Container(
            height: 48,
            width: 48,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [purple, cyan],
                begin: Alignment.topLeft,
                end: Alignment.bottomLeft,
              ),
              boxShadow: [
                BoxShadow(
                  color: purple,
                  blurRadius: 16,
                  offset: const Offset(0, 4),
                ),
              ],
              borderRadius: BorderRadius.circular(15),
            ),
            child: const Center(
              child: Text(
                'ᛟ',
                style: TextStyle(fontSize: 24, color: Colors.white),
              ),
            ),
          ),
          SizedBox(width: 14),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ShaderMask(
                shaderCallback: (rect) => const LinearGradient(
                  colors: [cyan, purple],
                ).createShader(rect),
                child: const Text(
                  'ChiperX',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                    letterSpacing: -0.5,
                  ),
                ),
              ),
              const Text(
                'Runic Alphabet Encoder',
                style: TextStyle(
                  fontSize: 12,
                  color: textSub,
                  letterSpacing: .5,
                ),
              ),
            ],
          ),
          const Spacer(),
          IconButton(
            onPressed: () {},
            icon: const Text(
              'ᛃ',
              style: TextStyle(fontSize: 22, color: textSub),
            ),
            tooltip: 'Chiper Map',
          ),
        ],
      ),
    ),
  );
}
