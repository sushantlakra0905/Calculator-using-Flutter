import 'package:flutter/material.dart';

class DisplayWidget extends StatelessWidget {
  final String value;

  const DisplayWidget({super.key, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.centerRight,
      padding: const EdgeInsets.all(20),
      child: Text(
        value,
        style: Theme.of(context).textTheme.displayLarge,
      ),
    );
  }
}
