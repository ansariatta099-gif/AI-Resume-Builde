import 'package:flutter/material.dart';
import '../models/cv_model.dart';

class TemplateThree extends StatelessWidget {
  final CVModel cv;

  const TemplateThree({
    super.key,
    required this.cv,
  });

  static const Color navy = Color(0xFF082B5C);
  static const Color blue = Color(0xFF1769E0);
  static const Color grey = Color(0xFF5F6B7A);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.all(25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ================= PROFILE IMAGE =================
          if (cv.profileImages.isNotEmpty)
            Center(
              child: Container(
                width: 100,
                height: 100,
                margin: const EdgeInsets.only(bottom: 15),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: blue,
                    width: 3,
                  ),
                ),
                child: ClipOval(
                  child: Image.memory(
                    cv.profileImages.first,
                    width: 100,
                    height: 100,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),

          // ================= NAME =================
          Text(
            cv.fullName.isEmpty ? 'YOUR NAME' : cv.fullName,
            style: const TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold,
              color: navy,
            ),
          ),

          const SizedBox(height: 5),

          // ================= JOB TITLE =================
          Text(
            cv.jobTitle.isEmpty
                ? 'Flutter Developer'
                : cv.jobTitle,
            style: const TextStyle(
              fontSize: 16,
              color: blue,
              fontWeight: FontWeight.w600,
            ),
          ),

          const SizedBox(height: 12),

          // ================= CONTACT =================
          Wrap(
            spacing: 14,
            runSpacing: 6,
            children: [
              if (cv.email.isNotEmpty)
                contactItem(
                  Icons.email_outlined,
                  cv.email,
                ),
              if (cv.phone.isNotEmpty)
                contactItem(
                  Icons.phone_outlined,
                  cv.phone,
                ),
            ],
          ),

          const SizedBox(height: 18),

          const Divider(
            thickness: 1.5,
            color: blue,
          ),

          // ================= ABOUT =================
          section(
            title: 'PROFILE',
            text: cv.about,
            emptyText:
                'Your professional summary will appear here.',
          ),

          // ================= EXPERIENCE =================
          section(
            title: 'EXPERIENCE',
            text: cv.experience,
            emptyText:
                'Your work experience will appear here.',
          ),

          // ================= EDUCATION =================
          section(
            title: 'EDUCATION',
            text: cv.education,
            emptyText:
                'Your education details will appear here.',
          ),

          // ================= SKILLS =================
          section(
            title: 'SKILLS',
            text: cv.skills,
            emptyText:
                'Flutter • Dart • Firebase • REST API',
          ),
        ],
      ),
    );
  }

  Widget contactItem(
    IconData icon,
    String text,
  ) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icon,
          size: 15,
          color: blue,
        ),
        const SizedBox(width: 5),
        Text(
          text,
          style: const TextStyle(
            fontSize: 12,
            color: grey,
          ),
        ),
      ],
    );
  }

  Widget section({
    required String title,
    required String text,
    required String emptyText,
  }) {
    return Padding(
      padding: const EdgeInsets.only(top: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: navy,
              letterSpacing: 1,
            ),
          ),

          const SizedBox(height: 7),

          Container(
            width: 45,
            height: 3,
            decoration: BoxDecoration(
              color: blue,
              borderRadius: BorderRadius.circular(3),
            ),
          ),

          const SizedBox(height: 9),

          Text(
            text.isEmpty ? emptyText : text,
            style: const TextStyle(
              fontSize: 13,
              height: 1.5,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}