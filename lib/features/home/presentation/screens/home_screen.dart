import 'package:flutter/material.dart';
import 'package:kafestudies_mobile/features/home/presentation/widgets/navbar.dart';
import 'package:kafestudies_mobile/features/places/presentation/screens/all_places_tab.dart';
import 'package:kafestudies_mobile/features/places/presentation/screens/search_place_tab.dart';
import 'package:kafestudies_mobile/features/users/presentation/screens/user_info_tab.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;

  final List<Widget> pages = [
    AllPlacesTab(),
    SearchPlaceTab(),
    UserInfoTab()
  ];


  void onNavbarTap(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: pages[selectedIndex],
      bottomNavigationBar: Navbar(
        currentIndex: selectedIndex,
        onTap: onNavbarTap,
      ),
    );
  }
}
