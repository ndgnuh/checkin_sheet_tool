import 'package:flutter/material.dart';
import 'package:spreadsheet_decoder/spreadsheet_decoder.dart';
import 'package:provider/provider.dart';
import 'package:file_picker/file_picker.dart';
import 'dart:io';
import 'dart:typed_data';
import 'package:path/path.dart' as p;
import 'package:pdf/widgets.dart' show Document;

import 'widgets.dart';
import 'pdfbuilder.dart' show buildAttendanceList, parseExcelList;
import 'dtypes.dart';

class PageModel extends ChangeNotifier {
  String? selectedFile;
  String? error;
  Document? generatedResult;
  DanhSachLop? data;
  List stdouts = [];
  bool isBuilding = false;

  void reset() {
    stdouts = [];
    selectedFile = null;
    generatedResult = null;
    data = null;
    error = null;
    notifyListeners();
  }

  void selectFile() async {
    var result = await FilePicker.platform.pickFiles(
      allowMultiple: false,
      initialDirectory: switch (selectedFile) {
        null => null,
        String file => p.dirname(file),
      },
    );

    var filePath = result?.files.single.path;
    if (filePath == null) {
      return;
    }

    stdouts = [];
    selectedFile = filePath;
    generatedResult = null;
    isBuilding = true;
    notifyListeners();
    data = parseExcelList(filePath);
    error = null;
    // because it is fast;
    await buildOutput();
    isBuilding = false;
    notifyListeners();
  }

  void save() async {
    if (data == null || generatedResult == null) return;

    final fileName = "${data?.classId}-${data?.subjectId}.pdf";
    var mOutput = await FilePicker.platform.saveFile(
      fileName: fileName,
      initialDirectory: p.dirname(selectedFile as String),
    );
    switch (mOutput) {
      case (String outputPath):
        var outputFile = File(outputPath);
        final byteData = await generatedResult?.save();
        await outputFile.writeAsBytes(byteData ?? []);
    }
  }

  Future<void> buildOutput() async {
    isBuilding = true;
    notifyListeners();
    switch (data) {
      case DanhSachLop data:
        generatedResult = null;
        error = null;
        stdouts = [];
        generatedResult = await buildAttendanceList(data);
      default:
        error = "Cannot render because there is no data";
    }
    isBuilding = false;
    notifyListeners();
  }
}

class _ResetButton extends StatelessWidget {
  const _ResetButton();

  Widget builder(context, PageModel model, child) {
    return ElevatedButton.icon(
      label: const Text("Reset"),
      onPressed: model.reset,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<PageModel>(builder: builder);
  }
}

class _BuildButton extends StatelessWidget {
  const _BuildButton();

  Widget builder(context, PageModel model, child) {
    return ElevatedButton.icon(
      label: const Text("Build"),
      onPressed: model.data == null ? null : model.buildOutput,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<PageModel>(builder: builder);
  }
}

class _ErrorViewer extends StatelessWidget {
  const _ErrorViewer();

  Widget builder(context, String? error, child) {
    return Text(error ?? "");
  }

  @override
  Widget build(BuildContext context) {
    return Selector<PageModel, String?>(
      selector: (context, model) => model.error,
      builder: builder,
    );
  }
}

class _SaveButton extends StatelessWidget {
  const _SaveButton();

  Widget builder(context, Document? result, child) {
    return ElevatedButton.icon(
      label: const Text("Save output"),
      onPressed: result != null ? Provider.of<PageModel>(context).save : null,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Selector<PageModel, Document?>(
      selector: (context, model) => model.generatedResult,
      builder: builder,
    );
  }
}

class _BuildingIndicator extends StatelessWidget {
  const _BuildingIndicator();

  @override
  Widget build(BuildContext context) {
    return Selector<PageModel, bool>(
      selector: (context, model) => model.isBuilding,
      builder: (context, isBuilding, child) {
        return switch (isBuilding) {
          false => const SizedBox.shrink(),
          true => const CircularProgressIndicator(),
        };
      },
    );
  }
}

class _InputPicker extends StatelessWidget {
  const _InputPicker();

  @override
  Widget build(BuildContext context) {
    return Selector<PageModel, String?>(
      selector: (context, model) => model.selectedFile,
      builder: (context, String? file, child) {
        return EzTextInput(
          placeholder: "Export từ QLĐT, click để chọn",
          onTap: Provider.of<PageModel>(context).selectFile,
          label: "File excel danh sách lớp",
          readOnly: true,
          value: file,
        );
      },
    );
  }
}

class _DataField extends StatelessWidget {
  final String? Function(DanhSachLop?) getField;
  final String label;
  const _DataField({
    required this.getField,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Selector<PageModel, DanhSachLop?>(
      selector: (context, model) => model.data,
      builder: (context, DanhSachLop? data, child) {
        return EzTextInput(
          label: label,
          readOnly: true,
          value: getField(data),
        );
      },
    );
  }
}

class AttendantList extends StatelessWidget {
  const AttendantList({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => PageModel(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Danh sách điểm danh"),
        ),
        body: ListView(
          children: [
            const ListTile(title: _ErrorViewer()),
            const ListTile(title: _InputPicker()),
            ListTile(
              title: _DataField(
                label: "Mã lớp",
                getField: (data) => data?.classId,
              ),
            ),
            ListTile(
              title: _DataField(
                label: "Mã học phần",
                getField: (data) => data?.subjectId,
              ),
            ),
            ListTile(
              title: _DataField(
                label: "Học phần",
                getField: (data) => data?.subjectName,
              ),
            ),
            ListTile(
              title: _DataField(
                label: "Giảng viên",
                getField: (data) => data?.teacher,
              ),
            ),
            const ListTile(title: _ResetButton()),
            const ListTile(title: _SaveButton()),
          ],
        ),
      ),
    );
  }
}
