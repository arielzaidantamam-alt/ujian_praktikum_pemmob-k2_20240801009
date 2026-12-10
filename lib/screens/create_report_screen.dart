import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/report_provider.dart';
import '../models/facility_report.dart';
import '../services/location_service.dart';

class CreateReportScreen extends StatefulWidget {
  const CreateReportScreen({super.key});

  @override
  State<CreateReportScreen> createState() => _CreateReportScreenState();
}

class _CreateReportScreenState extends State<CreateReportScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _detailController = TextEditingController();
  String _selectedType = 'Cleanliness';
  double? _latitude;
  double? _longitude;
  bool _gettingLocation = false;

  void _fetchLocation() async {
    setState(() => _gettingLocation = true);
    final pos = await LocationService.getCurrentLocation();
    setState(() {
      _gettingLocation = false;
      _latitude = pos?.latitude ?? LocationService.fallbackLat;
      _longitude = pos?.longitude ?? LocationService.fallbackLng;
    });

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Koordinat: $_latitude, $_longitude')),
      );
    }
  }

  void _submit() async {
    if (!_formKey.currentState!.validate()) return;
    if (_latitude == null || _longitude == null) {
      _latitude = LocationService.fallbackLat;
      _longitude = LocationService.fallbackLng;
    }

    final newReport = FacilityReport(
      id: DateTime.now().millisecondsSinceEpoch,
      locationTitle: _titleController.text.trim(),
      issueDetail: _detailController.text.trim(),
      facilityType: _selectedType,
      latitude: _latitude!,
      longitude: _longitude!,
      status: 'Pending',
    );

    await context.read<ReportProvider>().addReport(newReport);

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Laporan berhasil ditambahkan')),
      );
      _titleController.clear();
      _detailController.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Buat Laporan Baru')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(labelText: 'Judul Lokasi / Ruangan'),
                validator: (v) => v == null || v.trim().isEmpty ? 'Wajib diisi' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _detailController,
                decoration: const InputDecoration(labelText: 'Detail Kendala'),
                maxLines: 3,
                validator: (v) => v == null || v.trim().isEmpty ? 'Wajib diisi' : null,
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                value: _selectedType,
                items: const [
                  DropdownMenuItem(value: 'Cleanliness', child: Text('Kebersihan')),
                  DropdownMenuItem(value: 'Electricity', child: Text('Listrik & AC')),
                  DropdownMenuItem(value: 'Classroom', child: Text('Sarana Kelas')),
                ],
                onChanged: (v) => setState(() => _selectedType = v!),
                decoration: const InputDecoration(labelText: 'Tipe Fasilitas'),
              ),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: _gettingLocation ? null : _fetchLocation,
                icon: const Icon(Icons.my_location),
                label: Text(_gettingLocation ? 'Mendeteksi...' : 'Ambil Koordinat LBS'),
              ),
              if (_latitude != null)
                Padding(
                  padding: const EdgeInsets.only(top: 8.0),
                  child: Text('Lat: $_latitude, Lng: $_longitude', style: const TextStyle(color: Colors.grey)),
                ),
              const SizedBox(height: 24),
              ElevatedButton(
                style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 14)),
                onPressed: _submit,
                child: const Text('Kirim Laporan'),
              )
            ],
          ),
        ),
      ),
    );
  }
}
