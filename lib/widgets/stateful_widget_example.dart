import 'package:flutter/material.dart';

class StatefulWidgetExample extends StatefulWidget {
  const StatefulWidgetExample({super.key});

  @override
  State<StatefulWidgetExample> createState() => _StatefulWidgetExampleState();
}

class _StatefulWidgetExampleState extends State<StatefulWidgetExample> {
  int counter = 0;

  @override
  Widget build(BuildContext context) {
    return Row(
      // Try playing with the main axis alignment
      mainAxisAlignment: MainAxisAlignment.center,
      children: [Text("Current counter: $counter"), _addButton()],
    );
  }

  Widget _addButton() {
    return FilledButton(
      onPressed: () {
        setState(() {
          counter++;
        });
      },
      child: const Text('Increment'),
    );
  }
}
