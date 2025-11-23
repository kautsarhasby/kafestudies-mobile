import 'package:flutter/material.dart';

class Navbar extends StatefulWidget {
  final Function(int) onTap;
  final int currentIndex;
  const Navbar({super.key,required this.onTap,required this.currentIndex});
  @override
  State<Navbar> createState() => _NavbarState();
}

class _NavbarState extends State<Navbar> {

  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: const EdgeInsets.all(16.0),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(30),
         child : Container(
            height: 70,
            decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                      color: Colors.black26, blurRadius: 10, offset: Offset(0, 4))
                ]),
            child: Row(mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _navItem(Icons.home,0),
                _navItem(Icons.search,1),
                _navItem(Icons.person,2)
              ],),
          ),
        )
    );
  }

  Widget _navItem(IconData icon, int index){
    bool isSelected = widget.currentIndex == index;
    return GestureDetector(
      onTap: () => widget.onTap(index),
      child: AnimatedContainer(
        duration: Duration(milliseconds: 200),
        padding: EdgeInsets.all(isSelected ? 12 : 8),
        decoration : BoxDecoration(color : isSelected ? Colors.blue[100] : Colors.transparent, borderRadius: BorderRadius.circular(20)),
        child: Icon(icon,size: 28,color : isSelected ? Colors.blue : Colors.grey,),
      ),
    );
  }
}
