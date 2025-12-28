import 'package:flutter/material.dart';
import '../data/laporan_dummy.dart';

class LaporanPage extends StatelessWidget {
  const LaporanPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Laporan Banjir')),
      body: ListView.builder(
        itemCount: laporanList.length,
        itemBuilder: (context, index) {
          final laporan = laporanList[index];
          return Card(
            margin: const EdgeInsets.all(8),
            child: ListTile(
              title: Text(laporan['lokasi']!),
              subtitle: Text(
                'Ketinggian: ${laporan['ketinggian']}\n'
                'Status: ${laporan['status']}\n'
                'Waktu: ${laporan['waktu']}',
              ),
            ),
          );
        },
      ),
    );
  }
}
