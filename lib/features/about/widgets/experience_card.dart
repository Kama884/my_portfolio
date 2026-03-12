import 'package:flutter/material.dart';
import 'package:portfolio/core/utils/size_extension.dart';

class ExperienceCard extends StatefulWidget {
  final String logoPath;
  final String position;
  final String companyName;
  final String tenure;
  final VoidCallback? onCertificatePressed;

  const ExperienceCard({
    super.key,
    required this.logoPath,
    required this.position,
    required this.companyName,
    required this.tenure,
    this.onCertificatePressed,
  });

  @override
  State<ExperienceCard> createState() => _ExperienceCardState();
}

class _ExperienceCardState extends State<ExperienceCard> {
  bool isHover = false;
  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onExit: (_) => setState(() {
        isHover = false;
      }),
      onEnter: (_) => setState(() {
        isHover = true;
      }),
      child: AnimatedContainer(
        duration: Duration(milliseconds: 200),
        transform: Matrix4.translationValues(0, isHover ? -10 : 0, 0),
        width: 0.3.w(context),
        padding: EdgeInsets.all(0.02.h(context)),
        decoration: BoxDecoration(
          color: Colors.black,
          borderRadius: BorderRadius.circular(16),
          //border: Border.all(color: Colors.white),
          boxShadow: isHover
              ? [
                  BoxShadow(
                    color: const Color(0xFF34D399).withValues(alpha: 0.2),
                    blurRadius: 20,
                    spreadRadius: 3,
                    offset: const Offset(0, 10),
                  ),
                ]
              : [],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              widget.logoPath,
              height: 50,
              errorBuilder: (context, error, stackTrace) => const Icon(
                Icons.business,
                color: Color(0xFF34D399),
                size: 50,
              ),
            ),
            SizedBox(height: 0.02.h(context)),
            Text(
              widget.position,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 0.018.toresponsive(context),
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            Text(
              widget.companyName,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 0.012.toresponsive(context),
                color: Colors.grey.shade500,
              ),
            ),
            SizedBox(height: 0.02.h(context)),
            Text(
              widget.tenure,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 0.012.toresponsive(context),
                color: Colors.grey.shade500,
              ),
            ),

            if (widget.onCertificatePressed != Null) ...[
              SizedBox(height: 0.02.h(context)),
              TextButton.icon(
                onPressed: widget.onCertificatePressed,
                icon: const Icon(Icons.verified_user_outlined, size: 16),
                label: const Text("View Certificate"),
                style: TextButton.styleFrom(
                  foregroundColor: const Color(0xFF34D399),
                  textStyle: TextStyle(fontSize: 0.011.toresponsive(context)),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
