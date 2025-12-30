import 'package:flutter/material.dart';

class JobCard extends StatelessWidget {
  final String posisi;
  final String perusahaan;
  final String lokasi;
  final String tipe;

  const JobCard({
    super.key,
    required this.posisi,
    required this.perusahaan,
    required this.lokasi,
    required this.tipe,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              posisi,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 6),
            Text(perusahaan),
            const SizedBox(height: 4),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(lokasi),
                Chip(
                  label: Text(tipe),
                  backgroundColor: Colors.blue.shade50,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
