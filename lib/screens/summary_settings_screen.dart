import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/report_provider.dart';

class SummarySettingsScreen extends StatelessWidget {
const SummarySettingsScreen({super.key});

@override
Widget build(BuildContext context) {
final provider = context.watch<ReportProvider>();
final summary = provider.getSummary();

return Scaffold(
appBar: AppBar(title: const Text('Ringkasan & Pengaturan')),
body: ListView(
padding: const EdgeInsets.all(16.0),
children: [
const Text('Profil Pelapor', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
Card(
