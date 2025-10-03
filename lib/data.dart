import 'dtypes.dart';
import 'package:spreadsheet_decoder/spreadsheet_decoder.dart';
import 'dart:io';

export 'dtypes.dart';

class ClassroomRepository {
  static Future<Classroom?> fromQldt(String filePath) async {
    var file = File(filePath);
    var xlsx = SpreadsheetDecoder.decodeBytes(
      await file.readAsBytes(),
    );
    var table = xlsx.tables.values.first;

    // Find which column is which
    final headers = [
      for (final header in table.rows[0]) header.toString().toLowerCase()
    ];
    final classIdColumn = headers.indexOf("mã lớp");
    final subjectIdColumn = headers.indexOf("mã học phần");
    final subjectNameColumn = headers.indexOf("tên học phần");
    final teacherColumn = headers.indexOf("gv giảng dạy");
    final studentIdColumn = headers.indexOf("mssv");
    final studentNameColumn = headers.indexOf("họ và tên sv");

    final classId = table.rows[1][classIdColumn];
    final subjectId = table.rows[1][subjectIdColumn];
    final subjectName = table.rows[1][subjectNameColumn];
    final teacher = table.rows[1][teacherColumn];

    List<Student> students = [];
    for (int r = 1; r < table.maxRows; r++) {
      final student = Student(
        ord: r,
        id: table.rows[r][studentIdColumn],
        name: table.rows[r][studentNameColumn],
      );
      students.add(student);
    }

    return Classroom(
      classId: classId,
      subjectId: subjectId,
      subjectName: subjectName,
      teacher: teacher,
      students: students,
      importSource: ImportSource.fromQuanLyDaoTao,
    );
  }

  /// Đọc danh sách từ Fami số hóa
  static Future<Classroom?> fromFami(String filePath) async {
    final file = File(filePath);
    final xlsx = SpreadsheetDecoder.decodeBytes(await file.readAsBytes());
    final table = xlsx.tables.entries.first.value;

    final rows = table.rows;
    final teacher = rows[2][1].toString();
    final classId = rows[3][1].toString();
    final subjectId = rows[1][4].toString();
    final subjectName = rows[1][1].toString();

    // Probably wrong excel files
    //  STT MSSV	Họ và tên	Chữ ký	Ghi chú
    assert(rows[5][0] == "STT");

    // The records start at 6
    List<Student> students = [
      for (final row in table.rows)
        if (row[0] is int)
          Student(
            id: row[1]?.toString() ?? "",
            name: row[2]?.toString() ?? "",
            ord: int.parse(row[0].toString()), // fool proof
          ),
    ];

    // Probably wrong excel files
    assert(students.isNotEmpty);

    return Classroom(
      classId: classId,
      subjectId: subjectId,
      subjectName: subjectName,
      teacher: teacher,
      students: students,
      importSource: ImportSource.fromFamiSoHoa,
    );
  }
}
