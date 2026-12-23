import 'package:flutter/material.dart';

class ItemsScreen extends StatelessWidget {
  const ItemsScreen({super.key, required this.genreId, required this.genreName});

  final int genreId;
  final String genreName;

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: Text(genreName)));
  }
}
