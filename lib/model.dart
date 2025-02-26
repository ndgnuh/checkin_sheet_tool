import 'package:excel/excel.dart';

class Student {
  final String name;
  final String id;

  Student({required this.id, required this.name});
}

class Class {
  late final String classId;
  late final String subjectId;
  late final String subjectName;

  factory fromExcel(String file) {}
}



