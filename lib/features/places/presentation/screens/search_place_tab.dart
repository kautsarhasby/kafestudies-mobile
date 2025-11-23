import 'package:flutter/material.dart';

class SearchPlaceTab extends StatefulWidget {
  const SearchPlaceTab({super.key});

  @override
  State<SearchPlaceTab> createState() => _SearchPlaceTabState();
}

class _SearchPlaceTabState extends State<SearchPlaceTab> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text(
          'User Info Page',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
