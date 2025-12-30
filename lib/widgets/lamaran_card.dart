import 'package:flutter/material.dart';

class LamaranCard extends StatelessWidget {
  final String posisi;
  final String perusahaan;
  final String status;
  final String tanggal;

  const LamaranCard({
    super.key,
    required this.posisi,
    required this.perusahaan,
    required this.status,
    required this.tanggal,
  });

  Color getStatusColor() {
    switch (status) {
      case 'Diterima':
        return Colors.green;
      case 'Ditolak':
        return Colors.red;
      default:
        return Colors.orange;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(
          posisi,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(perusahaan),
            Text('Tanggal: $tanggal'),
          ],
        ),
        trailing: Chip(
          label: Text(status),
          backgroundColor: getStatusColor().withOpacity(0.15),
          labelStyle: TextStyle(color: getStatusColor()),
        ),
      ),
    );
  }
}
