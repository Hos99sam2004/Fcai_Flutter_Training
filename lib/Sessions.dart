import 'package:flutter/material.dart';
// import 'package:flutter_application_1/LoginScreen/LoginScreen.dart';
// import 'package:flutter_application_1/NewsScreen/NewsScreen.dart';
// import 'package:flutter_application_1/Onbording/onbordingScreen.dart'show Onbordingscreen;
import 'package:flutter_application_1/SplashScreen/SplashScreen.dart';
import 'package:flutter_application_1/profile/SettingScreen.dart';
import 'package:flutter_application_1/profile/profile.dart';

class Sessions extends StatefulWidget {
  const Sessions({super.key});

  @override
  State<Sessions> createState() => _SessionsState();
}

class _SessionsState extends State<Sessions> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Screens(
              screens: "Profile Screen",
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ProfileScreen(),
                  ),
                );
              },
            ),
            SizedBox(height: 20.0),

            // Screens(
            //   screens: "Auth Screens",
            //   onTap: () {
            //     Navigator.push(
            //       context,
            //       MaterialPageRoute(builder: (context) => const Loginscreen()),
            //     );
            //   },
            // ),
            // SizedBox(height: 20.0),

            // Screens(
            //   screens: "Splash Screen",
            //   onTap: () {
            //     Navigator.push(
            //       context,
            //       MaterialPageRoute(builder: (context) => const Splashscreen()),
            //     );
            //   },
            // ),
            // SizedBox(height: 20.0),

            // Screens(
            //   screens: "Onbording Screen",
            //   onTap: () {
            //     Navigator.push(
            //       context,
            //       MaterialPageRoute(
            //         builder: (context) => const Onbordingscreen(),
            //       ),
            //     );
            //   },
            // ),
            // SizedBox(height: 20.0),
            Screens(
              screens: " News App",
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const Splashscreen()),
                );
              },
            ),
            SizedBox(height: 20.0),

            Screens(
              screens: "Setting Screens",
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const Settingscreen(),
                  ),
                );
              },
            ),
            SizedBox(height: 20.0),
          ],
        ),
      ),
    );
  }
}

// ignore: must_be_immutable
class Screens extends StatelessWidget {
  late String screens;
  void Function() onTap;
  Screens({super.key, required this.screens, required this.onTap});
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 70,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(20.0),
          topRight: Radius.circular(20.0),
        ),
        gradient: LinearGradient(
          colors: [Colors.blue, Colors.purple],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),

      child: TextButton(
        onPressed: onTap,
        child: Text(
          screens.toString(),
          style: TextStyle(
            color: Colors.amber,
            fontSize: 18.0,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
