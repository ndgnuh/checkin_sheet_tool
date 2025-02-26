import 'package:flutter/services.dart' show rootBundle;
import 'package:jinja/jinja.dart';
import 'package:excel/excel.dart';
import 'dart:io' as io;
import 'dart:convert';
import 'package:path/path.dart' as p;

final templateEnv = Environment(
  trimBlocks: true,
  leftStripBlocks: true,
  variableStart: "((",
  variableEnd: "))",
  blockStart: "([",
  blockEnd: "])",
);

sealed class TemplateInput {}

class TextInput extends TemplateInput {
  final String key;
  final String name;
  TextInput(this.key, this.name);

  String? validator(String? input) {
    return null;
  }
}

class ExcelInput extends TemplateInput {
  final String key;
  final String name;
  final Map<String, String> columnMaps;
  ExcelInput(this.key, this.name, this.columnMaps);

  String? validator(String? mfile) {
    switch (mfile) {
      case null:
        return "Select a file!";
      case String file:
        ExcelTable xls = ExcelTable.firstSheetOfSync(file);
        Set<String> foundColumns = xls.columns().toSet();
        bool hasAll = foundColumns.containsAll(columnMaps.keys);
        return switch (hasAll) {
          true => null,
          false => "Missing columns ${columnMaps.keys}",
        };
    }
  }

  Future<List<Map<String, String>>> readInput(String file) async {
    ExcelTable xls = await ExcelTable.firstSheetOf(file);
    return xls.toRecords(columnMaps: columnMaps);
  }
}

class ExcelTable {
  final Sheet sheet;
  const ExcelTable(this.sheet);

  String text(int row, int col) {
    CellIndex cellIndex = CellIndex.indexByColumnRow(
      columnIndex: col,
      rowIndex: row,
    );
    Data cell = sheet.cell(cellIndex);
    return cell.value.toString();
  }

  List<String> columns() {
    List<String> names = [];
    int emptyCount = 0;
    for (int i = 0; i < sheet.maxColumns; i++) {
      String value = text(0, i);
      switch (value) {
        case "":
          String name = "Unknown $emptyCount";
          emptyCount = emptyCount + 1;
          names.add(name);
        case String name:
          names.add(name);
      }
    }
    return names;
  }

  List<Map<String, String>> toRecords({
    Map<String, String>? columnMaps,
    List<String>? columns,
  }) {
    // Handle inputs
    switch ((columns, columnMaps)) {
      case (null, null):
        throw "Both [columns] and [columnMaps] cannot be null.";
      case (List<String> cols, null):
        columnMaps = {};
        for (final key in cols) {
          columnMaps[key] = key;
        }
      default:
    }

    columnMaps = columnMaps as Map<String, String>;

    List<Map<String, String>> rets = [];
    List<String> names = this.columns();
    Map<String, int> columnIndices = {};
    for (String col in columnMaps.keys) {
      columnIndices[col] = names.indexOf(col);
    }

    for (int r = 1; r < sheet.maxRows; r++) {
      Map<String, String> record = {};
      for (String key in columnMaps.keys) {
        int? mc = columnIndices[key];
        String value = switch (mc) {
          null => "#N/A",
          int c => text(r, c),
        };
        record[columnMaps[key] as String] = value;
      }
      rets.add(record);
    }
    return rets;
  }

  static ExcelTable firstSheetOfSync(String filepath) {
    var file = io.File(filepath);
    var xl = Excel.decodeBytes(file.readAsBytesSync());
    Sheet sheet = xl.tables.values.first;
    return ExcelTable(sheet);
  }

  static Future<ExcelTable> firstSheetOf(String filepath) async {
    var file = io.File(filepath);
    var xl = Excel.decodeBytes(await file.readAsBytes());
    Sheet sheet = xl.tables.values.first;
    return ExcelTable(sheet);
  }
}

class TexTemplate {
  final String path;
  final String name;
  final List<TemplateInput> inputs;
  final String engine;

  TexTemplate(
    this.path,
    this.name, {
    required this.inputs,
    this.engine = "pdflatex",
  });

  Map<String, String?> initContext() {
    Map<String, String?> ret = {};
    for (TemplateInput input in inputs) {
      switch (input) {
        case (TextInput input):
          ret[input.key] = null;
        case (ExcelInput input):
          ret[input.key] = null;
      }
    }
    return ret;
  }

  Future<io.Process> renderToFile({
    required Map<String, Object?> context,
    required onStdout,
    required onStderr,
    required onExit,
  }) async {
    // Render source
    var template = templateEnv.fromString(await rootBundle.loadString(path));
    var rendered = template.render(context);

    // Create new work directory and write source
    io.Directory workdir = await io.Directory.systemTemp.createTemp();
    String sourceName = "main.tex";
    String outputName = sourceName.replaceAll(".tex", ".pdf");
    String workdirPath = workdir.path;
    String sourcePath = p.join(workdirPath, sourceName);
    String outputPath = p.join(workdirPath, outputName);
    io.File sourceFile = io.File(sourcePath);
    sourceFile.writeAsString(rendered);

    // Run latex renderer
    var process = await io.Process.start(
      "latexmk",
      [sourceName, "-interaction=nonstopmode", "-pdf", "-g"],
      workingDirectory: workdirPath,
    );

    process.stdout.transform(utf8.decoder).forEach(onStdout);
    process.stderr.transform(utf8.decoder).forEach(onStdout);
    process.exitCode.whenComplete(() async {
      switch (await process.exitCode) {
        case 0:
          onExit(await io.File(outputPath).readAsBytes());
        default:
          onExit(null);
      }
    });
    return process;
  }
}

final templateDiemDanh =
    TexTemplate("assets/phieu-diem-danh.tex", "Phiếu điểm danh", inputs: [
  TextInput("maLop", "Mã lớp học"),
  TextInput("hocPhan", "Tên học phần"),
  TextInput("maHocPhan", "Mã học phần"),
  ExcelInput("danhSach", "Danh sách học viên", {
    "MSSV": "MSSV",
    "Họ và tên SV": "HoTen",
  }),
]);
