import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/NewsScreen/title_section.dart';
import 'package:flutter_application_1/Onbording/onbordingScreen.dart';
import 'package:flutter_application_1/Sessions.dart';
import 'package:flutter_application_1/SplashScreen/SplashScreen.dart';

class NewsScreen extends StatefulWidget {
  const NewsScreen({super.key});

  @override
  State<NewsScreen> createState() => _NewsScreenState();
}

class _NewsScreenState extends State<NewsScreen> {
  int _currentIndex = 0;
  final List<String> imgList = [
    "assets/1.jpg",
    "assets/2.png",
    "assets/3.png",
    "assets/4.png",
    "assets/1.jpg",
    "assets/2.png",
    "assets/3.png",
    "assets/4.png",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 22.0),
        child: Column(
          children: [
            HeaderAppBar(),
            TitleSection(title: "Breaking News"),
            BannarSections(),
            SizedBox(height: 20.0),
            DottedWidget(),
            SizedBox(height: 20.0),
            TitleSection(title: "Recommendations"),
            NewsCard(),
          ],
        ),
      ),
    );
  }

  Expanded NewsCard() {
    return Expanded(
      child: ListView.builder(
        itemBuilder: (context, index) => ListTile(
          leading: Container(
            width: 100,
            height: 150,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(imgList[index]),
                fit: BoxFit.fill,
              ),
              borderRadius: BorderRadius.circular(12.0),
            ),
          ),
          title: Text("News Title ${index + 1}"),
          subtitle: Text("News Description ${index + 1}"),
        ),
        itemCount: imgList.length,
        shrinkWrap: true,
        physics: AlwaysScrollableScrollPhysics(),
      ),
    );
  }

  AnimatedContainer DottedWidget() {
    return AnimatedContainer(
      duration: Duration(milliseconds: 300),
      child: Column(
        children: [
          Text("Image ${_currentIndex + 1} of ${imgList.length}"),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(imgList.length, (index) {
              return GestureDetector(
                onTap: () => setState(() => _currentIndex = index),
                child: Container(
                  width: 12.0,
                  height: 12.0,
                  margin: EdgeInsets.symmetric(horizontal: 4.0),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: _currentIndex == index ? Colors.red : Colors.grey,
                  ),
                ),
              );
            }),

            // children: imgList.asMap().entries.map((entry) {
            //   return GestureDetector(
            //     onTap: () =>
            //         setState(() => _currentIndex = entry.key),
            //     child: Container(
            //       width: 12.0,
            //       height: 12.0,
            //       margin: EdgeInsets.symmetric(horizontal: 4.0),
            //       decoration: BoxDecoration(
            //         shape: BoxShape.circle,
            //         color: _currentIndex == entry.key
            //             ? Colors.red
            //             : Colors.grey,
            //       ),
            //     ),
            //   );
            // }).toList(),
          ),
        ],
      ),
    );
  }

  CarouselSlider BannarSections() {
    return CarouselSlider(
      options: CarouselOptions(
        height: 200.0,
        autoPlay: true,
        enlargeCenterPage: true,
        aspectRatio: 16 / 9,
        pauseAutoPlayOnTouch: true,
        scrollPhysics: BouncingScrollPhysics(),
        autoPlayCurve: Curves.bounceIn,
        enableInfiniteScroll: true,
        autoPlayAnimationDuration: Duration(milliseconds: 800),
        viewportFraction: 0.8,
        onPageChanged: (index, reason) => setState(
          () => setState(() {
            _currentIndex = index;
          }),
        ),
        scrollDirection: Axis.horizontal,
      ),
      items: imgList.map((i) {
        return Builder(
          builder: (BuildContext context) {
            return Container(
              width: MediaQuery.of(context).size.width,
              margin: EdgeInsets.symmetric(horizontal: 5.0),
              decoration: BoxDecoration(
                image: DecorationImage(image: AssetImage(i), fit: BoxFit.cover),
                color: Colors.amber,
                borderRadius: BorderRadius.circular(25.0),
              ),
              child: Stack(
                children: [
                  Positioned.fill(
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.5),
                        borderRadius: BorderRadius.all(Radius.circular(25.0)),
                      ),
                    ),
                  ),

                  Positioned(
                    child: Container(
                      margin: EdgeInsets.all(16.0),
                      padding: EdgeInsets.symmetric(
                        horizontal: 12.0,
                        vertical: 8.0,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.red.withOpacity(0.5),
                        borderRadius: BorderRadius.circular(25.0),
                      ),
                      child: Text(
                        "Channel Name",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18.0,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Container(
                      padding: EdgeInsets.all(16.0),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.5),
                        borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(25.0),
                          bottomRight: Radius.circular(25.0),
                        ),
                      ),
                      child: Text(
                        'Breaking News Headline',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20.0,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              // child: ClipRRect(
              //   borderRadius: BorderRadius.circular(25.0),
              //   child: Image.asset(i, fit: BoxFit.cover),
              // ),
            );
          },
        );
      }).toList(),
    );
  }

  Row HeaderAppBar() {
    return Row(
      children: [
        CircleAvatar(
          radius: 25,
          backgroundColor: Colors.grey.shade300,
          child: IconButton(
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => Splashscreen()),
                (route) => false,
              );
            },
            icon: Icon(Icons.menu, size: 30),
          ),
        ),
        Spacer(),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: CircleAvatar(
            radius: 25,
            backgroundColor: Colors.grey.shade300,
            child: IconButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Onbordingscreen()),
                );
              },
              icon: Icon(Icons.search, size: 30),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: CircleAvatar(
            radius: 25,
            backgroundColor: Colors.grey.shade300,
            child: IconButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Sessions()),
                );
              },
              icon: Icon(Icons.notifications, size: 30),
            ),
          ),
        ),
      ],
    );
  }
}
