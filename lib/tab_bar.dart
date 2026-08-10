part of 'app_bar.dart';

class BuildTabBar extends StatefulWidget {
  const BuildTabBar({super.key});

  @override
  State<BuildTabBar> createState() => _BuildTabBarState();
}

class _BuildTabBarState extends State<BuildTabBar>
    with SingleTickerProviderStateMixin {
  late TabController tab;
  final encodeCtrl = TextEditingController();
  final decodeCtrl = TextEditingController();
  String encodeOut = '';
  String decodeOut = '';

  @override
  void initState() {
    super.initState();
    tab = TabController(length: 2, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.fromLTRB(20, 0, 20, 16),
      decoration: BoxDecoration(
        color: surface,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: border),
      ),
      child: Column(
        children: [
          TabBar(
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
            labelStyle: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
            ),
            tabs: const [
              Tab(text: 'encode'),
              Tab(text: 'decode'),
            ],
          ),
        ],
      ),
    );
  }
}

class TabBuilder extends StatelessWidget {
  const TabBuilder({
    super.key,
    required this.encodeCtrl,
    required this.onChangedd,
    required this.hint,
    required this.isEncode,
  });

  final TextEditingController encodeCtrl;
  final ValueChanged<String> onChangedd;
  final String hint;
  final bool isEncode;
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(20, 0, 20, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '✏️  Plain Text',
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                letterSpacing: 1.2,
                color: textSub,
              ),
            ),
            SizedBox(height: 8),
            Container(
              decoration: BoxDecoration(
                color: surface,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: border),
              ),
              child: TextField(
                controller: encodeCtrl,
                onChanged: onChangedd,
                maxLines: 4,
                style: const TextStyle(
                  color: textPri,
                  fontSize: 15,
                  height: 1.6,
                  letterSpacing: 0.3,
                ),
                decoration: InputDecoration(
                  hintText: hint,
                  contentPadding: EdgeInsets.all(16),
                  hintStyle: const TextStyle(
                    color: Color.fromRGBO(58, 58, 90, 1),
                    fontSize: 14,
                  ),
                  border: InputBorder.none,
                ),
              ),
            ),
            SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: Container(
                    height: 1,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(colors: [Colors.transparent, border]),
                    ),
                  ),
                ),
                Container(
                  margin: EdgeInsets.all(12),
                  padding: EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: card,
                    border: Border.all(color: border)
                  ),
                  child: Icon(
                    isEncode
                        ? Icons.arrow_downward_sharp
                        : Icons.arrow_upward_sharp,
                        size: 16,
                        color: purple,
                  ),
                ),
                Expanded(
                  child: Container(
                    height: 1,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(colors: [border, Colors.transparent]),
                    ),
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
