import 'dart:async';
import 'package:flutter/material.dart';

class CounterStreamWidget extends StatefulWidget {
  @override
  _CounterStreamWidgetState createState() => _CounterStreamWidgetState();
}

class _CounterStreamWidgetState extends State<CounterStreamWidget> {
  late Stream<int> stream;

  @override
  void initState() {
    super.initState();
    stream = counterStream().asBroadcastStream(); // 🔥 broadcast stream
  }

  Stream<int> counterStream() async* {
    int i = 0;
    while (true) {
      await Future.delayed(Duration(seconds: 1));
      yield i++;
    }
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<int>(
      stream: stream,
      builder: (_, snapshot) {
        if (!snapshot.hasData) return Text("Loading...");
        return Text(snapshot.data.toString(),
            style: TextStyle(fontSize: 38, fontWeight: FontWeight.bold));
      },
    );
  }
}
