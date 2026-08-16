import 'package:flutter/material.dart';
import '../models/cv_model.dart';

class TemplateTwo extends StatelessWidget {
  final CVModel cv;

  const TemplateTwo({
    super.key,
    required this.cv,
  });

  static const Color navy = Color(0xFF082B5C);
  static const Color blue = Color(0xFF1769E0);
  static const Color lightBlue = Color(0xFFEAF2FF);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ================= TOP HEADER =================
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(25),
            decoration: const BoxDecoration(
              color: lightBlue,
              border: Border(
                left: BorderSide(
                  color: blue,
                  width: 7,
                ),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // PROFILE IMAGE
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

                // NAME
                Text(
                  cv.fullName.isEmpty
                      ? 'YOUR NAME'
                      : cv.fullName,
                  style: const TextStyle(
                    color: navy,
                    fontSize: 27,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 5),

                // JOB TITLE
                Text(
                  cv.jobTitle.isEmpty
                      ? 'Flutter Developer'
                      : cv.jobTitle,
                  style: const TextStyle(
                    color: blue,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 14),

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
                section(
                  icon: Icons.person_outline,
                  title: 'ABOUT ME',
                  text: cv.about,
                  emptyText:
                      'Your professional summary will appear here.',
                ),

                section(
                  icon: Icons.work_outline,
                  title: 'EXPERIENCE',
                  text: cv.experience,
                  emptyText:
                      'Your experience will appear here.',
                ),

                section(
                  icon: Icons.school_outlined,
                  title: 'EDUCATION',
                  text: cv.education,
                  emptyText:
                      'Your education will appear here.',
                ),

                section(
                  icon: Icons.star_outline,
                  title: 'SKILLS',
                  text: cv.skills,
                  emptyText:
                      'Flutter • Dart • Firebase • REST API',
                ),
              ],
            ),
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
            color: Colors.black87,
            fontSize: 12,
          ),
        ),
      ],
    );
  }

  Widget section({
    required IconData icon,
    required String title,
    required String text,
    required String emptyText,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(7),
                decoration: BoxDecoration(
                  color: lightBlue,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  icon,
                  size: 19,
                  color: blue,
                ),
              ),

              const SizedBox(width: 10),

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

          const SizedBox(height: 8),

          Container(
            width: double.infinity,
            padding: const EdgeInsets.only(left: 3),
            child: Text(
              text.isEmpty ? emptyText : text,
              style: const TextStyle(
                color: Colors.black87,
                fontSize: 13,
                height: 1.5,
              ),
            ),
          ),

          const SizedBox(height: 8),

          const Divider(
            color: Color(0xFFE5EAF0),
          ),
        ],
      ),
    );
  }
}