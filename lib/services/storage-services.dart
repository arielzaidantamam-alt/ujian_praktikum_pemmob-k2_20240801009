import 'dart:convert';
import 'dart:io';

import 'package:path_provider/path_provider.dart';

import '../models/facility_report.dart';

class StorageService {
  static const String _fileName = 'facility_reports.json';

  Future<File> _getLocalFile() async {
    final dir = await getApplicationDocumentsDirectory();
    return File('${dir.path}/$_fileName');
  }

  Future<List<FacilityReport>> readReports() async {
    try {
      final file = await _getLocalFile();
      if (!await file.exists()) return [];
      final content = await file.readAsString();
      if (content.isEmpty) return [];
      final List<dynamic> data = jsonDecode(content);
      return data.map((e) => FacilityReport.fromJson(e)).toList();
    } catch (e) {
      return [];
    }
  }

  Future<void> saveReports(List<FacilityReport> reports) async {
    final file = await _getLocalFile();
    final jsonList = reports.map((r) => r.toJson()).toList();
    await file.writeAsString(jsonEncode(jsonList));
  }
}
