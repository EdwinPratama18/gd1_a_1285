import 'package:flutter/material.dart';

class IsiShowProfile extends StatefulWidget {
  const IsiShowProfile({super.key});

  @override
  State<IsiShowProfile> createState() => _IsiShowProfileState();
}

class _IsiShowProfileState extends State<IsiShowProfile> {
  final List<String> images = [
    'images/images1.jpg',
    'images/images2.jpg',
    'images/images3.jpg',
    'images/images1.jpg',
    'images/images2.jpg',
    'images/images3.jpg',
    'images/images1.jpg',
    'images/images2.jpg',
    'images/images3.jpg',
    'images/images1.jpg',
    'images/images2.jpg',
    'images/images3.jpg',
  ];

  @override
  Widget build(BuildContext context) {
    // Kita gunakan Column tanpa SingleChildScrollView di tingkat ini
    return Column(
      children: [
        /// 1. BAGIAN HIGHLIGHT (TETAP HORIZONTAL)
        SizedBox(
          height: 100,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: images.length,
            padding: const EdgeInsets.symmetric(horizontal: 10),
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.all(8.0),
                child: CircleAvatar(
                  radius: 35,
                  backgroundColor: Colors.white,
                  backgroundImage: AssetImage(images[index]),
                ),
              );
            },
          ),
        ),

        const SizedBox(height: 10),

        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: GridView.builder(
              // shrinkWrap: false, // Default adalah false, ini yang kita mau
              physics:
                  const BouncingScrollPhysics(), // Scroll mandiri dengan efek membal
              itemCount: images.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 5.0,
                mainAxisSpacing: 5.0,
              ),
              itemBuilder: (context, index) {
                return Image.asset(images[index], fit: BoxFit.cover);
              },
            ),
          ),
        ),
      ],
    );
  }
}
