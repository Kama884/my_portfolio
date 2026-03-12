import 'package:flutter/material.dart';
import 'package:portfolio/services/email_service.dart';
//import '../services/email_service.dart';

class ContactSection extends StatefulWidget {
  const ContactSection({super.key});

  @override
  State<ContactSection> createState() => _ContactSectionState();
}

class _ContactSectionState extends State<ContactSection> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final subjectController = TextEditingController();
  final messageController = TextEditingController();

  void sendMessage() {
    EmailService.sendEmail(
      name: nameController.text,
      email: emailController.text,
      subject: subjectController.text,
      message: messageController.text,
    );

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text("Message Sent Successfully")));
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(40),
      width: 800,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.greenAccent),
        color: const Color(0xff0d1117),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: TextField(
                  style: TextStyle(color: Colors.white),
                  controller: nameController,
                  decoration: const InputDecoration(
                    labelText: "Name",
                    hintText: "Your Name",
                  ),
                ),
              ),

              const SizedBox(width: 20),

              Expanded(
                child: TextField(
                  style: TextStyle(color: Colors.white),
                  controller: emailController,
                  decoration: const InputDecoration(
                    labelText: "Email",
                    hintText: "hello@example.com",
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          TextField(
            style: TextStyle(color: Colors.white),
            controller: subjectController,
            decoration: const InputDecoration(
              labelText: "Subject",
              hintText: "What are we building?",
            ),
          ),

          const SizedBox(height: 20),

          TextField(
            style: TextStyle(color: Colors.white),
            controller: messageController,
            maxLines: 6,
            decoration: const InputDecoration(
              labelText: "Message",
              hintText: "Tell me about your project...",
            ),
          ),

          const SizedBox(height: 30),

          SizedBox(
            width: double.infinity,
            height: 55,
            child: ElevatedButton(
              onPressed: sendMessage,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.lightGreenAccent,
              ),
              child: const Text(
                "Send Message",
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
