import 'package:flutter/material.dart';
import 'package:flutter_application_1/NewsScreen/SectionsNews.dart'
    show Sectionsnews;
import 'package:flutter_application_1/network/NewsItems.dart';
import 'package:flutter_application_1/network/Service.dart';

class Categoryscreen extends StatefulWidget {
  const Categoryscreen({super.key});

  @override
  State<Categoryscreen> createState() => _CategoryscreenState();
}

class _CategoryscreenState extends State<Categoryscreen> {
  late Future<List<Newsitems>> newsList;
  final Service _service = Service();
  GetData(String catagory) async {
    return newsList = _service.GetTopHeadlines(catagory);
  }

  final List<String> categories = [
    "General",
    "Business",
    "Entertainment",
    "Health",
    "Science",
    "Sports",
    "Technology",
  ];
  final List<String> ImgList = [
    "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTQZplrWLBKEO9Bq93tfIn4hTWFLLr258-oeg&s",
    "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSzjv9Yoa6CGeXObgmQkthUjYVW2OAdOl63Vw&s",
    "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT-BrL4R0vXvrVBpRnMwApFfiCICLEsoMEHDA&s",
    "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTMxwPcAWTf4VpD2PuZOPgRtrDt3dKv6c5uFg&s",
    "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQmMFa-5Fn0MP01HS0RNI8OHG0KNbiLB8qZDg&s",
    "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSbbm_Du7BrWL51RPO7iplJIe4He2j5R4GxoQ&s",
    "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRZBYBDaLFjTmnruFA-8lfD5zg_aZCtGiJztQ&s",
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 20,
            mainAxisExtent: 200,
            crossAxisSpacing: 20,
          ),
          itemCount: categories.length,
          itemBuilder: (BuildContext context, int index) {
            return GestureDetector(
              onTap: () {
                print(" ${index} ===  ${categories[index]}");

                GetData(categories[index]);
                print("newsList = ${newsList}");
                if (newsList == []) {
                  newsList = _service.GetTopHeadlines(categories[index]);
                } else {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => Sectionsnews(
                        newsList: newsList,
                        title: categories[index].toUpperCase(),
                      ),
                    ),
                  );
                }
              },
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Colors.grey,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.5),
                      spreadRadius: 5,
                      blurRadius: 7,
                      offset: Offset(0, 3), // changes position of shadow
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Expanded(
                      child: Image(
                        width: double.infinity,
                        fit: BoxFit.fill,
                        image: NetworkImage(ImgList[index]),
                        height: 150,
                      ),
                    ),
                    Text(
                      "${categories[index]}",
                      style: TextStyle(fontSize: 20),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
