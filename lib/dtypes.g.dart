// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dtypes.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SinhVien _$SinhVienFromJson(Map<String, dynamic> json) => SinhVien(
      id: json['id'] as String,
      name: json['name'] as String,
      ord: (json['ord'] as num).toInt(),
    );

Map<String, dynamic> _$SinhVienToJson(SinhVien instance) => <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'ord': instance.ord,
    };

DanhSachLop _$DanhSachLopFromJson(Map<String, dynamic> json) => DanhSachLop(
      classId: json['classId'] as String,
      subjectId: json['subjectId'] as String,
      subjectName: json['subjectName'] as String,
      teacher: json['teacher'] as String,
      students: (json['students'] as List<dynamic>)
          .map((e) => SinhVien.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$DanhSachLopToJson(DanhSachLop instance) =>
    <String, dynamic>{
      'classId': instance.classId,
      'subjectId': instance.subjectId,
      'subjectName': instance.subjectName,
      'teacher': instance.teacher,
      'students': instance.students,
    };
