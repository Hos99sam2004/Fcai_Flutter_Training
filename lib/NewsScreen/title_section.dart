import 'package:flutter/material.dart';

class TitleSection extends StatelessWidget {
  TitleSection({super.key, required this.title});
  final String title;
  final String seaAll = "View All";

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          title,
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        Spacer(),
        TextButton(
          onPressed: () {},
          child: Text(
            "See All",
            style: TextStyle(fontSize: 16, color: Colors.blue),
          ),
        ),
      ],
    );
  }
}
