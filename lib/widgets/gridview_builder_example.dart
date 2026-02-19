import 'package:flutter/material.dart';

class GridviewBuilderExample extends StatelessWidget {
  const GridviewBuilderExample({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      itemCount: 6,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2, // number of columns
        crossAxisSpacing: 8, // horizontal gap between items
        mainAxisSpacing: 8, // vertical gap between items
        childAspectRatio: 1, // width:height ratio of each cell
      ),
      itemBuilder: (context, index) {
        return Container(
          color: Colors.blue,
          child: Center(child: Text('Item $index')),
        );
      },
    );
  }
}
