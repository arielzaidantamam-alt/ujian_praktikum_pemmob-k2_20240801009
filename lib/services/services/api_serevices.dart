import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/facility_report.dart';

class ApiService {
  static const String baseUrl = 'https://jsonplaceholder.typicode.com/comments';

  // GET: 5 Laporan awal
  static Future<List<FacilityReport>> fetchInitialReports() async {
    final response = await http.get(Uri.parse('$baseUrl?_limit=5'));
    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      final categories = ['Cleanliness', 'Electricity', 'Classroom'];
      return List.generate(data.length, (index) {
        final item = data[index];
        return FacilityReport(
          id: item['id'],
          locationTitle: item['name'],
          issueDetail: item['body'],
          facilityType: categories[index % categories.length],
          status: 'Pending',
          latitude: -6.1754,
          longitude: 106.8272,
        );
      });
    }
    throw Exception('Gagal memuat data API');
  }

  // POST: Kirim laporan baru
  static Future<FacilityReport> createReport(
    FacilityReport report,
    String nim,
  ) async {
    final body = jsonEncode({
      'name': report.locationTitle,
      'body': report.issueDetail,
      'facilityType': report.facilityType,
      'status': report.status,
      'latitude': report.latitude,
      'longitude': report.longitude,
      'postId': 1,
      'nim': nim,
    });

    final response = await http.post(
      Uri.parse(baseUrl),
      headers: {'Content-Type': 'application/json'},
      body: body,
    );

    if (response.statusCode == 201) {
      final data = jsonDecode(response.body);
      return FacilityReport(
        id: data['id'] is int
            ? data['id']
            : DateTime.now().millisecondsSinceEpoch,
        locationTitle: report.locationTitle,
        issueDetail: report.issueDetail,
        facilityType: report.facilityType,
        status: report.status,
        latitude: report.latitude,
        longitude: report.longitude,
      );
    }
    throw Exception('Gagal mengirim laporan');
  }

  // DELETE: Hapus laporan
  static Future<bool> deleteReport(int id) async {
    final response = await http.delete(Uri.parse('$baseUrl/$id'));
    return response.statusCode == 200;
  }
}
