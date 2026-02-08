import 'package:flutter/material.dart';
import 'package:flutter_application_1/LoginScreen/LoginScreen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text(
          'Profile Screen',
          style: TextStyle(color: Colors.white),
        ),
        elevation: 0,

        centerTitle: true,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
        ),
        backgroundColor: Colors.black,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircleAvatar(
              radius: 55,
              backgroundImage: NetworkImage(
                'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRaAsJaTD22xdCgfrjTCJzLQmODiZ-tYaXisA&s',
              ),
            ),
            const SizedBox(height: 16),

            const Text(
              'Hossam Nasr',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 8),

            const Text(
              'Mobile developer passionate about Flutter, clean UI, and building scalable apps.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14, color: Colors.white70),
            ),
            const SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                InkWell(
                  onTap: () {},
                  child: Image.network(
                    "https://img.icons8.com/ios-filled/50/000000/facebook--v1.png",
                    width: 30,
                    height: 30,
                    color: Colors.purple,
                  ),
                ),
                const SizedBox(width: 30),
                InkWell(
                  onTap: () {},
                  child: Image.network(
                    "https://img.icons8.com/ios-filled/50/000000/twitter--v1.png",
                    width: 30,
                    height: 30,
                    color: Colors.purple,
                  ),
                ),
                const SizedBox(width: 30),
                InkWell(
                  onTap: () {},
                  child: Image.network(
                    "https://img.icons8.com/ios-filled/50/000000/instagram--v1.png",
                    width: 30,
                    height: 30,
                    color: Colors.purple,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const Loginscreen(),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: const Text(
                  'Edit Profile',
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
