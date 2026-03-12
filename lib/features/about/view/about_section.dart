import 'package:portfolio/core/utils/size_extension.dart';
import 'package:flutter/material.dart';
import 'package:portfolio/features/about/widgets/experience_card.dart';
import 'package:portfolio/features/scroll/controller/home_controller.dart';
import 'package:portfolio/shared/widgets/gradient_text.dart';
import 'package:get/get.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<HomeController>();
    return Container(
      width: double.infinity,

      constraints: BoxConstraints(
        minHeight: MediaQuery.of(context).size.height,
      ),
      padding: EdgeInsets.symmetric(
        vertical: 0.09.h(context),
        horizontal: 0.02.w(context),
      ),
      color: Colors.grey.shade900,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "About ",
                style: TextStyle(
                  fontSize: 0.030.toresponsive(context),
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              GradientText(
                "Me",
                style: TextStyle(
                  fontSize: 0.030.toresponsive(context),
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ],
          ),
          SizedBox(height: 0.03.h(context)),
          Row(
            // crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Container(
                  height: 0.6.h(context),
                  //width: 0.03.w(context),
                  padding: EdgeInsets.all(0.025.toresponsive(context)),
                  decoration: BoxDecoration(
                    color: Colors.black,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Color(0xFF34D399).withValues(alpha: 0.15),
                        blurRadius: 10,
                        spreadRadius: 2,
                        offset: Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.file_copy, color: Color(0xFF34D399)),
                          SizedBox(width: 0.007.w(context)),
                          Text(
                            "Who am I?",
                            style: TextStyle(
                              fontSize: 0.024.toresponsive(context),
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 0.015.h(context)),
                      Text(
                        """A Junior Flutter Developer from Nepal, currently pursuing a degree in Information Technology (5th semester) with a strong interest in mobile application development and modern UI design. Currently working at Brosoft Private Limited, gaining practical experience in building real-world Flutter applications and improving development skills. Previously gained professional experience as a Sales and Operations Intern at Foodmandu and as a Graphic Designer Intern at Aakar Creative Hub,  which helped develop creativity, problem-solving abilities, and a deeper understanding of digital products.""",
                        textAlign: TextAlign.start,
                        style: TextStyle(
                          fontSize: 0.013.toresponsive(context),
                          color: Colors.grey.shade500,
                        ),
                      ),
                      SizedBox(height: 0.03.h(context)),
                      Text(
                        "Connect with me on social media:",
                        style: TextStyle(
                          fontSize: 0.013.toresponsive(context),
                          color: Colors.grey.shade500,
                        ),
                      ),
                      SizedBox(height: 0.03.h(context)),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xFF34D399),
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),

                        onPressed: () {
                          controller.scollToSection(controller.contactKey);
                        },
                        child: Text(
                          "Let's Talk",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(width: 0.03.w(context)),
              Expanded(
                child: Container(
                  height: 0.6.h(context),
                  // width: 0.03.w(context),
                  decoration: BoxDecoration(
                    color: Colors.black,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Color(0xFF34D399).withValues(alpha: 0.15),
                        blurRadius: 10,
                        spreadRadius: 2,
                        offset: Offset(0, 10),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 0.09.h(context)),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              GradientText(
                "Experience",
                style: TextStyle(
                  fontSize: 0.030.toresponsive(context),
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              SizedBox(height: 0.03.h(context)),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ExperienceCard(
                    logoPath: "assets/logos/image.png",
                    position: "Junior Flutter Developer",
                    companyName: "BroSoft Pvt. Ltd.",
                    tenure: "Jan 2026 - Present",
                  ),

                  ExperienceCard(
                    logoPath: "asset/logo/image.png",
                    position: "Sales and Operation Intern",
                    companyName: "Foodmandu Pvt. Ltd.",
                    tenure: "3 Months",
                    onCertificatePressed: (() {}),
                  ),

                  ExperienceCard(
                    logoPath: "assets/logos/aakar.png",
                    position: "Graphics Designer Intern",
                    companyName: "Aakar Creative Hub",
                    tenure: "3 Months",
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
