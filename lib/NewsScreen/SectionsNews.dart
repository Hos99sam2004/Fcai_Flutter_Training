import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/NewsScreen/DetailsScreen.dart';
import 'package:flutter_application_1/network/NewsItems.dart';

class Sectionsnews extends StatefulWidget {
  final Future<List<Newsitems>> newsList;
  final String? title;
  const Sectionsnews({super.key, required this.newsList, this.title});

  @override
  State<Sectionsnews> createState() => _SectionsnewsState();
}

class _SectionsnewsState extends State<Sectionsnews> {
  //scroll controller for scroll to top
  ScrollController scrollController = ScrollController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.vertical_align_top),
        onPressed: () {
          scrollController.animateTo(
            0,
            duration: Duration(seconds: 2),
            curve: Curves.easeInOut,
          );
        },
      ),
      appBar: PreferredSize(
        preferredSize: Size(double.infinity, 70),
        child: AppBar(
          elevation: 0,
          leading: IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: Icon(Icons.arrow_back_ios, color: Colors.white),
          ),
          centerTitle: true,
          title: Text(
            "${widget.title ?? "Section"} News".toUpperCase(),
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 20.0,
            ),
          ),
          backgroundColor: Colors.blueGrey,
        ),
      ),
      body: FutureBuilder(
        future: widget.newsList,

        builder: (context, asyncSnapshot) {
          if (asyncSnapshot.hasData) {
            List<Newsitems> newsList = asyncSnapshot.data ?? [];
            return Padding(
              padding: const EdgeInsets.only(top: 30),
              child: ListView.builder(
                controller: scrollController,
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Detailsscreen(
                            news: newsList[index],
                            index: index,
                          ),
                        ),
                      );
                    },
                    child: Container(
                      height: 180,
                      padding: const EdgeInsets.all(10),
                      margin: const EdgeInsets.only(bottom: 20, right: 20),
                      decoration: BoxDecoration(
                        boxShadow: const [
                          BoxShadow(
                            color: Colors.black26,
                            blurRadius: 5,
                            spreadRadius: 3,
                            offset: Offset(0, 5),
                          ),
                        ],
                        color: const Color(0xFFEAC7B1),
                        borderRadius: BorderRadius.only(
                          // topLeft: Radius.circular(18),
                          topRight: Radius.circular(18),
                          // bottomLeft: Radius.circular(18),
                          bottomRight: Radius.circular(18),
                        ),
                      ),
                      child: Container(
                        child: Row(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(20.0),
                              child: Container(
                                width: 120,
                                height: 160,
                                child: newsList[index].imgUrl == null
                                    ? Image.asset(
                                        "assets/2.png",
                                        fit: BoxFit.fill,
                                      )
                                    : CachedNetworkImage(
                                        imageUrl: newsList[index].imgUrl!,
                                        width: 100,
                                        height: 200,
                                        fit: BoxFit.fill,
                                        errorWidget: (context, url, error) =>
                                            Image.asset(
                                              "assets/2.png",
                                              fit: BoxFit.fill,
                                            ),
                                        placeholder: (context, url) => Center(
                                          child: CupertinoActivityIndicator(),
                                        ),
                                      ),
                              ),
                            ),
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.only(left: 10.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      newsList[index].title ?? "Title $index",
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        fontSize: 17,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.black,
                                      ),
                                    ),
                                    SizedBox(height: 10),
                                    Text(
                                      newsList[index].description ??
                                          "Description $index",
                                      maxLines: 3,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.normal,
                                        color: Colors.grey.shade600,
                                      ),
                                    ),
                                    SizedBox(height: 10),
                                    Text(
                                      newsList[index].author ?? "Author $index",
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.normal,
                                        color: Colors.indigo,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },

                itemCount: newsList.length >= 20 ? 20 : newsList.length,
              ),
            );
          } else if (asyncSnapshot.hasError) {
            return Center(
              child: Text(
                " Have An Error , Please Refresh Again"
                    .toString()
                    .toUpperCase(),
                style: TextStyle(
                  color: Colors.blueGrey,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            );
          } else {
            return Center(widthFactor: 20, child: CupertinoActivityIndicator());
          }
        },
      ),
    );
  }
}
