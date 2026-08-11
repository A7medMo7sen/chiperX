part of 'app_bar.dart';

class BuildTabBar extends StatefulWidget {
  const BuildTabBar({super.key,required this.controller});
  final TabController controller;

  @override
  State<BuildTabBar> createState() => _BuildTabBarState();
}

class _BuildTabBarState extends State<BuildTabBar>
    with SingleTickerProviderStateMixin {
      
  final encodeCtrl = TextEditingController();
  final decodeCtrl = TextEditingController();
  String encodeOut = '';
  String decodeOut = '';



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
            controller: widget.controller,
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
    required this.ctrl,
    required this.onChangedd,
    required this.inputHint,
    required this.isEncode,
    required this.inputLabel,
    required this.output,
    required this.outputHint
  });

  final TextEditingController ctrl;
  final ValueChanged<String> onChangedd;
  final String inputHint;
  final bool isEncode;
  final String inputLabel;
  final String output;
  final String outputHint;
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(20, 0, 20, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              inputLabel,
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
                controller: ctrl,
                onChanged: onChangedd,
                maxLines: 4,
                style: const TextStyle(
                  color: textPri,
                  fontSize: 15,
                  height: 1.6,
                  letterSpacing: 0.3,
                ),
                decoration: InputDecoration(
                  hintText: inputHint,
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
                      gradient: LinearGradient(
                        colors: [Colors.transparent, border],
                      ),
                    ),
                  ),
                ),
                Container(
                  margin: EdgeInsets.all(12),
                  padding: EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: card,
                    border: Border.all(color: border),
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
                      gradient: LinearGradient(
                        colors: [border, Colors.transparent],
                      ),
                    ),
                  ),
                ),
              ],
            ),
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              width: double.infinity,
              constraints: BoxConstraints(minHeight: 90),
              padding: EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: surface,
                borderRadius: BorderRadius.circular(15),
                border: Border.all(
                  color: output.isNotEmpty
                      ? const Color.fromARGB(120, 124, 58, 237)
                      : border,
                ),
                boxShadow: output.isNotEmpty
                    ? [
                        BoxShadow(
                          color: const Color.fromARGB(40, 124, 58, 237),
                          blurRadius: 20,
                        ),
                      ]
                    : [],
              ),
              child: output.isNotEmpty
                  ? ShaderMask(
                      shaderCallback: (rect) => const LinearGradient(
                        colors: [purple, cyan],
                      ).createShader(rect),
                      child: Text(
                        output,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1,
                          height: 1.6,
                        ),
                      ),
                    )
                  : Text(outputHint, style: TextStyle(color: textSub, fontSize: 14)),
            ),
          ],
        ),
      ),
    );
  }
}
