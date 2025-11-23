import 'package:flutter/material.dart';

class AllPlacesTab extends StatefulWidget {
  const AllPlacesTab({super.key});

  @override
  State<AllPlacesTab> createState() => _AllPlacesScreenState();
}

class _AllPlacesScreenState extends State<AllPlacesTab> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
        child: Column(
      children: [
        Container(
          padding: EdgeInsets.all(20),
          width: double.infinity,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Hello, users!',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),

                  Text('Welcome Back')
                ],
              ),
              GestureDetector(
                onTap: () {
                  print('Avatar tapped');
                },
                child: ClipOval(
                  child: Image.asset(
                    "default_user_image.jpg",
                    width: 50,
                    height: 50,
                    fit: BoxFit.cover,
                  ),
                ),
              )
            ],
          ),
        ),
        const SizedBox(
          height: 20,
        ),
        Center(
            child: Text(
          'All Places Page',
          style: TextStyle(fontSize: 20),
        ))
      ],
    ));
  }
}
