import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../models/cv_model.dart';
import 'my_cv_screen.dart';

class EditCVScreen extends StatefulWidget {
  final CVModel cv;

  const EditCVScreen({
    super.key,
    required this.cv,
  });

  @override
  State<EditCVScreen> createState() => _EditCVScreenState();
}

class _EditCVScreenState extends State<EditCVScreen> {
  final _formKey = GlobalKey<FormState>();
  final ImagePicker _picker = ImagePicker();

  late TextEditingController nameController;
  late TextEditingController emailController;
  late TextEditingController phoneController;
  late TextEditingController summaryController;
  late TextEditingController skillsController;
  late TextEditingController educationController;
  late TextEditingController experienceController;

  static const Color darkBlue = Color(0xFF082B5C);
  static const Color blue = Color(0xFF1769E0);
  static const Color background = Color(0xFFF5F8FC);

  List<Uint8List> selectedImages = [];

  @override
  void initState() {
    super.initState();

    nameController = TextEditingController(
      text: widget.cv.fullName,
    );

    emailController = TextEditingController(
      text: widget.cv.email,
    );

    phoneController = TextEditingController(
      text: widget.cv.phone,
    );

    summaryController = TextEditingController(
      text: widget.cv.about,
    );

    skillsController = TextEditingController(
      text: widget.cv.skills,
    );

    educationController = TextEditingController(
      text: widget.cv.education,
    );

    experienceController = TextEditingController(
      text: widget.cv.experience,
    );

    // Existing images load
    selectedImages = List<Uint8List>.from(
      widget.cv.profileImages,
    );
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    summaryController.dispose();
    skillsController.dispose();
    educationController.dispose();
    experienceController.dispose();

    super.dispose();
  }

  // =========================================================
  // PICK MULTIPLE PICTURES
  // =========================================================

  Future<void> pickMultipleImages() async {
    try {
      final List<XFile> images = await _picker.pickMultiImage(
        imageQuality: 80,
      );

      if (images.isEmpty) {
        return;
      }

      final List<Uint8List> newImages = [];

      for (final image in images) {
        final Uint8List bytes = await image.readAsBytes();
        newImages.add(bytes);
      }

      if (!mounted) return;

      setState(() {
        selectedImages.addAll(newImages);
      });
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Picture select nahi ho saki: $e',
          ),
        ),
      );
    }
  }

  // =========================================================
  // REMOVE PICTURE
  // =========================================================

  void removeImage(int index) {
    setState(() {
      selectedImages.removeAt(index);
    });
  }

  // =========================================================
  // SAVE CV
  // =========================================================

  void saveCV() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    widget.cv.fullName = nameController.text.trim();
    widget.cv.email = emailController.text.trim();
    widget.cv.phone = phoneController.text.trim();
    widget.cv.about = summaryController.text.trim();
    widget.cv.skills = skillsController.text.trim();
    widget.cv.education = educationController.text.trim();
    widget.cv.experience = experienceController.text.trim();

    // Save multiple images
    widget.cv.profileImages = List<Uint8List>.from(
      selectedImages,
    );

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => MyCVScreen(
          cv: widget.cv,
        ),
      ),
    );
  }

  // =========================================================
  // TEXT FIELD
  // =========================================================

  Widget buildTextField({
    required String label,
    required String hint,
    required TextEditingController controller,
    required IconData icon,
    int maxLines = 1,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: controller,
        maxLines: maxLines,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,

          prefixIcon: Icon(
            icon,
            color: blue,
          ),

          filled: true,
          fillColor: Colors.white,

          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 16,
          ),

          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),

          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(
              color: Colors.grey.shade300,
            ),
          ),

          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(
              color: blue,
              width: 2,
            ),
          ),
        ),
      ),
    );
  }

  // =========================================================
  // PROFILE PICTURES
  // =========================================================

  Widget profileImagesSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Profile Pictures',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: darkBlue,
          ),
        ),

        const SizedBox(height: 6),

        Text(
          'Select your profile pictures.',
          style: TextStyle(
            fontSize: 13,
            color: Colors.grey.shade600,
          ),
        ),

        const SizedBox(height: 18),

        // =====================================================
        // MAIN CIRCLE
        // =====================================================

        Center(
          child: GestureDetector(
            onTap: pickMultipleImages,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  width: 125,
                  height: 125,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                    border: Border.all(
                      color: blue,
                      width: 2,
                    ),
                  ),

                  child: selectedImages.isEmpty
                      ? const Icon(
                          Icons.person_outline,
                          size: 58,
                          color: Colors.grey,
                        )
                      : ClipOval(
                          child: Image.memory(
                            selectedImages.first,
                            width: 125,
                            height: 125,
                            fit: BoxFit.cover,
                          ),
                        ),
                ),

                // ADD BUTTON
                Positioned(
                  right: -2,
                  bottom: -2,
                  child: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: blue,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Colors.white,
                        width: 3,
                      ),
                    ),
                    child: const Icon(
                      Icons.add,
                      color: Colors.white,
                      size: 24,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 10),

        const Center(
          child: Text(
            'Tap to add profile pictures',
            style: TextStyle(
              color: blue,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),

        const SizedBox(height: 20),

        // =====================================================
        // OTHER PICTURES
        // =====================================================

        if (selectedImages.length > 1)
          SizedBox(
            height: 100,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: selectedImages.length - 1,
              itemBuilder: (context, index) {
                final int imageIndex = index + 1;

                return Padding(
                  padding: const EdgeInsets.only(
                    right: 14,
                  ),
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: blue,
                            width: 2,
                          ),
                        ),
                        child: ClipOval(
                          child: Image.memory(
                            selectedImages[imageIndex],
                            width: 80,
                            height: 80,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),

                      // DELETE BUTTON
                      Positioned(
                        right: -3,
                        top: -3,
                        child: GestureDetector(
                          onTap: () {
                            removeImage(imageIndex);
                          },
                          child: Container(
                            width: 27,
                            height: 27,
                            decoration: const BoxDecoration(
                              color: Colors.red,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.close,
                              color: Colors.white,
                              size: 17,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),

        if (selectedImages.isEmpty)
          Padding(
            padding: const EdgeInsets.only(
              top: 8,
            ),
            child: Center(
              child: Text(
                'No picture selected',
                style: TextStyle(
                  color: Colors.grey.shade600,
                  fontSize: 13,
                ),
              ),
            ),
          ),
      ],
    );
  }

  // =========================================================
  // SECTION TITLE
  // =========================================================

  Widget sectionTitle(
    String title,
    String subtitle,
  ) {
    return Padding(
      padding: const EdgeInsets.only(
        top: 8,
        bottom: 16,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: darkBlue,
            ),
          ),

          const SizedBox(height: 4),

          Text(
            subtitle,
            style: TextStyle(
              fontSize: 13,
              color: Colors.grey.shade600,
            ),
          ),
        ],
      ),
    );
  }

  // =========================================================
  // BUILD
  // =========================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,

      appBar: AppBar(
        backgroundColor: darkBlue,
        foregroundColor: Colors.white,
        elevation: 0,

        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),

        title: const Text(
          'Edit CV',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),

        centerTitle: true,

        actions: [
          TextButton(
            onPressed: saveCV,
            child: const Text(
              'Save',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(
          16,
          20,
          16,
          30,
        ),

        child: Form(
          key: _formKey,

          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,

            children: [
              // PERSONAL
              sectionTitle(
                'Personal Information',
                'Tell us about yourself',
              ),

              // PROFILE PICTURES
              profileImagesSection(),

              const SizedBox(height: 25),

              // NAME
              buildTextField(
                label: 'Full Name',
                hint: 'Enter your full name',
                controller: nameController,
                icon: Icons.person_outline,
              ),

              // EMAIL
              buildTextField(
                label: 'Email',
                hint: 'Enter your email',
                controller: emailController,
                icon: Icons.email_outlined,
                keyboardType:
                    TextInputType.emailAddress,
              ),

              // PHONE
              buildTextField(
                label: 'Phone',
                hint: 'Enter your phone number',
                controller: phoneController,
                icon: Icons.phone_outlined,
                keyboardType:
                    TextInputType.phone,
              ),

              // PROFESSIONAL
              sectionTitle(
                'Professional Information',
                'Add your professional details',
              ),

              // SUMMARY
              buildTextField(
                label: 'Professional Summary',
                hint:
                    'Write a short professional summary',
                controller: summaryController,
                icon: Icons.description_outlined,
                maxLines: 5,
              ),

              // SKILLS
              buildTextField(
                label: 'Skills',
                hint:
                    'Flutter, Dart, Firebase, REST API...',
                controller: skillsController,
                icon: Icons.auto_awesome,
                maxLines: 4,
              ),

              // EDUCATION
              buildTextField(
                label: 'Education',
                hint:
                    'Enter your education details',
                controller: educationController,
                icon: Icons.school_outlined,
                maxLines: 4,
              ),

              // EXPERIENCE
              buildTextField(
                label: 'Experience',
                hint:
                    'Enter your work experience',
                controller: experienceController,
                icon: Icons.work_outline,
                maxLines: 5,
              ),

              const SizedBox(height: 10),

              // SAVE
              SizedBox(
                width: double.infinity,
                height: 54,
                child: ElevatedButton.icon(
                  onPressed: saveCV,

                  icon: const Icon(
                    Icons.visibility_outlined,
                  ),

                  label: const Text(
                    'Save & Preview CV',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  style: ElevatedButton.styleFrom(
                    backgroundColor: blue,
                    foregroundColor: Colors.white,
                    elevation: 0,

                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}