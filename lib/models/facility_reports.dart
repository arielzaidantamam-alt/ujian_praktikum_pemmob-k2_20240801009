class FacilityReport {
  final int id;
  final String locationTitle;
  final String issueDetail;
  final String facilityType; // Cleanliness, Electricity, Classroom
  String status; // Pending, Handling, Done
  final double latitude;
  final double longitude;

  FacilityReport({
    required this.id,
    required this.locationTitle,
    required this.issueDetail,
    required this.facilityType,
    this.status = 'Pending',
    required this.latitude,
    required this.longitude,
  });

  // Konversi dari JSON (Mendukung mapping JSONPlaceholder: name -> locationTitle, body -> issueDetail)
  factory FacilityReport.fromJson(Map<String, dynamic> json) {
    return FacilityReport(
      id: json['id'] is int
          ? json['id']
          : int.tryParse(json['id'].toString()) ?? 0,
      locationTitle: json['locationTitle'] ?? json['name'] ?? '',
      issueDetail: json['issueDetail'] ?? json['body'] ?? '',
      facilityType: json['facilityType'] ?? 'Cleanliness',
      status: json['status'] ?? 'Pending',
      latitude: (json['latitude'] as num?)?.toDouble() ?? -6.1754,
      longitude: (json['longitude'] as num?)?.toDouble() ?? 106.8272,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'locationTitle': locationTitle,
      'issueDetail': issueDetail,
      'facilityType': facilityType,
      'status': status,
      'latitude': latitude,
      'longitude': longitude,
    };
  }
}
