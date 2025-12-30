import 'package:flutter/material.dart';
import '../widgets/job_card.dart';

class LowonganPage extends StatelessWidget {
  const LowonganPage({super.key});

  final List<Map<String, String>> lowonganList = const [
    {
      'posisi': 'Staff IT',
      'perusahaan': 'PT Maju Jaya',
      'lokasi': 'Soreang',
      'tipe': 'Full-time',
    },
    {
      'posisi': 'Admin Gudang',
      'perusahaan': 'CV Sumber Rejeki',
      'lokasi': 'Cileunyi',
      'tipe': 'Kontrak',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Daftar Lowongan Pekerjaan')),
      body: ListView.builder(
        itemCount: lowonganList.length,
        itemBuilder: (context, index) {
          final job = lowonganList[index];
          return JobCard(
            posisi: job['posisi']!,
            perusahaan: job['perusahaan']!,
            lokasi: job['lokasi']!,
            tipe: job['tipe']!,
          );
        },
      ),
    );
  }
}
