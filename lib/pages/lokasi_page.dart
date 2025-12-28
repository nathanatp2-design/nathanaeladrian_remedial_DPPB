import 'package:flutter/material.dart';
import '../data/lokasi_dummy.dart';

class LokasiPage extends StatelessWidget {
  const LokasiPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Lokasi Sensor Banjir')),
      body: ListView.builder(
        padding: const EdgeInsets.all(10),
        itemCount: lokasiList.length,
        itemBuilder: (context, index) {
          final lokasi = lokasiList[index];
          return Card(
            child: ListTile(
              leading: const Icon(Icons.water),
              title: Text(
                lokasi['nama']!,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(
                  'Kecamatan: ${lokasi['kecamatan']}\nStatus: ${lokasi['status']}'),
            ),
          );
        },
      ),
    );
  }
}
