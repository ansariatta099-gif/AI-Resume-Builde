import 'package:flutter/material.dart';

import '../models/cv_model.dart';
import '../services/pdf_service.dart';
import '../templates/template_one.dart';
import '../templates/template_two.dart';
import '../templates/template_three.dart';

class MyCVScreen extends StatefulWidget {
  final CVModel cv;

  const MyCVScreen({
    super.key,
    required this.cv,
  });

  @override
  State<MyCVScreen> createState() => _MyCVScreenState();
}

class _MyCVScreenState extends State<MyCVScreen> {
  int selectedTemplate = 0;

  Widget getSelectedTemplate() {
    switch (selectedTemplate) {
      case 1:
        return TemplateTwo(cv: widget.cv);

      case 2:
        return TemplateThree(cv: widget.cv);

      default:
        return TemplateOne(cv: widget.cv);
    }
  }

  Future<void> downloadPDF() async {
    try {
      await PDFService.generateCV(
        widget.cv,
        selectedTemplate,
      );

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('PDF created successfully!'),
        ),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('PDF Error: $e'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F8FC),

      appBar: AppBar(
        title: const Text(
          'My CV',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: const Color(0xFF082B5C),
        foregroundColor: Colors.white,
        centerTitle: true,
      ),

      body: SafeArea(
        child: Column(
          children: [
            // TITLE
            const Padding(
              padding: EdgeInsets.fromLTRB(16, 18, 16, 12),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Choose Your Template',
                  style: TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF082B5C),
                  ),
                ),
              ),
            ),

            // TEMPLATE BUTTONS
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Expanded(
                    child: templateButton(
                      index: 0,
                      title: 'Template 1',
                    ),
                  ),

                  const SizedBox(width: 8),

                  Expanded(
                    child: templateButton(
                      index: 1,
                      title: 'Template 2',
                    ),
                  ),

                  const SizedBox(width: 8),

                  Expanded(
                    child: templateButton(
                      index: 2,
                      title: 'Template 3',
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 15),

            // SELECTED TEMPLATE NAME
            Container(
              width: double.infinity,
              margin: const EdgeInsets.symmetric(horizontal: 16),
              padding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 10,
              ),
              decoration: BoxDecoration(
                color: const Color(0xFFEAF2FF),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                'Selected: Template ${selectedTemplate + 1}',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Color(0xFF082B5C),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 12),

            // CV PREVIEW
            Expanded(
              child: Container(
                width: double.infinity,
                margin: const EdgeInsets.fromLTRB(
                  16,
                  0,
                  16,
                  14,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(
                        alpha: 0.08,
                      ),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: SingleChildScrollView(
                    child: getSelectedTemplate(),
                  ),
                ),
              ),
            ),

            // DOWNLOAD BUTTON
            Padding(
              padding: const EdgeInsets.fromLTRB(
                16,
                0,
                16,
                16,
              ),
              child: SizedBox(
                width: double.infinity,
                height: 54,
                child: ElevatedButton.icon(
                  onPressed: downloadPDF,
                  icon: const Icon(
                    Icons.picture_as_pdf,
                  ),
                  label: const Text(
                    'Download PDF',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1769E0),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget templateButton({
    required int index,
    required String title,
  }) {
    final bool selected = selectedTemplate == index;

    return SizedBox(
      height: 48,
      child: ElevatedButton(
        onPressed: () {
          setState(() {
            selectedTemplate = index;
          });
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: selected
              ? const Color(0xFF082B5C)
              : Colors.white,
          foregroundColor: selected
              ? Colors.white
              : const Color(0xFF082B5C),
          elevation: selected ? 3 : 1,
          padding: const EdgeInsets.symmetric(
            horizontal: 5,
          ),
          side: const BorderSide(
            color: Color(0xFF082B5C),
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}