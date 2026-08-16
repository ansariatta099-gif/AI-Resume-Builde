import 'package:flutter/material.dart';

import '../models/cv_model.dart';
import 'edit_cv_screen.dart';
import 'my_cv_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final CVModel cv = CVModel();

  void startBuilding() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => EditCVScreen(
          cv: cv,
        ),
      ),
    );
  }

  void openMyCV() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => MyCVScreen(
          cv: cv,
        ),
      ),
    );
  }

  void featureAction(String title) {
    if (title == 'Easy Editing') {
      startBuilding();
    } else if (title == 'Templates') {
      openMyCV();
    } else if (title == 'PDF Export') {
      openMyCV();
    } else if (title == 'AI Powered') {
      showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: const Row(
              children: [
                Icon(
                  Icons.auto_awesome,
                  color: Color(0xFF1769E0),
                ),
                SizedBox(width: 10),
                Text('AI Powered'),
              ],
            ),
            content: const Text(
              'AI Resume Assistant will help you create a professional resume summary, skills and experience description.',
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text('Close'),
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  startBuilding();
                },
                child: const Text('Start'),
              ),
            ],
          );
        },
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F8FC),

      appBar: AppBar(
        title: const Text(
          'AI Resume Builder',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: const Color(0xFF082B5C),
        foregroundColor: Colors.white,
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(25),

              decoration: BoxDecoration(
                color: const Color(0xFF1769E0),
                borderRadius: BorderRadius.circular(22),
              ),

              child: Column(
                children: [
                  const Icon(
                    Icons.description_outlined,
                    size: 65,
                    color: Colors.white,
                  ),

                  const SizedBox(height: 18),

                  const Text(
                    'Create Your Resume',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  const Text(
                    'Choose a template and enter your information.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 15,
                    ),
                  ),

                  const SizedBox(height: 22),

                  // START BUILDING
                  SizedBox(
                    width: double.infinity,
                    height: 52,

                    child: ElevatedButton.icon(
                      onPressed: startBuilding,

                      icon: const Icon(
                        Icons.arrow_forward,
                      ),

                      label: const Text(
                        'Start Building',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: const Color(0xFF1769E0),

                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(13),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            const Text(
              'Features',
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
                color: Color(0xFF082B5C),
              ),
            ),

            const SizedBox(height: 15),

            Row(
              children: [
                Expanded(
                  child: featureCard(
                    icon: Icons.auto_awesome,
                    title: 'AI Powered',
                  ),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: featureCard(
                    icon: Icons.design_services,
                    title: 'Templates',
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            Row(
              children: [
                Expanded(
                  child: featureCard(
                    icon: Icons.picture_as_pdf,
                    title: 'PDF Export',
                  ),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: featureCard(
                    icon: Icons.edit_document,
                    title: 'Easy Editing',
                  ),
                ),
              ],
            ),

            const SizedBox(height: 25),

            SizedBox(
              width: double.infinity,
              height: 52,

              child: OutlinedButton.icon(
                onPressed: openMyCV,

                icon: const Icon(
                  Icons.visibility_outlined,
                ),

                label: const Text(
                  'View My CV',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                style: OutlinedButton.styleFrom(
                  foregroundColor: const Color(0xFF082B5C),

                  side: const BorderSide(
                    color: Color(0xFF082B5C),
                    width: 1.5,
                  ),

                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 25),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),

              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),

                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(
                      alpha: 0.04,
                    ),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),

              child: const Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.lightbulb_outline,
                    color: Color(0xFF1769E0),
                    size: 30,
                  ),

                  SizedBox(width: 12),

                  Expanded(
                    child: Text(
                      'Create a professional CV with your own information and choose a beautiful template.',
                      style: TextStyle(
                        fontSize: 14,
                        height: 1.4,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            Center(
              child: Text(
                'Build your professional future 🚀',
                style: TextStyle(
                  color: Colors.grey.shade600,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget featureCard({
    required IconData icon,
    required String title,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),

      onTap: () {
        featureAction(title);
      },

      child: Container(
        height: 105,

        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),

          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(
                alpha: 0.05,
              ),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 32,
              color: const Color(0xFF1769E0),
            ),

            const SizedBox(height: 10),

            Text(
              title,
              textAlign: TextAlign.center,

              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}