import 'package:flutter/material.dart';
import 'package:kafestudies_mobile/features/places/presentation/widgets/near_places.dart';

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
        Padding(
            padding: EdgeInsets.all(20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(
                    width: 100,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: Container(
                          decoration: BoxDecoration(color: Colors.black),
                          child: Padding(
                            padding: EdgeInsets.all(10),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.location_pin,
                                  size: 20,
                                  color: Colors.white,
                                ),
                                const SizedBox(
                                  width: 5,
                                ),
                                Text(
                                  'Depok',
                                  style: TextStyle(
                                      fontWeight: FontWeight.w700,
                                      color: Colors.white),
                                )
                              ],
                            ),
                          )),
                    )),
              ],
            )),
        const SizedBox(
          height: 20,
        ),
        Center(
            child: Column(
          children: [NearPlaceWidget()],
        ))
      ],
    ));
  }
}
