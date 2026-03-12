import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:portfolio/core/utils/size_extension.dart';
import 'package:flutter/material.dart';
import 'package:portfolio/features/home_folder/widget/animated_profile_avatar.dart';
import 'package:portfolio/features/scroll/controller/home_controller.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

class HomeSection extends StatelessWidget {
  HomeSection({super.key});
  //Function to Open Link
  Future<void> openUrl(String url) async {
    final Uri uri = Uri.parse(url);

    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw "Could not launch $url";
    }
  }

  //social media list or Data
  final List<Map<String, dynamic>> socialLinks = [
    {"icon": FontAwesomeIcons.github, "url": "https://github.com/Kama884"},
    {
      "icon": FontAwesomeIcons.linkedin,
      "url": "https://www.linkedin.com/in/kamal-kafle-358a26316/",
    },
    {
      "icon": FontAwesomeIcons.facebook,
      "url": "https://www.facebook.com/kamal.kafle.100046/",
    },
    {
      "icon": FontAwesomeIcons.instagram,
      "url": "https://www.instagram.com/_kamal_kafle/",
    },
    {"icon": FontAwesomeIcons.envelope, "url": ""},
    {"icon": FontAwesomeIcons.twitter, "url": ""},
  ];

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
        horizontal: 0.06.w(context),
      ),
      //height: MediaQuery.of(context).size.height,
      color: Colors.black,
      child: Row(
        //mainAxisAlignment: MainAxisAlignment.spaceBetween,
        //crossAxisAlignment: CrossAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              // mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // GradientText(
                //   "Hi! I'm Kamal Kafle",
                //   style: TextStyle(
                //     fontSize: 0.060.toresponsive(context),
                //     fontWeight: FontWeight.bold,
                //     //color: Colors.white,
                //   ),
                // ),
                ShaderMask(
                  shaderCallback: (bounds) => LinearGradient(
                    colors: [
                      Color(0xFF34D399), // green
                      Color(0xFF60A5FA), // blue
                    ],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  ).createShader(bounds),
                  child: SizedBox(
                    width: 0.8.w(context),
                    child: AnimatedTextKit(
                      animatedTexts: [
                        TypewriterAnimatedText(
                          "Hi! I'm Kamal Kafle",
                          textStyle: TextStyle(
                            fontSize: 0.060.toresponsive(context),
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                          speed: Duration(milliseconds: 80),
                        ),
                      ],
                      totalRepeatCount: 1,
                    ),
                  ),
                ),
                Text(
                  "Junior Flutter Developer",
                  style: TextStyle(
                    fontSize: 0.023.toresponsive(context),
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 0.02.h(context)),
                SizedBox(
                  width: 0.3.w(context),
                  child: Text(
                    "Mobile App Developer currently working and specializing in the Flutter framework."
                    " From developing a full-scale Restaurant & Bar app to mastering state management,"
                    "I focus on turning logic into smooth user experiences. "
                    "Aiming for excellence in every pixel and every line of code",
                    textAlign: TextAlign.start,
                    style: TextStyle(
                      fontSize: 0.013.toresponsive(context),
                      color: Colors.grey.shade500,
                    ),
                  ),
                ),
                SizedBox(height: 0.05.h(context)),
                Row(
                  children: [
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFF34D399),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),

                      onPressed: () {},
                      child: Text(
                        "Download CV",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                    SizedBox(width: 0.025.w(context)),
                    OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.white,
                        side: BorderSide(color: Color(0xFF34D399)),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      onPressed: () {
                        controller.scollToSection(controller.contactKey);
                      },
                      child: Text(
                        "Reach Out To Me",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 0.030.h(context)),

                //Social Icon (Generated From List)
                Row(
                  children: socialLinks.map((social) {
                    return IconButton(
                      icon: FaIcon(social["icon"], color: Colors.grey.shade500),
                      onPressed: () {
                        openUrl(social["url"]);
                      },
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
          AnimatedProfileAvatar(),
        ],
      ),
    );
  }
}
