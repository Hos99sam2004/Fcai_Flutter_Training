import 'package:flutter/material.dart';
import 'package:flutter_application_1/LoginScreen/LoginScreen.dart';
// import 'package:flutter_application_1/NewsScreen/NewsScreen.dart';

class Onbordingscreen extends StatefulWidget {
  const Onbordingscreen({super.key});

  @override
  State<Onbordingscreen> createState() => _OnbordingscreenState();
}

class _OnbordingscreenState extends State<Onbordingscreen> {
  PageController _pageController = PageController();
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30.0, vertical: 50.0),
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: 3,
                onPageChanged: (index) {
                  setState(() {
                    _currentIndex = index;
                    print("_currentIndex = ***  " + _currentIndex.toString());
                  });
                },

                itemBuilder: (BuildContext context, int index) {
                  if (_currentIndex == 0) {
                    return Pages(
                      image: "assets/2.png",
                      title: "Welcome to My App",
                    );
                  } else if (_currentIndex == 1) {
                    return Pages(
                      image: "assets/3.png",
                      title: "Discover New Features",
                    );
                  } else {
                    return Pages(
                      image: "assets/4.png",
                      title: "Get Started Now",
                    );
                  }
                },
              ),
            ),
            GestureDetector(
              onTap: () {
                if (_currentIndex < 2) {
                  _currentIndex++;
                  setState(() {
                    _pageController.animateToPage(
                      _currentIndex,
                      duration: Duration(milliseconds: 500),
                      curve: Curves.easeInOut,
                    );
                  });
                } else {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const Loginscreen(),
                    ),
                  );
                }
                setState(() {});
              },
              child: Container(
                width: 150,
                height: 50,
                decoration: BoxDecoration(
                  color: Colors.greenAccent,
                  borderRadius: BorderRadius.circular(25.0),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.white.withOpacity(0.5),
                      spreadRadius: 5,
                      blurRadius: 7,
                      offset: Offset(0, 3), // changes position of shadow
                    ),
                  ],
                ),

                child: Center(
                  child: Text(
                    _currentIndex == 2 ? "Get Started" : "Next",
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 18.0,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Container Pages({required String image, required String title}) {
    return Container(
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 250,
              height: 350,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20.0),
                image: DecorationImage(
                  image: AssetImage(image),
                  fit: BoxFit.cover,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.white.withOpacity(0.5),
                    spreadRadius: 5,
                    blurRadius: 7,
                    offset: Offset(0, 3), // changes position of shadow
                  ),
                ],
              ),
            ),
            SizedBox(height: 20.0),
            Text(title, style: style()),
            SizedBox(height: 10.0),
          ],
        ),
      ),
    );
  }

  TextStyle style() => TextStyle(
    color: Colors.white,
    fontSize: 24.0,
    fontWeight: FontWeight.bold,
  );
}
