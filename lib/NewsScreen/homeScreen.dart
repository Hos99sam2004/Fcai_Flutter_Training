import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/NewsScreen/DetailsScreen.dart';
import 'package:flutter_application_1/NewsScreen/title_section.dart';
// import 'package:flutter_application_1/Onbording/onbordingScreen.dart';
import 'package:flutter_application_1/Sessions.dart';
// import 'package:flutter_application_1/SplashScreen/SplashScreen.dart';
import 'package:flutter_application_1/network/NewsItems.dart';
import 'package:flutter_application_1/network/Service.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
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
  late Future<List<Newsitems>> newsList;
  final Service service = Service();

  void initState() {
    super.initState();
    GetData("general");
  }

  GetData(String catagory) async {
    return newsList = service.GetTopHeadlines(catagory);
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: newsList,
      builder: (context, asyncSnapshot) {
        if (asyncSnapshot.hasData) {
          List<Newsitems> newsList = asyncSnapshot.data ?? [];
          return Scaffold(
            body: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 18.0,
                vertical: 22.0,
              ),
              child: Column(
                children: [
                  HeaderAppBar(),
                  TitleSection(title: "Breaking News"),
                  BannarSections(newsList: newsList),
                  SizedBox(height: 10.0),
                  DottedWidget(),
                  SizedBox(height: 10.0),
                  TitleSection(title: "Recommendations"),
                  NewsCard(newsList: newsList),
                ],
              ),
            ),
          );
        } else if (asyncSnapshot.hasError) {
          return Center(
            child: Text(
              " Have An Error , Please Refresh Again".toString().toUpperCase(),
              style: TextStyle(
                color: Colors.blueGrey,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          );
        } else {
          return Center(child: CupertinoActivityIndicator(), widthFactor: 20);
        }
      },
    );
  }

  Expanded NewsCard({required List<Newsitems> newsList}) {
    return Expanded(
      child: ListView.builder(
        itemBuilder: (context, index) => GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) =>
                    Detailsscreen(news: newsList[index], index: index),
              ),
            );
          },
          child: Hero(
            tag: newsList[index].imgUrl ?? "$index",
            child: Card(
              child: ListTile(
                leading: Container(
                  width: 100,
                  height: 100,
                  child: newsList[index].imgUrl == null
                      ? Image.asset("assets/2.png", fit: BoxFit.fill)
                      : CachedNetworkImage(
                          imageUrl: newsList[index].imgUrl!,
                          width: 100,
                          height: 100,
                          fit: BoxFit.fill,
                          errorWidget: (context, url, error) =>
                              Image.asset("assets/2.png", fit: BoxFit.fill),
                          placeholder: (context, url) =>
                              Center(child: CupertinoActivityIndicator()),
                        ),
                ),
                title: Text(
                  newsList[index].title ?? "News Title ${index + 1}",
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
                subtitle: Text(
                  "${newsList[index].description ?? "News Description ${index + 1}"}",
                  overflow: TextOverflow.ellipsis,
                  maxLines: 2,
                ),
              ),
            ),
          ),
        ),
        itemCount: newsList.length,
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
          Text("Image ${_currentIndex + 1} of 8"),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(8, (index) {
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

  CarouselSlider BannarSections({required List<Newsitems> newsList}) {
    List<dynamic> itemsToDisplay = newsList.isNotEmpty
        ? newsList.take(8).toList()
        : imgList;

    return CarouselSlider(
      options: CarouselOptions(
        height: 180.0,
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
      items: itemsToDisplay.map((item) {
        return Builder(
          builder: (BuildContext context) {
            // Check if item is from API (Newsitems) or local asset (String)
            String imageUrl = item is Newsitems
                ? (item.imgUrl ?? "")
                : "assets/2.png";
            String title = item is Newsitems
                ? (item.title ?? 'Breaking News Headline')
                : 'Breaking News Headline';
            String source = item is Newsitems
                ? (item.sourceName ?? 'Channel Name')
                : 'Channel Name';

            return ClipRRect(
              borderRadius: BorderRadius.circular(20.0),
              child: Container(
                width: MediaQuery.of(context).size.width,
                margin: EdgeInsets.symmetric(horizontal: 5.0),
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: item is Newsitems && imageUrl.isNotEmpty
                          ? CachedNetworkImage(
                              imageUrl: imageUrl,
                              fit: BoxFit.cover,
                              placeholder: (context, url) =>
                                  Center(child: CupertinoActivityIndicator()),
                              errorWidget: (context, url, error) => Image.asset(
                                "assets/2.png",
                                fit: BoxFit.cover,
                              ),
                            )
                          : Image.asset("assets/2.png", fit: BoxFit.cover),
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
                          source,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18.0,
                            fontWeight: FontWeight.bold,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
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
                          // borderRadius: BorderRadius.only(
                          //   bottomLeft: Radius.circular(25.0),
                          //   bottomRight: Radius.circular(25.0),
                          // ),
                        ),
                        child: Text(
                          title,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16.0,
                            fontWeight: FontWeight.bold,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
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
                MaterialPageRoute(builder: (context) => Sessions()),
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
                // Navigator.push(
                //   context,
                //   MaterialPageRoute(builder: (context) => Splashscreen()),
                // );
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
                // Navigator.push(
                //   context,
                //   MaterialPageRoute(builder: (context) => Sessions()),
                // );
                showMenu(
                  context: context,
                  position: RelativeRect.fromLTRB(50.0, 50.0, 0.0, 0.0),
                  color: Colors.black,
                  menuPadding: EdgeInsets.all(10.0),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20.0),
                  ),
                  items: [
                    items(catagory: "general", title: "General"),
                    items(catagory: "business", title: "Business"),
                    items(catagory: "entertainment", title: "Entertainment"),
                    items(catagory: "health", title: "Health"),
                    items(catagory: "science", title: "Science"),
                    items(catagory: "sports", title: "Sports"),
                    items(catagory: "technology", title: "Technology"),
                  ],
                );
              },
              icon: Icon(Icons.list, size: 30),
            ),
          ),
        ),
      ],
    );
  }

  PopupMenuItem<int> items({required String catagory, required String title}) {
    return PopupMenuItem(
      value: 1,
      onTap: () {
        setState(() {
          GetData(catagory);
        });
      },
      child: Text(
        title.toUpperCase(),
        style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
      ),
    );
  }
}
