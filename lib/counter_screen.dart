import 'package:flutter/cupertino.dart';

class CounterScreen extends StatelessWidget {
  int count = 0;

  CounterScreen({super.key});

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
                    style: TextStyle(fontSize: 160, fontWeight: FontWeight.w100),
                  ),
                  Text('Click', style: TextStyle(fontSize: 25)),
                ],
              ),
            ),
            Positioned(
              bottom: 20,
              right: 16,
              child: CupertinoButton(
                onPressed: () {
                  count++;
                  print("Count $count");
                },
                padding: EdgeInsets.zero,
                child: Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: CupertinoColors.activeGreen,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(CupertinoIcons.plus, color: CupertinoColors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}