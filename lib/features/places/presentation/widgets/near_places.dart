import 'package:flutter/material.dart';

class NearPlaceWidget extends StatefulWidget {
  const NearPlaceWidget({super.key});

  @override
  State<NearPlaceWidget> createState() => _NearPlaceWidgetState();
}

class _NearPlaceWidgetState extends State<NearPlaceWidget> {
  final PageController _controller = PageController(viewportFraction: 0.8);

  int current = 0;
  List<String> images = ["/cafe-1.jpg", "/library-1.jpg", "/library-2.jpg"];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 200,
      width: double.infinity,
      child: Column(children: [
        Padding(
          padding: EdgeInsets.only(left: 20, right: 20, bottom: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text(
                "Nearby Your Location",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
        Expanded(
            child: PageView.builder(
                controller: _controller,
                itemCount: images.length,
                onPageChanged: (index) {
                  setState(() => current = index);
                },
                itemBuilder: (_, index) {
                  return AnimatedScale(
                      scale: index == current ? 1 : 0.9,
                      duration: Duration(milliseconds: 300),
                      child: Stack(
                        children: [
                          Container(
                              margin: EdgeInsets.symmetric(horizontal: 10),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(16),
                                color: Colors.white,
                              ),
                              child: ClipRRect(
                                  borderRadius: BorderRadius.circular(16),
                                  child: Stack(
                                    children: [
                                      Image.asset(
                                        images[index],
                                        width: 480,
                                        fit: BoxFit.cover,
                                      ),
                                      Container(
                                        color:
                                            Colors.black.withValues(alpha: 0.4),
                                      ),
                                    ],
                                  ))),
                          Positioned(
                            bottom: 10,
                            left: 20,
                            child: Text(
                              "Tempat A",
                              style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white),
                            ),
                          ),
                          Positioned(
                              bottom: 10,
                              right: 40,
                              child: Text(
                                "4.9",
                                style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white),
                              ))
                        ],
                      ));
                }))
      ]),
    );
  }
}
