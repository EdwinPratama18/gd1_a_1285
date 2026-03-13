import 'package:flutter/material.dart';
import 'package:gd1_a_1285/utilities/constants.dart';
import 'package:gd1_a_1285/isiShowProfile.dart';

class ShowProfile extends StatelessWidget {
  const ShowProfile({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: kColor,
        appBar: AppBar(
          title: const Text('Profile'),
          backgroundColor: Colors.teal,
        ),
        body: Column(
          // <--- HAPUS SingleChildScrollView, ganti dengan Column biasa
          children: [
            const SizedBox(height: 30),

            /// PROFILE HEADER (Bagian ini akan DIAM/STATIS)
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const CircleAvatar(
                  radius: 50,
                  backgroundImage: AssetImage('images/download.jpg'),
                ),
                const SizedBox(width: 20),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(username, style: kTextStyle1),
                    Text('FLUTTER DEVELOPER', style: kTextStyle2),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 30),

            /// STATS SECTION (Bagian ini juga akan DIAM/STATIS)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: const [
                _StatItem(label: 'Posts', count: '9'),
                _StatItem(label: 'Followers', count: '9999'),
                _StatItem(label: 'Following', count: '1'),
              ],
            ),

            const SizedBox(height: 20),

            /// BAGIAN KONTEN (Highlight & Grid yang bisa scroll sendiri)
            const Expanded(
              // <--- WAJIB: Agar IsiShowProfile tahu batas ruang scroll-nya
              child: IsiShowProfile(),
            ),
          ],
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () => Navigator.pop(context),
          backgroundColor: Colors.teal,
          child: const Icon(Icons.arrow_back),
        ),
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String label;
  final String count;
  const _StatItem({required this.label, required this.count});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(count, style: kTextStyle3),
        Text(label, style: kTextStyle3),
      ],
    );
  }
}
