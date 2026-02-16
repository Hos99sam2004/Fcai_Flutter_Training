import 'package:flutter/material.dart';
import 'package:flutter_application_1/network/NewsItems.dart';
import 'package:url_launcher/url_launcher.dart';

// ignore: must_be_immutable
class Detailsscreen extends StatefulWidget {
  Newsitems news;
  int index;
  Detailsscreen({super.key, required this.news, required this.index});

  @override
  State<Detailsscreen> createState() => _DetailsscreenState();
}

class _DetailsscreenState extends State<Detailsscreen> {
  @override
  Widget build(BuildContext context) {
    Future<void> openWebsite() async {
      final Uri url = Uri.parse('${widget.news.url}');
      if (await canLaunchUrl(url)) {
        await launchUrl(url, mode: LaunchMode.externalApplication);
      } else {
        throw Exception('Could not launch $url');
      }
    }

    return Scaffold(
      appBar: AppBar(title: Text("News  Details ".toUpperCase())),
      body: Padding(
        padding: const EdgeInsets.all(25.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Hero(
                createRectTween: (begin, end) =>
                    RectTween(begin: begin, end: end),
                transitionOnUserGestures: true,
                tag: widget.news.imgUrl ?? "$widget.index",
                child: Container(
                  height: 250,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20.0),
                    image: DecorationImage(
                      image: widget.news.imgUrl == null
                          ? AssetImage("assets/2.png")
                          : NetworkImage(widget.news.imgUrl!),
                      fit: BoxFit.fill,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20.0),
              Text(
                "Author :    \t${widget.news.author}",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22.0),
              ),
              SizedBox(height: 20.0),
              Text(
                "Title :  \t ${widget.news.title}",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20.0),
              ),
              SizedBox(height: 20.0),
              Text(
                "Description :  \t ${widget.news.description}",
                style: TextStyle(fontWeight: FontWeight.w500, fontSize: 18.0),
              ),
              SizedBox(height: 20.0),
              Text(
                "publishedAt:   \t ${widget.news.publishedAt}",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17),
              ),
              SizedBox(height: 20.0),
              Text(
                "content:   \t ${widget.news.content ?? "No content"}",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17),
              ),
              SizedBox(height: 20.0),
              GestureDetector(
                onTap: () {
                  openWebsite();
                },
                child: Text(
                  "Web url:   \t ${widget.news.url}",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 17,
                    color: Colors.blue,
                  ),
                ),
              ),
              SizedBox(height: 20.0),
              Text(
                "Source:   \t ${widget.news.sourceName}",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17),
              ),
              SizedBox(height: 20.0),
            ],
          ),
        ),
      ),
    );
  }
}
