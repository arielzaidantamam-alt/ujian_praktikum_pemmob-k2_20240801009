import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/facility_report.dart';
import '../providers/report_provider.dart';
import 'detail_report_screen.dart';

class ReportListScreen extends StatelessWidget {
  const ReportListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ReportProvider>();
    final isEven = provider.isEvenNim;

    return Scaffold(
      appBar: AppBar(title: Text('Campus Report #${provider.nim3Digits}')),
      body: provider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : provider.reports.isEmpty
          ? const Center(child: Text('Tidak ada laporan'))
          : isEven
          ? ListView.builder(
              itemCount: provider.reports.length,
              itemBuilder: (ctx, i) => _buildCard(context, provider.reports[i]),
            )
          : GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.85,
              ),
              itemCount: provider.reports.length,
              itemBuilder: (ctx, i) => _buildCard(context, provider.reports[i]),
            ),
    );
  }

  Widget _buildCard(BuildContext context, FacilityReport report) {
    Color badgeColor = Colors.orange;
    if (report.status == 'Handling') badgeColor = Colors.blue;
    if (report.status == 'Done') badgeColor = Colors.green;

    return Card(
      margin: const EdgeInsets.all(8),
      elevation: 3,
      child: InkWell(
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => DetailReportScreen(reportId: report.id),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      report.locationTitle,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: badgeColor,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      report.status,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                report.issueDetail,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(color: Colors.grey),
              ),
              const Spacer(),
              Text(
                'Kategori: ${report.facilityType}',
                style: const TextStyle(fontSize: 12),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
