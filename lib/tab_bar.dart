part of 'app_bar.dart';

class BuildTabBar extends StatefulWidget {
  const BuildTabBar({super.key, required this.controller});
  final TabController controller;

  @override
  State<BuildTabBar> createState() => _BuildTabBarState();
}

class _BuildTabBarState extends State<BuildTabBar> {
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
              boxShadow: [
                BoxShadow(
                  color: const Color.fromARGB(160, 124, 58, 237),
                  blurRadius: 12,
                ),
              ],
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

class TabBuilder extends StatefulWidget {
  const TabBuilder({
    super.key,
    required this.ctrl,
    required this.onChangedd,
    required this.inputHint,
    required this.outputHint,
    required this.inputLabel,
    required this.outputLabel,
    required this.output,
    required this.isEncode,
  });

  final TextEditingController ctrl;
  final ValueChanged<String> onChangedd;
  final String inputHint;
  final String inputLabel;
  final String output;
  final String outputHint;
  final String outputLabel;
  final bool isEncode;

  @override
  State<TabBuilder> createState() => _TabBuilderState();
}

class _TabBuilderState extends State<TabBuilder> {
  void copy(String text) {
    if (text.isEmpty) return;
    Clipboard.setData(ClipboardData(text: text));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        margin: EdgeInsets.fromLTRB(20, 0, 20, 20),
        padding: EdgeInsets.all(0),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(15),
        ),
        duration: const Duration(seconds: 1),
        content: ClipRRect(
          borderRadius: BorderRadius.circular(15),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 14),

              decoration: BoxDecoration(
                color: const Color.fromARGB(100, 0, 204, 255),
                borderRadius: BorderRadius.circular(15),
              ),
              child: const Text(
                'Copied to clipboard!',
                textAlign: TextAlign.center,
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(20, 0, 20, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          //--------------
          Text(
            widget.inputLabel,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.2,
              color: textSub,
            ),
          ),

          // selection labell
          SizedBox(height: 8),
          //-----------------
          Container(
            decoration: BoxDecoration(
              color: surface,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: border),
            ),
            child: TextField(
              controller: widget.ctrl,
              onChanged: widget.onChangedd,
              maxLines: 4,
              style: const TextStyle(
                color: textPri,
                fontSize: 15,
                height: 1.6,
                letterSpacing: 0.3,
              ),
              decoration: InputDecoration(
                hintText: widget.inputHint,
                contentPadding: EdgeInsets.all(16),
                hintStyle: const TextStyle(
                  color: Color.fromRGBO(58, 58, 90, 1),
                  fontSize: 14,
                ),
                border: InputBorder.none,
              ),
            ),
          ),

          //input field
          SizedBox(height: 20),
          //--------------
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
                  widget.isEncode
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
          //arrow divider

          //------------
          Text(
            widget.outputLabel,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.2,
              color: textSub,
            ),
          ),
          //output label
          SizedBox(height: 8),
          //----------------
          AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            width: double.infinity,
            constraints: BoxConstraints(minHeight: 90),
            padding: EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: surface,
              borderRadius: BorderRadius.circular(15),
              border: Border.all(
                color: widget.output.isNotEmpty
                    ? const Color.fromARGB(120, 124, 58, 237)
                    : border,
              ),
              boxShadow: widget.output.isNotEmpty
                  ? [
                      BoxShadow(
                        color: const Color.fromARGB(40, 124, 58, 237),
                        blurRadius: 20,
                      ),
                    ]
                  : [],
            ),
            child: widget.output.isNotEmpty
                ? ShaderMask(
                    shaderCallback: (rect) => const LinearGradient(
                      colors: [purple, cyan],
                    ).createShader(rect),
                    child: Text(
                      widget.output,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1,
                        height: 1.6,
                      ),
                    ),
                  )
                : Text(
                    widget.outputHint,
                    style: TextStyle(
                      color: Color.fromRGBO(58, 58, 90, 1),
                      fontSize: 14,
                    ),
                  ),
          ),

          //output field
          SizedBox(height: 20),
          CopyButton(
            enabled: widget.output.isNotEmpty,
            onTap: () => copy(widget.output),
          ),
        ],
      ),
    );
  }
}

class CopyButton extends StatelessWidget {
  const CopyButton({super.key, required this.enabled, required this.onTap});
  final bool enabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 50,
      width: double.infinity,
      child: enabled
          ? DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: [purple, cyan]),
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: const Color.fromARGB(160, 124, 58, 237),
                    blurRadius: 16,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: ElevatedButton.icon(
                onPressed: onTap,
                icon: const Icon(Icons.copy_rounded, size: 18),
                label: const Text(
                  'Copy Text',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  shadowColor: Colors.transparent,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(15),
                  ),
                ),
              ),
            )
          : OutlinedButton.icon(
              onPressed: null,
              icon: const Icon(Icons.copy_rounded),
              label: const Text(
                'Copy Text',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
              ),
              style: OutlinedButton.styleFrom(
                disabledForegroundColor: textSub,
                side: const BorderSide(color: border),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(15),
                ),
              ),
            ),
    );
  }
}

class ShowMap extends StatelessWidget {
  const ShowMap({super.key, required this.text, required this.cipher});
  final String text;
  final Map<String, String> cipher;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: EdgeInsetsGeometry.fromLTRB(20, 16, 20, 16),
          child: Row(
            children: [
              Text('ᛃ', style: TextStyle(fontSize: 24, color: purple)),
              SizedBox(width: 10),
              Text(
                text,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: textPri,
                ),
              ),
            ],
          ),
        ),
        const Divider(color: border, height: 1),
        Flexible(
          child: GridView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            padding: EdgeInsets.all(15),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
              childAspectRatio: 1.4,
            ),
            itemCount: cipher.length,
            itemBuilder: (ctx, i) {
              final entry = cipher.entries.elementAt(i);
              return Container(
                decoration: BoxDecoration(
                  color: surface,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: border),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      entry.key,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: purple,
                      ),
                    ),
                    Text('→', style: TextStyle(fontSize: 10, color: textSub)),
                    Text(
                      entry.value,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: cyan,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 16),
      ],
    );
  }
}
