import 'package:flutter/material.dart';
import 'package:portfolio/core/utils/size_extension.dart';
import 'package:get/get.dart';
import 'package:portfolio/features/scroll/controller/home_controller.dart';

class ProjectSection extends StatelessWidget {
  const ProjectSection({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<HomeController>();
    return Container(
      // key: key,
      width: double.infinity,
      constraints: BoxConstraints(
        minHeight: MediaQuery.of(context).size.height,
      ),
      padding: EdgeInsets.symmetric(
        vertical: 0.15.h(context),
        horizontal: 0.1.w(context),
      ),
      color: Colors.black,
      child: Column(
        children: [
          Text(
            "Hi! I'm Kamal Kafle",
            style: TextStyle(
              fontSize: 0.030.toresponsive(context),
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          Text(
            """Abhi is an expert Mobile app developer. His technical skills are impressive and come up with multiple solutions to a problem. He has an outstanding network and is a Google Developer Expert. He makes sure all the deadlines should meet the highest standards. He is a hardworking and dedicated person who will complete projects in a given time frame.
             I really enjoyed working alongside him. Great person and team mate!Abhi is an expert Mobile app developer. His technical skills are impressive and come up with multiple solutions to a problem. He has an outstanding network and is a Google Developer Expert. He makes sure all the deadlines should meet the highest standards. He is a hardworking and dedicated person who will complete projects in a given time frame. I really enjoyed working alongside him. Great person and team mate!""",
            style: TextStyle(
              fontSize: 0.030.toresponsive(context),
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          TextButton(
            onPressed: (() {
              controller.scollToSection(controller.aboutKey);
            }),
            child: Text("about"),
          ),
        ],
      ),
    );
  }
}
