import 'package:flutter/services.dart' show rootBundle;
import 'package:spreadsheet_decoder/spreadsheet_decoder.dart';
import 'dart:io';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'dtypes.dart';

Future<pw.Font> _loadFont(String path) async {
  final fontData = await rootBundle.load(path);
  return pw.Font.ttf(fontData);
}

final fonts = (
  base: _loadFont("assets/static/NotoSerif-Regular.ttf"),
  bold: _loadFont("assets/static/NotoSerif-Bold.ttf"),
  italic: _loadFont("assets/static/NotoSerif-Italic.ttf"),
  boldItalic: _loadFont("assets/static/NotoSerif-BoldItalic.ttf"),
);

const cellPadding = pw.EdgeInsetsDirectional.all(3);

pw.Container TextCell(String text) {
  return pw.Container(
    child: pw.Text(text),
    padding: cellPadding,
  );
}

pw.Container TextCellH(String text) {
  return pw.Container(
    child: pw.Text(text),
    padding: const pw.EdgeInsetsDirectional.fromSTEB(0, 0, 3, 3),
  );
}

pw.Divider Medskip() {
  return pw.Divider(
    height: 5,
    thickness: 0,
    borderStyle: pw.BorderStyle.none,
  );
}

pw.Table pdfTable<T>({
  required List<T> data,
  required List<String> headers,
  required List<String> Function(T, int) rowBuilder,
  int? count,
  Map<int, pw.Alignment>? headerAlignments,
  Map<int, pw.Alignment>? alignments,
  Map<int, pw.TableColumnWidth>? columnWidths,
}) {
  count = count ?? data.length;
  return pw.Table(
    defaultVerticalAlignment: pw.TableCellVerticalAlignment.middle,
    tableWidth: pw.TableWidth.max,
    columnWidths: columnWidths,
    border: pw.TableBorder.all(),
    children: [
      pw.TableRow(
        children: [
          for (final (i, header) in headers.indexed)
            pw.Container(
              padding: cellPadding,
              alignment: (headerAlignments?[i] ?? pw.Alignment.center),
              child: pw.Text(
                header,
                style: pw.TextStyle(
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
            ),
        ],
      ),
      for (final (n, row) in data.indexed)
        pw.TableRow(
          children: [
            for (final (c, text) in rowBuilder(row, n).indexed)
              pw.Container(
                padding: cellPadding,
                alignment: alignments?[c] ?? pw.Alignment.centerLeft,
                child: pw.Text(
                  text,
                ),
              )
          ],
        )
    ],
  );
}

List<List<T>> partitionForTwoColTab<T>(
  List<T> data, {
  required List<int> sizes,
}) {
  List<List<T>> ret = [];
  List<T> state = data + [];
  final nsizes = sizes.length;
  while (state.isNotEmpty) {
    // Partition sizes;
    final nParts = ret.length;
    final n = (nParts >= nsizes) ? sizes.last : sizes[nParts];

    // Delete from one and delete from another
    final numAdd = (state.length <= n) ? state.length : n;
    List<T> tmp = [];
    for (int i = 0; i < numAdd; i++) {
      tmp.add(state.removeAt(0));
    }
    ret.add(tmp);
  }
  return ret;
}

DanhSachLop parseExcelList(String filePath) {
  var file = File(filePath);
  var xlsx = SpreadsheetDecoder.decodeBytes(file.readAsBytesSync());
  var table = xlsx.tables.values.first;

  final classId = table.rows[1][1];
  final subjectId = table.rows[1][2];
  final subjectName = table.rows[1][3];
  final teacher = table.rows[1][18];

  List<SinhVien> students = [];
  for (int r = 1; r < table.maxRows; r++) {
    final student = SinhVien(
      ord: r,
      id: table.rows[r][4],
      name: table.rows[r][5],
    );
    students.add(student);
  }

  return DanhSachLop(
    classId: classId,
    subjectId: subjectId,
    subjectName: subjectName,
    teacher: teacher,
    students: students,
  );
}

List<pw.Page> buildPageDiemDanh(
  DanhSachLop data, {
  pw.PageTheme? pageTheme,
  pw.ThemeData? theme,
}) {
  final headerWidget = pw.Table(
    children: [
      pw.TableRow(
        children: [
          TextCellH("Học phần: "),
          TextCellH(data.subjectName),
          TextCellH("Mã học phần: "),
          TextCellH(data.subjectId),
        ],
      ),
      pw.TableRow(
        children: [
          TextCellH("Lớp: "),
          TextCellH(data.classId),
          TextCellH("Giảng viên: "),
          TextCellH(data.teacher),
        ],
      ),
      pw.TableRow(
        children: [
          TextCellH("Tuần: "),
          TextCellH("....."),
          TextCellH("Ngày: "),
          TextCellH("..... / ..... / .........."),
        ],
      ),
    ],
  );

  final pages = <pw.Page>[];
  final studentParts = partitionForTwoColTab(
    data.students,
    sizes: [35, 35, 50],
  );

  // Table data
  const alignments = {
    0: pw.Alignment.center,
    1: pw.Alignment.center,
  };
  const columnWidths = {
    2: pw.IntrinsicColumnWidth(),
  };
  const headers = ["STT", "MSSV", "Họ và tên", "Chữ ký"];

  pw.Table buildTable({required students}) {
    return pdfTable(
      alignments: alignments,
      columnWidths: columnWidths,
      data: students,
      headers: headers,
      rowBuilder: (SinhVien entry, int i) {
        return [entry.ord.toString(), entry.id, entry.name, ""];
      },
    );
  }

  pw.Page buildFirstPage({
    required List<SinhVien> students,
    List<SinhVien>? students2,
  }) {
    return pw.Page(
      pageTheme: pageTheme,
      build: (context) {
        return pw.Column(
          children: [
            pw.Text(
              "PHIẾU ĐIỂM DANH",
              style: theme?.header3,
            ),
            headerWidget,
            pw.Flex(
              direction: pw.Axis.horizontal,
              children: [
                pw.Flexible(child: buildTable(students: students)),
                pw.Flexible(
                    child: (students2 != null)
                        ? buildTable(students: students2)
                        : pw.Text("")),
              ],
            )
          ],
        );
      },
    );
  }

  pw.Page buildNthPage({
    required List<SinhVien> students,
    List<SinhVien>? students2,
  }) {
    return pw.Page(
      pageTheme: pageTheme,
      build: (context) {
        return pw.Flex(
          direction: pw.Axis.horizontal,
          children: [
            pw.Flexible(child: buildTable(students: students)),
            pw.Flexible(
                child: (students2 != null)
                    ? buildTable(students: students2)
                    : pw.Text("")),
          ],
        );
      },
    );
  }

  var first = true;
  while (studentParts.isNotEmpty) {
    pw.Page Function({
      required List<SinhVien> students,
      List<SinhVien>? students2,
    }) buildPageFn;

    if (first) {
      first = false;
      buildPageFn = buildFirstPage;
    } else {
      buildPageFn = buildNthPage;
    }

    if (studentParts.length == 1) {
      final students = studentParts.removeAt(0);
      final page = buildPageFn(students: students);
      pages.add(page);
    } else {
      final students1 = studentParts.removeAt(0);
      final students2 = studentParts.removeAt(0);
      final page = buildPageFn(
        students: students1,
        students2: students2,
      );
      pages.add(page);
    }
  }

  return pages;
}

Future<pw.Document> buildAttendanceList(DanhSachLop data) async {
  final theme = pw.ThemeData(
    defaultTextStyle: pw.TextStyle(
      font: await fonts.base,
      fontItalic: await fonts.italic,
      fontBoldItalic: await fonts.boldItalic,
      fontBold: await fonts.bold,
      fontSize: 9.0,
    ),
    header3: pw.TextStyle(
      font: await fonts.base,
      fontItalic: await fonts.italic,
      fontBoldItalic: await fonts.boldItalic,
      fontBold: await fonts.bold,
      fontSize: 14.0,
    ),
  );

  final pdf = pw.Document(
    title: "Phiếu điểm danh",
    compress: true,
    theme: theme,
  );

  const pageTheme = pw.PageTheme(
    pageFormat: PdfPageFormat.a4,
    clip: true,
    margin: pw.EdgeInsets.symmetric(
      vertical: 50,
      horizontal: 50,
    ),
  );

  final pages = buildPageDiemDanh(
    data,
    pageTheme: pageTheme,
    theme: theme,
  );
  for (final page in pages) {
    pdf.addPage(page);
  }

  return pdf;
}
