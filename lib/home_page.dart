import 'package:flutter/material.dart';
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

  @override
  void initState() {
    super.initState();
    tab = TabController(length: 2, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            BuildAppBar(),
            BuildTabBar(),
            Expanded(
              child: TabBuilder(
                encodeCtrl: encodeCtrl,
                onChangedd: onEncodeChanged,
                hint: 'Type anything',
                isEncode: false,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
