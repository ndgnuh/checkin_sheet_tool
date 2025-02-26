// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dtypes.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Student {
  String get id;
  String get name;
  int get ord;

  /// Create a copy of Student
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $StudentCopyWith<Student> get copyWith =>
      _$StudentCopyWithImpl<Student>(this as Student, _$identity);

  /// Serializes this Student to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Student &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.ord, ord) || other.ord == ord));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, ord);

  @override
  String toString() {
    return 'Student(id: $id, name: $name, ord: $ord)';
  }
}

/// @nodoc
abstract mixin class $StudentCopyWith<$Res> {
  factory $StudentCopyWith(Student value, $Res Function(Student) _then) =
      _$StudentCopyWithImpl;
  @useResult
  $Res call({String id, String name, int ord});
}

/// @nodoc
class _$StudentCopyWithImpl<$Res> implements $StudentCopyWith<$Res> {
  _$StudentCopyWithImpl(this._self, this._then);

  final Student _self;
  final $Res Function(Student) _then;

  /// Create a copy of Student
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? ord = null,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      ord: null == ord
          ? _self.ord
          : ord // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _Student implements Student {
  _Student({required this.id, required this.name, required this.ord});
  factory _Student.fromJson(Map<String, dynamic> json) =>
      _$StudentFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final int ord;

  /// Create a copy of Student
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$StudentCopyWith<_Student> get copyWith =>
      __$StudentCopyWithImpl<_Student>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$StudentToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Student &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.ord, ord) || other.ord == ord));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, ord);

  @override
  String toString() {
    return 'Student(id: $id, name: $name, ord: $ord)';
  }
}

/// @nodoc
abstract mixin class _$StudentCopyWith<$Res> implements $StudentCopyWith<$Res> {
  factory _$StudentCopyWith(_Student value, $Res Function(_Student) _then) =
      __$StudentCopyWithImpl;
  @override
  @useResult
  $Res call({String id, String name, int ord});
}

/// @nodoc
class __$StudentCopyWithImpl<$Res> implements _$StudentCopyWith<$Res> {
  __$StudentCopyWithImpl(this._self, this._then);

  final _Student _self;
  final $Res Function(_Student) _then;

  /// Create a copy of Student
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? ord = null,
  }) {
    return _then(_Student(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      ord: null == ord
          ? _self.ord
          : ord // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
mixin _$Classroom {
  String get classId;
  String get subjectId;
  String get subjectName;
  String get teacher;
  List<Student> get students;
  ImportSource get importSource;

  /// Create a copy of Classroom
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ClassroomCopyWith<Classroom> get copyWith =>
      _$ClassroomCopyWithImpl<Classroom>(this as Classroom, _$identity);

  /// Serializes this Classroom to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Classroom &&
            (identical(other.classId, classId) || other.classId == classId) &&
            (identical(other.subjectId, subjectId) ||
                other.subjectId == subjectId) &&
            (identical(other.subjectName, subjectName) ||
                other.subjectName == subjectName) &&
            (identical(other.teacher, teacher) || other.teacher == teacher) &&
            const DeepCollectionEquality().equals(other.students, students) &&
            (identical(other.importSource, importSource) ||
                other.importSource == importSource));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, classId, subjectId, subjectName,
      teacher, const DeepCollectionEquality().hash(students), importSource);

  @override
  String toString() {
    return 'Classroom(classId: $classId, subjectId: $subjectId, subjectName: $subjectName, teacher: $teacher, students: $students, importSource: $importSource)';
  }
}

/// @nodoc
abstract mixin class $ClassroomCopyWith<$Res> {
  factory $ClassroomCopyWith(Classroom value, $Res Function(Classroom) _then) =
      _$ClassroomCopyWithImpl;
  @useResult
  $Res call(
      {String classId,
      String subjectId,
      String subjectName,
      String teacher,
      List<Student> students,
      ImportSource importSource});
}

/// @nodoc
class _$ClassroomCopyWithImpl<$Res> implements $ClassroomCopyWith<$Res> {
  _$ClassroomCopyWithImpl(this._self, this._then);

  final Classroom _self;
  final $Res Function(Classroom) _then;

  /// Create a copy of Classroom
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? classId = null,
    Object? subjectId = null,
    Object? subjectName = null,
    Object? teacher = null,
    Object? students = null,
    Object? importSource = null,
  }) {
    return _then(_self.copyWith(
      classId: null == classId
          ? _self.classId
          : classId // ignore: cast_nullable_to_non_nullable
              as String,
      subjectId: null == subjectId
          ? _self.subjectId
          : subjectId // ignore: cast_nullable_to_non_nullable
              as String,
      subjectName: null == subjectName
          ? _self.subjectName
          : subjectName // ignore: cast_nullable_to_non_nullable
              as String,
      teacher: null == teacher
          ? _self.teacher
          : teacher // ignore: cast_nullable_to_non_nullable
              as String,
      students: null == students
          ? _self.students
          : students // ignore: cast_nullable_to_non_nullable
              as List<Student>,
      importSource: null == importSource
          ? _self.importSource
          : importSource // ignore: cast_nullable_to_non_nullable
              as ImportSource,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _Classroom extends Classroom {
  _Classroom(
      {required this.classId,
      required this.subjectId,
      required this.subjectName,
      required this.teacher,
      required final List<Student> students,
      required this.importSource})
      : _students = students,
        super._();
  factory _Classroom.fromJson(Map<String, dynamic> json) =>
      _$ClassroomFromJson(json);

  @override
  final String classId;
  @override
  final String subjectId;
  @override
  final String subjectName;
  @override
  final String teacher;
  final List<Student> _students;
  @override
  List<Student> get students {
    if (_students is EqualUnmodifiableListView) return _students;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_students);
  }

  @override
  final ImportSource importSource;

  /// Create a copy of Classroom
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ClassroomCopyWith<_Classroom> get copyWith =>
      __$ClassroomCopyWithImpl<_Classroom>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$ClassroomToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Classroom &&
            (identical(other.classId, classId) || other.classId == classId) &&
            (identical(other.subjectId, subjectId) ||
                other.subjectId == subjectId) &&
            (identical(other.subjectName, subjectName) ||
                other.subjectName == subjectName) &&
            (identical(other.teacher, teacher) || other.teacher == teacher) &&
            const DeepCollectionEquality().equals(other._students, _students) &&
            (identical(other.importSource, importSource) ||
                other.importSource == importSource));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, classId, subjectId, subjectName,
      teacher, const DeepCollectionEquality().hash(_students), importSource);

  @override
  String toString() {
    return 'Classroom(classId: $classId, subjectId: $subjectId, subjectName: $subjectName, teacher: $teacher, students: $students, importSource: $importSource)';
  }
}

/// @nodoc
abstract mixin class _$ClassroomCopyWith<$Res>
    implements $ClassroomCopyWith<$Res> {
  factory _$ClassroomCopyWith(
          _Classroom value, $Res Function(_Classroom) _then) =
      __$ClassroomCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String classId,
      String subjectId,
      String subjectName,
      String teacher,
      List<Student> students,
      ImportSource importSource});
}

/// @nodoc
class __$ClassroomCopyWithImpl<$Res> implements _$ClassroomCopyWith<$Res> {
  __$ClassroomCopyWithImpl(this._self, this._then);

  final _Classroom _self;
  final $Res Function(_Classroom) _then;

  /// Create a copy of Classroom
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? classId = null,
    Object? subjectId = null,
    Object? subjectName = null,
    Object? teacher = null,
    Object? students = null,
    Object? importSource = null,
  }) {
    return _then(_Classroom(
      classId: null == classId
          ? _self.classId
          : classId // ignore: cast_nullable_to_non_nullable
              as String,
      subjectId: null == subjectId
          ? _self.subjectId
          : subjectId // ignore: cast_nullable_to_non_nullable
              as String,
      subjectName: null == subjectName
          ? _self.subjectName
          : subjectName // ignore: cast_nullable_to_non_nullable
              as String,
      teacher: null == teacher
          ? _self.teacher
          : teacher // ignore: cast_nullable_to_non_nullable
              as String,
      students: null == students
          ? _self._students
          : students // ignore: cast_nullable_to_non_nullable
              as List<Student>,
      importSource: null == importSource
          ? _self.importSource
          : importSource // ignore: cast_nullable_to_non_nullable
              as ImportSource,
    ));
  }
}

// dart format on
