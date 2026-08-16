import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

import '../models/cv_model.dart';

class PDFService {
  static Future<void> generateCV(
    CVModel cv,
    int selectedTemplate,
  ) async {
    final pdf = pw.Document();

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(32),
        build: (context) {
          if (selectedTemplate == 0) {
            return templateOne(cv);
          } else if (selectedTemplate == 1) {
            return templateTwo(cv);
          } else {
            return templateThree(cv);
          }
        },
      ),
    );

    await Printing.layoutPdf(
      onLayout: (format) async {
        return pdf.save();
      },
    );
  }

  // ================= PROFILE IMAGE =================

  static pw.Widget profileImage(CVModel cv) {
    if (cv.profileImages.isEmpty) {
      return pw.SizedBox();
    }

    return pw.Container(
      width: 90,
      height: 90,
      decoration: pw.BoxDecoration(
        shape: pw.BoxShape.circle,
        border: pw.Border.all(
          color: PdfColors.white,
          width: 3,
        ),
      ),
      child: pw.ClipOval(
        child: pw.Image(
          pw.MemoryImage(cv.profileImages.first),
          width: 90,
          height: 90,
          fit: pw.BoxFit.cover,
        ),
      ),
    );
  }

  // ================= TEMPLATE ONE =================

  static List<pw.Widget> templateOne(CVModel cv) {
    return [
      pw.Container(
        padding: const pw.EdgeInsets.all(18),
        color: PdfColors.blue900,
        child: pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            // PROFILE IMAGE
            if (cv.profileImages.isNotEmpty)
              pw.Center(
                child: profileImage(cv),
              ),

            if (cv.profileImages.isNotEmpty)
              pw.SizedBox(height: 12),

            pw.Text(
              cv.fullName.isEmpty ? 'YOUR NAME' : cv.fullName,
              style: pw.TextStyle(
                color: PdfColors.white,
                fontSize: 26,
                fontWeight: pw.FontWeight.bold,
              ),
            ),

            pw.SizedBox(height: 5),

            pw.Text(
              cv.jobTitle.isEmpty
                  ? 'Flutter Developer'
                  : cv.jobTitle,
              style: const pw.TextStyle(
                color: PdfColors.white,
                fontSize: 15,
              ),
            ),

            pw.SizedBox(height: 8),

            pw.Text(
              '${cv.email}  |  ${cv.phone}',
              style: const pw.TextStyle(
                color: PdfColors.white,
                fontSize: 10,
              ),
            ),
          ],
        ),
      ),

      pw.SizedBox(height: 18),

      _title('ABOUT ME'),
      _body(cv.about),

      _title('EXPERIENCE'),
      _body(cv.experience),

      _title('EDUCATION'),
      _body(cv.education),

      _title('SKILLS'),
      _body(cv.skills),
    ];
  }

  // ================= TEMPLATE TWO =================

  static List<pw.Widget> templateTwo(CVModel cv) {
    return [
      // PROFILE IMAGE
      if (cv.profileImages.isNotEmpty)
        pw.Center(
          child: pw.Container(
            width: 90,
            height: 90,
            decoration: pw.BoxDecoration(
              shape: pw.BoxShape.circle,
              border: pw.Border.all(
                color: PdfColors.blue,
                width: 3,
              ),
            ),
            child: pw.ClipOval(
              child: pw.Image(
                pw.MemoryImage(cv.profileImages.first),
                width: 90,
                height: 90,
                fit: pw.BoxFit.cover,
              ),
            ),
          ),
        ),

      if (cv.profileImages.isNotEmpty)
        pw.SizedBox(height: 12),

      pw.Center(
        child: pw.Text(
          cv.fullName.isEmpty
              ? 'YOUR NAME'
              : cv.fullName.toUpperCase(),
          style: pw.TextStyle(
            fontSize: 27,
            fontWeight: pw.FontWeight.bold,
            color: PdfColors.blue900,
          ),
        ),
      ),

      pw.SizedBox(height: 5),

      pw.Center(
        child: pw.Text(
          cv.jobTitle.isEmpty
              ? 'Flutter Developer'
              : cv.jobTitle,
          style: const pw.TextStyle(
            fontSize: 15,
            color: PdfColors.blue,
          ),
        ),
      ),

      pw.SizedBox(height: 8),

      pw.Center(
        child: pw.Text(
          '${cv.email}  |  ${cv.phone}',
          style: const pw.TextStyle(
            fontSize: 10,
            color: PdfColors.grey700,
          ),
        ),
      ),

      pw.Divider(),

      _boxTitle('SUMMARY'),
      _body(cv.about),

      _boxTitle('EXPERIENCE'),
      _body(cv.experience),

      _boxTitle('EDUCATION'),
      _body(cv.education),

      _boxTitle('SKILLS'),
      _body(cv.skills),
    ];
  }

  // ================= TEMPLATE THREE =================

  static List<pw.Widget> templateThree(CVModel cv) {
    return [
      // PROFILE IMAGE
      if (cv.profileImages.isNotEmpty)
        pw.Center(
          child: pw.Container(
            width: 90,
            height: 90,
            decoration: pw.BoxDecoration(
              shape: pw.BoxShape.circle,
              border: pw.Border.all(
                color: PdfColors.blue,
                width: 3,
              ),
            ),
            child: pw.ClipOval(
              child: pw.Image(
                pw.MemoryImage(cv.profileImages.first),
                width: 90,
                height: 90,
                fit: pw.BoxFit.cover,
              ),
            ),
          ),
        ),

      if (cv.profileImages.isNotEmpty)
        pw.SizedBox(height: 12),

      pw.Text(
        cv.fullName.isEmpty ? 'YOUR NAME' : cv.fullName,
        style: pw.TextStyle(
          fontSize: 30,
          fontWeight: pw.FontWeight.bold,
          color: PdfColors.blue900,
        ),
      ),

      pw.SizedBox(height: 5),

      pw.Text(
        cv.jobTitle.isEmpty
            ? 'Flutter Developer'
            : cv.jobTitle,
        style: const pw.TextStyle(
          fontSize: 15,
          color: PdfColors.blue,
        ),
      ),

      pw.SizedBox(height: 10),

      pw.Text(
        '${cv.email}  |  ${cv.phone}',
        style: const pw.TextStyle(
          fontSize: 10,
          color: PdfColors.grey700,
        ),
      ),

      pw.SizedBox(height: 12),

      pw.Divider(
        color: PdfColors.blue,
        thickness: 1.5,
      ),

      _title('PROFILE'),
      _body(cv.about),

      _title('EXPERIENCE'),
      _body(cv.experience),

      _title('EDUCATION'),
      _body(cv.education),

      _title('SKILLS'),
      _body(cv.skills),
    ];
  }

  // ================= TITLES =================

  static pw.Widget _title(String title) {
    return pw.Padding(
      padding: const pw.EdgeInsets.only(
        top: 16,
        bottom: 6,
      ),
      child: pw.Text(
        title,
        style: pw.TextStyle(
          fontSize: 14,
          fontWeight: pw.FontWeight.bold,
          color: PdfColors.blue900,
        ),
      ),
    );
  }

  static pw.Widget _boxTitle(String title) {
    return pw.Container(
      width: double.infinity,
      margin: const pw.EdgeInsets.only(
        top: 14,
        bottom: 6,
      ),
      padding: const pw.EdgeInsets.all(7),
      color: PdfColors.blue50,
      child: pw.Text(
        title,
        style: pw.TextStyle(
          fontSize: 13,
          fontWeight: pw.FontWeight.bold,
          color: PdfColors.blue900,
        ),
      ),
    );
  }

  // ================= BODY =================

  static pw.Widget _body(String text) {
    return pw.Text(
      text.isEmpty
          ? 'Information not added yet.'
          : text,
      style: const pw.TextStyle(
        fontSize: 11,
        lineSpacing: 3,
        color: PdfColors.grey800,
      ),
    );
  }
}