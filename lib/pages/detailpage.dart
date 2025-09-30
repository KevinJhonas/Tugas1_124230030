import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:pengolahan_data_d/models/game_store.dart';

class Detailpage extends StatelessWidget {
  final GameStore game;
  const Detailpage({super.key, required this.game});

  // Fungsi untuk meluncurkan URL
  Future<void> _launchUrl(String url) async {
    final Uri uri = Uri.parse(url);
    // Mencoba membuka URL. LaunchMode.externalApplication akan membukanya di browser eksternal.
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      // Menangani kesalahan jika URL tidak dapat dibuka
      throw Exception('Tidak dapat membuka tautan: $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Detail Page")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Image.network(game.imageUrls[0]),
            SizedBox(height: 20),
            Text(
              game.name,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),

            // --- Tentang Game (About) ---
            // const Text(
            //   'About Game:',
            //   style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            // ),
            // const SizedBox(height: 8),
            Text(
              game.about,
              textAlign: TextAlign.justify,
              style: const TextStyle(fontSize: 16, height: 1.5),
            ),
            const Divider(height: 24),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Text(
                  '📅 Release: ${game.releaseDate}',
                  style: const TextStyle(
                    fontSize: 16,
                    fontStyle: FontStyle.italic,
                  ),
                ),
                Text(
                  '💰 Price: ${game.price}',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.green,
                  ),
                ),
              ],
            ),
            const Divider(height: 24),
            // --- Ulasan (Review) ---
            const Text(
              'Detail Review:',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              '⭐ Rata-rata: ${game.reviewAverage}',
              style: const TextStyle(fontSize: 16),
            ),
            Text(
              '👥 Total Review: ${game.reviewCount}',
              style: const TextStyle(fontSize: 16),
            ),
            const Divider(height: 24),

            // --- Tags ---
            const Text(
              'Tags/Kategori:',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            // Gunakan Wrap untuk menata tags secara rapi dan otomatis pindah baris
            Wrap(
              spacing: 8.0, // Jarak antar tag horizontal
              runSpacing: 4.0, // Jarak antar baris tag vertikal
              children: game.tags.map((tag) {
                return Chip(
                  label: Text(tag),
                  backgroundColor: Colors.blue.shade50,
                  labelStyle: TextStyle(
                    color: Colors.blue.shade700,
                    fontWeight: FontWeight.w500,
                  ),
                );
              }).toList(),
            ),
            const Divider(height: 30),

            // --- Link Store (Tombol yang Dapat Diklik) ---
            Center(
              child: ElevatedButton.icon(
                onPressed: () {
                  // Panggil fungsi _launchUrl untuk membuka tautan toko
                  _launchUrl(game.linkStore);
                },

                icon: const Icon(Icons.open_in_new),
                label: const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                  child: Text(
                    'Kunjungi Halaman Toko',
                    style: TextStyle(fontSize: 18),
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.white,
                  backgroundColor: Colors.blue,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
