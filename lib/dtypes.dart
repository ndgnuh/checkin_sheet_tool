import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:json_annotation/json_annotation.dart';

part 'dtypes.g.dart';

@JsonSerializable()
class SinhVien {
  final String id;
  final String name;
  final int ord;

  const SinhVien({
    required this.id,
    required this.name,
    required this.ord,
  });

  factory SinhVien.fromJson(Map<String, Object?> json) =>
      _$SinhVienFromJson(json);

  Map<String, dynamic> toJson() => _$SinhVienToJson(this);
}

@JsonSerializable()
class DanhSachLop {
  final String classId;
  final String subjectId;
  final String subjectName;
  final String teacher;
  final List<SinhVien> students;

  DanhSachLop({
    required this.classId,
    required this.subjectId,
    required this.subjectName,
    required this.teacher,
    required this.students,
  });

  factory DanhSachLop.fromJson(Map<String, Object?> json) =>
      _$DanhSachLopFromJson(json);

  Map<String, dynamic> toJson() => _$DanhSachLopToJson(this);
}
