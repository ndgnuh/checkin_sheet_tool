// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dtypes.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Student _$StudentFromJson(Map<String, dynamic> json) => _Student(
      id: json['id'] as String,
      name: json['name'] as String,
      ord: (json['ord'] as num).toInt(),
    );

Map<String, dynamic> _$StudentToJson(_Student instance) => <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'ord': instance.ord,
    };

_Classroom _$ClassroomFromJson(Map<String, dynamic> json) => _Classroom(
      classId: json['classId'] as String,
      subjectId: json['subjectId'] as String,
      subjectName: json['subjectName'] as String,
      teacher: json['teacher'] as String,
      students: (json['students'] as List<dynamic>)
          .map((e) => Student.fromJson(e as Map<String, dynamic>))
          .toList(),
      importSource: $enumDecode(_$ImportSourceEnumMap, json['importSource']),
    );

Map<String, dynamic> _$ClassroomToJson(_Classroom instance) =>
    <String, dynamic>{
      'classId': instance.classId,
      'subjectId': instance.subjectId,
      'subjectName': instance.subjectName,
      'teacher': instance.teacher,
      'students': instance.students,
      'importSource': _$ImportSourceEnumMap[instance.importSource]!,
    };

const _$ImportSourceEnumMap = {
  ImportSource.fromFamiSoHoa: 'fromFamiSoHoa',
  ImportSource.fromQuanLyDaoTao: 'fromQuanLyDaoTao',
};
