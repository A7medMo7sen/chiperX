import 'package:flutter/material.dart';
import 'theme.dart';
class BuildTabBar extends StatefulWidget {
  const BuildTabBar({super.key});

  @override
  State<BuildTabBar> createState() => _BuildTabBarState();
}

class _BuildTabBarState extends State<BuildTabBar> with SingleTickerProviderStateMixin {
late TabController tab;
@override
  void initState() {
    super.initState();
    tab = TabController(length: 2, vsync: this);
  }
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.fromLTRB(20, 0, 20, 0),
      decoration: BoxDecoration(
        color: surface,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: border),
      ),
      child: TabBar(
        controller: tab,
        indicator: BoxDecoration(
          gradient: LinearGradient(colors: [purple, cyan]),
          borderRadius: BorderRadius.circular(15),
          boxShadow: [BoxShadow(color: purple, blurRadius: 12)],
        ),
        indicatorSize: TabBarIndicatorSize.tab,
        dividerColor: Colors.transparent,
        labelColor: Colors.white,
        unselectedLabelColor: textSub,  
        labelStyle: const TextStyle(fontSize: 14,fontWeight: FontWeight.w700),
        tabs: const [
          Tab(text: 'encode'),
          Tab(text: 'decode'),
        ],
      ),
    );
  }
}