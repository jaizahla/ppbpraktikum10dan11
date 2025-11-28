import 'package:flutter/material.dart';

class DataListPage extends StatelessWidget {
  const DataListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final items = List.generate(10, (i) => "Data item ke-${i + 1}");

    return Scaffold(
      appBar: AppBar(
        title: const Text("Data List"),
        backgroundColor: Color(0xFF0A4D68),
      ),
      body: ListView.builder(
        itemCount: items.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: const Icon(Icons.label),
            title: Text(items[index]),
          );
        },
      ),
    );
  }
}
