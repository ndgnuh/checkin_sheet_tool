import 'package:freezed_annotation/freezed_annotation.dart';

part 'dtypes.freezed.dart';
part 'dtypes.g.dart';

enum ImportSource {
  fromFamiSoHoa,
  fromQuanLyDaoTao;

  @override
  String toString() {
    return switch (this) {
      fromFamiSoHoa => "FaMI Số hóa",
      fromQuanLyDaoTao => "Quản lý đào tạo",
    };
  }
}

@freezed
abstract class Student with _$Student {
  factory Student({
    required String id,
    required String name,
    required int ord,
  }) = _Student;

  factory Student.fromJson(Map<String, Object?> json) =>
      _$StudentFromJson(json);
}

@freezed
abstract class Classroom with _$Classroom {
  const Classroom._();

  factory Classroom({
    required String classId,
    required String subjectId,
    required String subjectName,
    required String teacher,
    required List<Student> students,
    required ImportSource importSource,
  }) = _Classroom;

  factory Classroom.fromJson(Map<String, Object?> json) =>
      _$ClassroomFromJson(json);
}
