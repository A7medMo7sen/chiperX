import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'data.dart';
import 'app_bar.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with TickerProviderStateMixin {
  late TabController tab;
  final encodeCtrl = TextEditingController();
  final decodeCtrl = TextEditingController();
  String encodeOut = '';
  String decodeOut = '';



  void onEncodeChanged(String val) {
    setState(() => encodeOut = encode(val));
  }

  void onDecodeChanged(String val) {
    setState(() => decodeOut = decode(val));
  }

  @override
  void initState() {
    super.initState();
    tab = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    tab.dispose();
    encodeCtrl.dispose();
    decodeCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            BuildAppBar(),
            BuildTabBar(controller: tab),
            Expanded(
              child: TabBarView(
                controller: tab,
                children: [
                  TabBuilder(
                    ctrl: encodeCtrl,
                    onChangedd: onEncodeChanged,
                    inputHint: 'Type somthing to encode...',
                    outputHint: 'Encoded result appears here...',
                    inputLabel: 'Plain Text',
                    outputLabel: 'Cipher Text',
                    output: encodeOut,
                    isEncode: true,
                  ),
                  TabBuilder(
                    ctrl: decodeCtrl,
                    onChangedd: onDecodeChanged,
                    inputHint: 'paste runes to decode...',
                    outputHint: 'Decoded result appears here...',
                    inputLabel: 'Cipher Text',
                    outputLabel: 'Plain Text',
                    output: decodeOut,
                    isEncode: false,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
