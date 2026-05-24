import 'dart:io';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import '../../features/salary/domain/entities/salary_entity.dart';

class PayslipGenerator {
  static Future<File> generatePayslip({
    required SalaryEntity salary,
    required String monthYear,
    required String employeeName,
    required String companyName,
    String currency = 'INR',
  }) async {
    final pdf = pw.Document();

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(40),
        build: (context) => [
          _buildHeader(companyName, monthYear),
          pw.SizedBox(height: 20),
          _buildEmployeeInfo(employeeName, monthYear),
          pw.SizedBox(height: 20),
          _buildEarningsTable(salary, currency),
          pw.SizedBox(height: 16),
          _buildDeductionsTable(salary, currency),
          pw.SizedBox(height: 16),
          _buildNetSalary(salary, currency),
          pw.SizedBox(height: 30),
          _buildFooter(),
        ],
      ),
    );

    final dir = await getApplicationDocumentsDirectory();
    final file = File('${dir.path}/payslip_$monthYear.pdf');
    await file.writeAsBytes(await pdf.save());
    return file;
  }

  static Future<void> sharePayslip({
    required SalaryEntity salary,
    required String monthYear,
    required String employeeName,
    required String companyName,
    String currency = 'INR',
  }) async {
    final file = await generatePayslip(
      salary: salary,
      monthYear: monthYear,
      employeeName: employeeName,
      companyName: companyName,
      currency: currency,
    );
    await Share.shareXFiles(
      [XFile(file.path)],
      text: 'Payslip - $monthYear',
    );
  }

  static pw.Widget _buildHeader(String companyName, String monthYear) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Row(
          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
          children: [
            pw.Text(
              companyName,
              style: pw.TextStyle(
                fontSize: 24,
                fontWeight: pw.FontWeight.bold,
                color: PdfColors.indigo,
              ),
            ),
            pw.Text(
              'Payslip',
              style: pw.TextStyle(
                fontSize: 20,
                fontWeight: pw.FontWeight.bold,
              ),
            ),
          ],
        ),
        pw.SizedBox(height: 4),
        pw.Text(
          'Salary Slip for $monthYear',
          style: pw.TextStyle(
            fontSize: 12,
            color: PdfColors.grey700,
          ),
        ),
        pw.Divider(color: PdfColors.indigo),
      ],
    );
  }

  static pw.Widget _buildEmployeeInfo(String name, String monthYear) {
    return pw.Container(
      padding: const pw.EdgeInsets.all(12),
      decoration: pw.BoxDecoration(
        border: pw.Border.all(color: PdfColors.grey300),
        borderRadius: const pw.BorderRadius.all(pw.Radius.circular(4)),
      ),
      child: pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        children: [
          pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Text('Employee: $name',
                  style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
              pw.SizedBox(height: 4),
              pw.Text('Period: $monthYear'),
            ],
          ),
          pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.end,
            children: [
              pw.Text('Generated: ${DateTime.now().toLocal().toString().split(' ')[0]}',
                  style: const pw.TextStyle(fontSize: 10)),
            ],
          ),
        ],
      ),
    );
  }

  static pw.Widget _buildEarningsTable(SalaryEntity salary, String currency) {
    final perDaySalary = salary.baseSalary / salary.totalWorkingDays;

    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Container(
          padding: const pw.EdgeInsets.symmetric(vertical: 6, horizontal: 12),
          color: PdfColors.indigo50,
          child: pw.Text(
            'Earnings',
            style: pw.TextStyle(
              fontWeight: pw.FontWeight.bold,
              color: PdfColors.indigo,
            ),
          ),
        ),
        pw.Table(
          border: pw.TableBorder.all(color: PdfColors.grey300),
          children: [
            _buildTableRow('Basic Salary', '$currency ${salary.baseSalary.toStringAsFixed(2)}'),
            _buildTableRow('Working Days', '${salary.actualWorkingDays}/${salary.totalWorkingDays}'),
            _buildTableRow('Per Day Salary', '$currency ${perDaySalary.toStringAsFixed(2)}'),
          ],
        ),
      ],
    );
  }

  static pw.Widget _buildDeductionsTable(SalaryEntity salary, String currency) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Container(
          padding: const pw.EdgeInsets.symmetric(vertical: 6, horizontal: 12),
          color: PdfColors.red50,
          child: pw.Text(
            'Deductions',
            style: pw.TextStyle(
              fontWeight: pw.FontWeight.bold,
              color: PdfColors.red,
            ),
          ),
        ),
        pw.Table(
          border: pw.TableBorder.all(color: PdfColors.grey300),
          children: [
            if (salary.unpaidLeavesTaken > 0)
              _buildTableRow('Unpaid Leaves (${salary.unpaidLeavesTaken})',
                  '-$currency ${(salary.unpaidLeavesTaken * salary.baseSalary / salary.totalWorkingDays).toStringAsFixed(2)}'),
            if (salary.halfDaysTaken > 0)
              _buildTableRow('Half Days (${salary.halfDaysTaken})',
                  '-$currency ${(salary.halfDaysTaken * salary.baseSalary / salary.totalWorkingDays * 0.5).toStringAsFixed(2)}'),
            if (salary.lateDays > 0)
              _buildTableRow('Late Days (${salary.lateDays})',
                  '-$currency ${(salary.lateDays * salary.baseSalary / salary.totalWorkingDays * 0.1).toStringAsFixed(2)}'),
            _buildTableRow('Total Deductions', '-$currency ${salary.totalDeductions.toStringAsFixed(2)}',
                isBold: true, color: PdfColors.red),
          ],
        ),
      ],
    );
  }

  static pw.Widget _buildNetSalary(SalaryEntity salary, String currency) {
    return pw.Container(
      padding: const pw.EdgeInsets.all(16),
      decoration: pw.BoxDecoration(
        color: PdfColors.indigo50,
        border: pw.Border.all(color: PdfColors.indigo),
        borderRadius: const pw.BorderRadius.all(pw.Radius.circular(4)),
      ),
      child: pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        children: [
          pw.Text(
            'NET SALARY',
            style: pw.TextStyle(
              fontSize: 18,
              fontWeight: pw.FontWeight.bold,
              color: PdfColors.indigo,
            ),
          ),
          pw.Text(
            '$currency ${salary.netSalary.toStringAsFixed(2)}',
            style: pw.TextStyle(
              fontSize: 22,
              fontWeight: pw.FontWeight.bold,
              color: PdfColors.indigo,
            ),
          ),
        ],
      ),
    );
  }

  static pw.Widget _buildFooter() {
    return pw.Column(
      children: [
        pw.Divider(color: PdfColors.grey300),
        pw.SizedBox(height: 8),
        pw.Row(
          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
          children: [
            pw.Text(
              'LeaveGuard Pro',
              style: pw.TextStyle(fontSize: 10, color: PdfColors.grey700),
            ),
            pw.Text(
              'This is a computer-generated document',
              style: pw.TextStyle(fontSize: 10, color: PdfColors.grey700),
            ),
          ],
        ),
      ],
    );
  }

  static pw.TableRow _buildTableRow(String label, String value,
      {bool isBold = false, PdfColor? color}) {
    return pw.TableRow(
      children: [
        pw.Padding(
          padding: const pw.EdgeInsets.all(8),
          child: pw.Text(label,
              style: pw.TextStyle(
                  fontWeight: isBold ? pw.FontWeight.bold : pw.FontWeight.normal,
                  color: color)),
        ),
        pw.Padding(
          padding: const pw.EdgeInsets.all(8),
          child: pw.Text(value,
              style: pw.TextStyle(
                  fontWeight: isBold ? pw.FontWeight.bold : pw.FontWeight.normal,
                  color: color),
              textAlign: pw.TextAlign.right),
        ),
      ],
    );
  }
}
