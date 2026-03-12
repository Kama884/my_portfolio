import 'package:flutter/material.dart';
import 'package:portfolio/core/utils/size_extension.dart';
import 'package:portfolio/features/about/view/about_section.dart';
import 'package:portfolio/features/contacts/view/contact_section.dart';
import 'package:portfolio/features/home_folder/view/home_section.dart';
import 'package:portfolio/features/scroll/controller/home_controller.dart';
import 'package:get/get.dart';
import 'package:portfolio/features/scroll/widgets/navbar.dart';
import 'package:portfolio/features/projects/view/project_section.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final controller = Get.put(HomeController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          SingleChildScrollView(
            controller: controller.scrollController,
            child: Column(
              children: [
                SizedBox(height: 0.080.h(context)),

                HomeSection(key: controller.homeKey),
                AboutSection(key: controller.aboutKey),
                ProjectSection(key: controller.projectKey),
                ContactSection(key: controller.contactKey),
              ],
            ),
          ),

          Navbar(),
        ],
      ),
    );
  }
}
