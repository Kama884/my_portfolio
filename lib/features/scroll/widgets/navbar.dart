import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:portfolio/core/utils/size_extension.dart';
import 'package:portfolio/features/scroll/controller/home_controller.dart';

class Navbar extends StatelessWidget {
  Navbar({super.key});

  final controller = Get.find<HomeController>();

  @override
  Widget build(BuildContext context) {
    bool isMobile = MediaQuery.of(context).size.width < 800;
    return Container(
      height: 0.1.h(context),
      width: double.infinity,
      color: Colors.black,
      padding: EdgeInsets.symmetric(horizontal: 0.08.w(context)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          //Logo
          Text(
            "Kamal",
            style: TextStyle(
              color: Colors.white,
              fontSize: 0.026.toresponsive(context),
              fontWeight: FontWeight.bold,
            ),
          ),

          //Desktop Menu
          if (!isMobile)
            Row(
              children: [
                navItem("Home", controller.homeKey, context),
                navItem("About", controller.aboutKey, context),
                navItem("Projects", controller.projectKey, context),
                navItem("Contact", controller.contactKey, context),
              ],
            ),
          //mobile menu
          if (isMobile) Icon(Icons.menu, color: Colors.white),
        ],
      ),
    );
  }

  Widget navItem(String title, GlobalKey key, BuildContext context) {
    return InkWell(
      onTap: () => controller.scollToSection(key),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 0.020.w(context)),
        child: Text(
          title,
          style: TextStyle(
            color: Colors.white,
            fontSize: 0.016.toresponsive(context),
          ),
        ),
      ),
    );
  }
}
