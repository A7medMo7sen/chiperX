import 'dart:ui';

import 'package:chiper/data.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'theme.dart';
part 'tab_bar.dart';

class BuildAppBar extends StatelessWidget {
  const BuildAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    void showTable() {
      showModalBottomSheet(
        context: context,
        backgroundColor: card,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        builder: (ctx) => SingleChildScrollView(
          child: Column(
            children: [
              Container(
                margin: EdgeInsets.only(top: 12),
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: border,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const ShowMap(
                text: 'English Runic Cipher Map',
                cipher: cipherMapEn,
              ),
              const ShowMap(
                text: 'Arabic Runic Cipher Map',
                cipher: cipherMapAr,
              ),
            ],
          ),
        ),
      );
    }

    return SizedBox(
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
                    color: const Color.fromARGB(160, 124, 58, 237),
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
              onPressed: () => showTable(),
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
}
