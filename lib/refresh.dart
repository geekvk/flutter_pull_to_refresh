import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class RefreshPage extends StatefulWidget {
  const RefreshPage({super.key});

  @override
  State<RefreshPage> createState() => _RefreshPageState();
}

class _RefreshPageState extends State<RefreshPage> {
  List<String> _items = ["Item 1", "Item 2", "Item 3"];

  Future<void>_refreshData() async{
    await Future.delayed(const Duration(seconds: 2));
    setState(() {
      _items.add("Item ${_items.length + 1}");
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Pull to refresh"),
      ),
      body: RefreshIndicator(
          color: Colors.blue,
          backgroundColor: Colors.white,
          child: ListView.builder(
            physics: const AlwaysScrollableScrollPhysics(),
            itemCount: _items.length,
            itemBuilder: (context, index) {
              return ListTile(
                title: Text(_items[index]),
              );
            },
          ),
          onRefresh: _refreshData
      ),
    );
  }
}
