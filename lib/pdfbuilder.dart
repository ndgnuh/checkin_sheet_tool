import 'package:flutter/services.dart' show rootBundle;
import 'package:spreadsheet_decoder/spreadsheet_decoder.dart';
import 'dart:io';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart';
import 'package:pdf/widgets.dart' as pw;
import 'dtypes.dart';

Future<Font> _loadFont(String path) async {
  final fontData = await rootBundle.load(path);
  return Font.ttf(fontData);
}

final fonts = (
  base: _loadFont("assets/static/NotoSerif-Regular.ttf"),
  bold: _loadFont("assets/static/NotoSerif-Bold.ttf"),
  italic: _loadFont("assets/static/NotoSerif-Italic.ttf"),
  boldItalic: _loadFont("assets/static/NotoSerif-BoldItalic.ttf"),
);

extension StringCasingExtension on String {
  String get toCapitalized =>
      length > 0 ? '${this[0].toUpperCase()}${substring(1).toLowerCase()}' : '';

  String get toTitleCase => replaceAll(RegExp(' +'), ' ')
      .split(' ')
      .map((str) => str.toCapitalized)
      .join(' ');
}

extension _ListHelper on List {
  List<(T, T?)> _splice<T>() {
    List<(T, T?)> results = [];
    T? prev;
    for (final (i, entry) in indexed) {
      if (i % 2 == 0) {
        prev = entry;
      } else {
        results.add((prev as T, entry));
        prev = null;
      }
    }
    if (prev != null) {
      results.add((prev as T, null));
    }
    return results;
  }
}

const defaultPadding = EdgeInsetsDirectional.all(3);

Container TextCellH(String text) {
  return Container(
    child: Text(text),
    padding: const EdgeInsetsDirectional.fromSTEB(0, 0, 3, 3),
  );
}

Divider Medskip() {
  return Divider(
    height: 5,
    thickness: 0,
    borderStyle: BorderStyle.none,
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

Future<Document> buildAttendanceList(Classroom classroom) async {
  final defaultTextStyle = TextStyle(
    font: await fonts.base,
    fontItalic: await fonts.italic,
    fontBoldItalic: await fonts.boldItalic,
    fontBold: await fonts.bold,
    fontSize: 9.0,
  );
  final bold = defaultTextStyle.copyWith(
    fontWeight: FontWeight.bold,
  );

  final theme = ThemeData(
    defaultTextStyle: defaultTextStyle,
    header0: bold.copyWith(fontSize: 21.0),
    header1: bold.copyWith(fontSize: 19.0),
    header2: bold.copyWith(fontSize: 17.0),
    header3: bold.copyWith(fontSize: 15.0),
    header4: bold.copyWith(fontSize: 13.0),
    header5: bold.copyWith(fontSize: 11.0),
  );

  const pageTheme = PageTheme(
    pageFormat: PdfPageFormat.a4,
    margin: EdgeInsets.symmetric(
      vertical: 0.5 * PdfPageFormat.inch,
      horizontal: 0.5 * PdfPageFormat.inch,
    ),
  );

  final pdf = Document(
    title: "Phiếu điểm danh lớp ${classroom.subjectName} ${classroom.classId}",
    creator: "Nguyễn Đức Hùng",
    compress: true,
    theme: theme,
  );

  final skip = Divider(
    height: 6 * PdfPageFormat.point,
    borderStyle: BorderStyle.none,
  );

  final page = MultiPage(
    pageTheme: pageTheme,
    build: (context) {
      return [
        // Header widget
        Center(
          child: Text(
            "PHIẾU ĐIỂM DANH",
            style: bold,
            textScaleFactor: 1.5,
          ),
        ),

        skip,

        // Information widget
        Table(
          children: [
            TableRow(
              children: [
                Text("Học phần: "),
                Text(classroom.subjectName),
                Text("Mã học phần: "),
                Text(classroom.subjectId),
              ],
            ),
            TableRow(
              children: [
                Text("Lớp: "),
                Text(classroom.classId),
                Text("Giảng viên: "),
                Text(classroom.teacher),
              ],
            ),
            TableRow(
              children: [
                Text("Tuần: "),
                Text("....."),
                Text("Ngày: "),
                Text("..... / ..... / .........."),
              ],
            ),
          ],
        ),

        skip,

        // Data
        EzTable<(Student, Student?)>(
          alignments: {
            2: Alignment.centerLeft,
            7: Alignment.centerLeft,
          },
          headerAlignments: {
            2: Alignment.center,
            7: Alignment.center,
          },
          columnWidths: {
            2: FlexColumnWidth(),
            7: FlexColumnWidth(),
          },
          headers: [
            "TT",
            "MSSV",
            "Họ và tên",
            "Chữ ký",
            "",
            "TT",
            "MSSV",
            "Họ và tên",
            "Chữ ký",
          ],
          data: classroom.students._splice<Student>(),
          rowBuilder: (i, students) {
            final (s1, s2) = students;
            return [
              s1.ord.toString(),
              s1.id,
              s1.name.toString().toTitleCase,
              null,
              "",
              s2?.ord.toString(),
              s2?.id,
              s2?.name.toString().toTitleCase,
              null,
            ];
          },
        )
      ];
    },
  );

  pdf.addPage(page);

  return pdf;
}

class EzTable<T> extends StatelessWidget {
  final List<Object?> headers;
  final Map<int, Alignment>? alignments;
  final Map<int, TableColumnWidth>? columnWidths;
  final Map<int, Alignment>? headerAlignments;
  final TableBorder? border;
  final EdgeInsetsGeometry padding;
  final bool dataWrap;
  final bool headerWrap;
  final List<T> data;
  final List<Object?> Function(int, T) rowBuilder;
  final PdfColor? headerForeground;

  EzTable({
    required this.data,
    required this.rowBuilder,
    required this.headers,
    this.alignments,
    this.headerAlignments,
    this.columnWidths,
    this.border,
    this.padding = defaultPadding,
    this.dataWrap = false,
    this.headerWrap = false,
    this.headerForeground,
  });

  List<Widget> _headers(Context context) {
    final theme = Theme.of(context);
    return [
      for (final (i, header) in headers.indexed)
        (header is Widget)
            ? header
            : Container(
                padding: padding,
                alignment:
                    headerAlignments?[i] ?? alignments?[i] ?? Alignment.center,
                child: Text(
                  header?.toString() ?? "",
                  softWrap: headerWrap,
                  style: theme.defaultTextStyle.copyWith(
                    color: headerForeground,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              )
    ];
  }

  @override
  Widget build(Context context) {
    final theme = Theme.of(context);

    return Table(
      columnWidths: columnWidths,
      border: border ?? TableBorder.all(),
      children: [
        // Headers
        TableRow(
          verticalAlignment: TableCellVerticalAlignment.middle,
          children: _headers(context),
        ),
        // Data rows
        for (final (rowCount, row) in data.indexed)
          TableRow(
            children: [
              for (final (colCount, data) in rowBuilder(rowCount, row).indexed)
                (data is Widget)
                    ? data
                    : Container(
                        padding: padding,
                        alignment: alignments?[colCount] ?? Alignment.center,
                        child: Text(
                          data?.toString() ?? "",
                          softWrap: dataWrap,
                          style: theme.defaultTextStyle.copyWith(),
                        ),
                      )
            ],
          ),
      ],
    );
  }
}
