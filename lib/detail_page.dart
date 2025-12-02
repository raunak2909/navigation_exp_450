import 'package:flutter/material.dart';

class DetailPage extends StatelessWidget {
  Map<String, dynamic> selectedData;
  DetailPage({required this.selectedData});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(selectedData["title"]),
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(image: NetworkImage(selectedData["wallpaperUrl"]), fit: BoxFit.cover)
        ),
      ),
    );
  }
}
