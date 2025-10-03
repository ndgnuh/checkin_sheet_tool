import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:file_picker/file_picker.dart';
import 'dart:io';
import 'package:path/path.dart' as p;
import 'package:pdf/widgets.dart' show Document;

import 'pdfbuilder.dart' show buildAttendanceList;
import 'data.dart';
import 'abstract_page.dart';

extension _Messages on ScaffoldMessengerState {
  void showItemize({
    required String heading,
    required List<String> items,
    required Color color,
  }) {
    if (items.isEmpty) {
      return;
    }

    final textTheme = TextTheme.of(context);
    final style = TextStyle(
      fontFamily: textTheme.bodyLarge?.fontFamily,
      fontFamilyFallback: textTheme.bodyLarge?.fontFamilyFallback,
      fontSize: 30,
      color: color,
    );
    showSnackBar(
      SnackBar(
        content: DefaultTextStyle(
          style: style,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(heading),
              for (final file in items) Text(file),
            ],
          ),
        ),
      ),
    );
  }
}

class _State extends ChangeNotifier {
  // Constructor
  static of(BuildContext context, {bool listen = false}) {
    return Provider.of<_State>(context, listen: listen);
  }

  //ScaffoldMessengerState messenger;
  BuildContext context;
  _State(this.context);

  // State
  Set<Classroom> classrooms = {};
  bool loading = false;
  Map<Classroom, Document> attendanceLists = {};
  Map<Classroom, String> inputFiles = {};

  void reset() {
    classrooms = {};
    loading = false;
    attendanceLists = {};
    inputFiles = {};
    notifyListeners();
  }

  // Actions
  deleteClassroom(Classroom classroom) {
    classrooms.remove(classroom);
    notifyListeners();
  }

  Future<List<String>> addComplexClassFami() async {
    return [];
  }

  // Load and return list of failed files
  Future<List<String>> addClass(
    Future<Classroom?> Function(String) getterFunction,
  ) async {
    final failed = <String>[];
    final res = await FilePicker.platform.pickFiles(
      dialogTitle: "Chọn danh sách lớp",
      allowMultiple: true,
      type: FileType.custom,
      allowedExtensions: ["xlsx"],
    );
    List<String>? filePaths = res?.paths.whereType<String>().toList();

    // Start loading
    loading = true;
    notifyListeners();

    // Process if any file selected;
    switch (filePaths) {
      case List<String> fPaths:
        for (final filePath in fPaths) {
          Classroom? classroom;
          try {
            classroom = await getterFunction(filePath);
          } catch (e, trace) {
            failed.add(filePath);
            print(e);
            print(trace);
          }
          switch (classroom) {
            case Classroom classroom:
              classrooms.add(classroom);
              attendanceLists[classroom] = await buildAttendanceList(classroom);
              inputFiles[classroom] = filePath;
          }
        }
    }

    // Stop loading
    loading = false;
    notifyListeners();
    return failed;
  }

  Future<List<String>> addClassQldt() async {
    return await addClass(
      ClassroomRepository.fromQldt,
    );
  }

  Future<List<String>> addClassFami() async {
    return await addClass(
      ClassroomRepository.fromFami,
    );
  }

  Future<List<String>> saveResults() async {
    final outputs = <String>[];
    for (final classroom in classrooms) {
      // final result = await buildAttendanceList(classroom) as Document;
      final name = p.withoutExtension(inputFiles[classroom] as String);
      final result = attendanceLists[classroom] as Document;
      final outputPath = "$name-generated.pdf";
      final outputFile = File(outputPath);
      await outputFile.writeAsBytes(await result.save());
      outputs.add(outputPath);
    }
    return outputs;
  }
}

class _ListOfActions extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final sm = ScaffoldMessenger.of(context);
    final cs = ColorScheme.of(context);
    void onFinished(outputFiles) {
      sm.showItemize(
        heading: "Đã lưu kết quả vào những file sau:",
        items: outputFiles,
        color: Colors.green,
      );
    }

    void onFailed(failedFiles) {
      sm.showItemize(
        heading: "Một số file không thể được load:",
        items: failedFiles,
        color: Colors.red,
      );
    }

    final state = _State.of(context);
    return Wrap(
      runSpacing: 10,
      spacing: 10,
      children: [
        ElevatedButton.icon(
          onPressed: () => state.addClassFami().then(onFailed),
          label: Text("Nhập từ FaMI Số hóa"),
        ),
        ElevatedButton.icon(
          onPressed: () => state.addComplexClassFami().then(onFailed),
          label: Text("Nhập từ FaMI Số hóa (ghép file)"),
        ),
        ElevatedButton.icon(
          onPressed: () => state.addClassQldt().then(onFailed),
          label: Text("Nhập từ QLĐT"),
        ),
        ElevatedButton.icon(
          onPressed: () => state.reset(),
          label: Text("Xóa tất cả"),
        ),
        Consumer<_State>(builder: (context, state, _) {
          switch (state.loading) {
            case true:
              return CircularProgressIndicator();
            case false:
              return ElevatedButton.icon(
                onPressed: (state.classrooms.isNotEmpty)
                    ? () => state.saveResults().then(onFinished)
                    : null,
                label: Text("Lưu"),
              );
          }
        }),
      ],
    );
  }
}

class _ListOfClasses extends StatelessWidget {
  const _ListOfClasses();

  @override
  Widget build(BuildContext context) {
    return Selector<_State, List<Classroom>>(
      selector: (context, model) => model.classrooms.toList(),
      builder: (context, data, _) => ListView.builder(
        shrinkWrap: true,
        itemCount: data.length,
        itemBuilder: (context, i) {
          final classroom = data[i];
          return ListTile(
            onTap: () {},
            onFocusChange: (_) {},
            title: Text("Lớp ${classroom.classId} - GV: ${classroom.teacher}"),
            subtitle: Text(
                "${classroom.subjectName} - ${classroom.subjectId} - ${classroom.students.length} SV - Nhập từ ${classroom.importSource.toString()}"),
            trailing: IconButton(
              onPressed: () => _State.of(context).deleteClassroom(classroom),
              icon: Icon(Icons.close),
            ),
          );
        },
      ),
    );
  }
}

class AttendantList extends EzPage<_State> {
  const AttendantList({super.key});

  @override
  String pageName() => "Danh sách điểm danh";

  @override
  createState(BuildContext context) => _State(context);

  @override
  Widget buildBody(BuildContext context) {
    return Column(
      children: [
        _ListOfActions(),
        Expanded(
          child: _ListOfClasses(),
        ),
      ],
    );
  }
}
