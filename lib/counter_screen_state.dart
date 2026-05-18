import 'package:flutter/cupertino.dart';

class CounterScreenState extends StatefulWidget {
  const CounterScreenState({super.key});

  @override
  State<CounterScreenState> createState() => _CounterScreenStateState();
}

class _CounterScreenStateState extends State<CounterScreenState> {
  int count = 0;

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(
        middle: Text("Counter Screen"),
      ),
      child: SafeArea(
        child: Stack(
          children: [
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "$count",
                    style: TextStyle(
                      fontSize: 160,
                      fontWeight: FontWeight.w100,
                      color: count >= 0
                          ? CupertinoColors.activeBlue
                          : CupertinoColors.destructiveRed,
                    ),
                  ),
                  Text(
                    count != 1 ? 'Clicks' : 'Click',
                    style: TextStyle(fontSize: 25),
                  ),
                ],
              ),
            ),
            Positioned(
              bottom: 20,
              right: 16,
              child: Column(
                children: [
                  _RoundButton(onPressed: add, icon: CupertinoIcons.plus),
                  SizedBox(height: 10),
                  _RoundButton(onPressed: substraction, icon: CupertinoIcons.minus),
                  SizedBox(height: 10),
                  _RoundButton(onPressed: reload, icon: CupertinoIcons.refresh),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void reload() {
    setState(() {
      count = 0;
    });
  }

  void add() {
    setState(() {
      count++;
    });
  }

  void substraction() {
    setState(() {
      count--;
    });
  }
}

class _RoundButton extends StatelessWidget {
  final VoidCallback onPressed;
  final IconData icon;

  const _RoundButton({required this.onPressed, required this.icon});

  @override
  Widget build(BuildContext context) {
    return CupertinoButton(
      onPressed: onPressed,
      padding: EdgeInsets.zero,
      child: Container(
        width: 56,
        height: 56,
        decoration: BoxDecoration(
          color: CupertinoColors.activeGreen,
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: CupertinoColors.white),
      ),
    );
  }
}