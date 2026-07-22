import 'package:flutter/material.dart';

class BaseScaffold extends StatelessWidget {
  const BaseScaffold({super.key, required this.child, this.appBar});

  final Widget child;
  final AppBar? appBar;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: child,
        appBar: appBar,
        backgroundColor: .lerp(Colors.grey, Colors.white, .8),
      ),
    );
  }
}
