import 'package:flutter/material.dart';
import '../models/cv_model.dart';

class TemplateOne extends StatelessWidget {
  final CVModel cv;

  const TemplateOne({
    super.key,
    required this.cv,
  });

  static const Color navy = Color(0xFF082B5C);
  static const Color blue = Color(0xFF1769E0);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(25, 28, 25, 25),
            color: navy,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // PROFILE IMAGE
                if (cv.profileImages.isNotEmpty)
                  Center(
                    child: Container(
                      width: 90,
                      height: 90,
                      margin: const EdgeInsets.only(bottom: 15),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: Colors.white,
                          width: 3,
                        ),
                      ),
                      child: ClipOval(
                        child: Image.memory(
                          cv.profileImages.first,
                          width: 90,
                          height: 90,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),

                // NAME
                Text(
                  cv.fullName.isEmpty
                      ? 'YOUR NAME'
                      : cv.fullName,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 6),

                // JOB TITLE
                Text(
                  cv.jobTitle.isEmpty
                      ? 'Flutter Developer'
                      : cv.jobTitle,
                  style: const TextStyle(
                    color: Color(0xFFBBD7FF),
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 15),

                // CONTACT
                Wrap(
                  spacing: 15,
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
              ],
            ),
          ),

          // ================= BODY =================
          Padding(
            padding: const EdgeInsets.all(25),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                sectionTitle('PROFILE'),
                sectionText(
                  cv.about,
                  'Write your professional summary here.',
                ),

                sectionTitle('EXPERIENCE'),
                sectionText(
                  cv.experience,
                  'Your work experience will appear here.',
                ),

                sectionTitle('EDUCATION'),
                sectionText(
                  cv.education,
                  'Your education details will appear here.',
                ),

                sectionTitle('SKILLS'),
                sectionText(
                  cv.skills,
                  'Flutter • Dart • Firebase • REST API',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget contactItem(IconData icon, String text) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icon,
          size: 15,
          color: Colors.white,
        ),
        const SizedBox(width: 5),
        Text(
          text,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 12,
          ),
        ),
      ],
    );
  }

  Widget sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(
        top: 18,
        bottom: 8,
      ),
      child: Row(
        children: [
          Container(
            width: 4,
            height: 20,
            decoration: BoxDecoration(
              color: blue,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          const SizedBox(width: 8),
          Text(
            title,
            style: const TextStyle(
              color: navy,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget sectionText(
    String text,
    String emptyText,
  ) {
    return Text(
      text.isEmpty ? emptyText : text,
      style: const TextStyle(
        color: Colors.black87,
        fontSize: 13,
        height: 1.5,
      ),
    );
  }
}