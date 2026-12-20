import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

import '../models/models.dart';

class PdfExportService {
  static Future<void> exportHeritageJournal({
    required String explorerName,
    required List<JournalNote> notes,
    required int completedActivities,
    required int totalActivities,
    required int quizzesTaken,
    required double avgQuizScore,
  }) async {
    final doc = pw.Document();

    doc.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(32),
        build: (context) => [
          pw.Header(
            level: 0,
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Text(
                  'MUSEORA - Cultural Museum Activity Book',
                  style: pw.TextStyle(
                    fontSize: 20,
                    fontWeight: pw.FontWeight.bold,
                    color: PdfColor.fromHex('#795548'),
                  ),
                ),
                pw.SizedBox(height: 4),
                pw.Text(
                  'Personal Heritage Reference for $explorerName | Project ID: 2526J0837',
                  style: const pw.TextStyle(
                      fontSize: 11, color: PdfColors.grey700),
                ),
              ],
            ),
          ),
          pw.SizedBox(height: 12),
          pw.Container(
            padding: const pw.EdgeInsets.all(12),
            decoration: pw.BoxDecoration(
              color: PdfColor.fromHex('#FAF6ED'),
              border: pw.Border.all(color: PdfColor.fromHex('#C49A45')),
              borderRadius: pw.BorderRadius.circular(6),
            ),
            child: pw.Row(
              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
              children: [
                pw.Text('Activities: $completedActivities / $totalActivities'),
                pw.Text('Quizzes Taken: $quizzesTaken'),
                pw.Text('Avg Score: ${avgQuizScore.toStringAsFixed(1)}%'),
              ],
            ),
          ),
          pw.SizedBox(height: 20),
          pw.Text(
            'My Heritage Journal Entries (${notes.length})',
            style: pw.TextStyle(fontSize: 16, fontWeight: pw.FontWeight.bold),
          ),
          pw.SizedBox(height: 10),
          if (notes.isEmpty)
            pw.Text('No personal notes recorded yet.')
          else
            ...notes.map(
              (n) => pw.Container(
                margin: const pw.EdgeInsets.only(bottom: 12),
                padding: const pw.EdgeInsets.all(10),
                decoration: pw.BoxDecoration(
                  border: pw.Border.all(color: PdfColors.grey400),
                  borderRadius: pw.BorderRadius.circular(4),
                ),
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Row(
                      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                      children: [
                        pw.Text(
                          n.title,
                          style: pw.TextStyle(
                              fontSize: 13, fontWeight: pw.FontWeight.bold),
                        ),
                        pw.Text(
                          n.category,
                          style: const pw.TextStyle(
                              fontSize: 10, color: PdfColors.grey700),
                        ),
                      ],
                    ),
                    pw.SizedBox(height: 6),
                    pw.Text(n.content, style: const pw.TextStyle(fontSize: 11)),
                    pw.SizedBox(height: 4),
                    pw.Text(
                      'Updated: ${n.updatedAt}',
                      style: const pw.TextStyle(
                          fontSize: 9, color: PdfColors.grey600),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );

    await Printing.layoutPdf(
      onLayout: (format) async => doc.save(),
      name: 'Museora_Heritage_Journal.pdf',
    );
  }
}
