import 'package:flutter/material.dart';
import 'package:pengolahan_data_d/models/game_store.dart'; // Asumsi model GameStore ada di sini

class ProfilePage extends StatelessWidget {
  final String username;
  final List<GameStore> recentGames; // Data game yang diterima

  const ProfilePage({
    super.key,
    required this.username,
    required this.recentGames,
  });

  @override
  Widget build(BuildContext context) {
    // ... (warna dan app bar tetap sama)
    return Scaffold(
      backgroundColor: Colors.blue,
      appBar: AppBar(
        title: Text('Profile: $username'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- 1. Bagian Atas: Foto Profil dan Nama ---
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 200,
                  height: 200,
                  decoration: BoxDecoration(
                    image: const DecorationImage(
                      image: NetworkImage(
                        "https://picsum.photos/id/1084/536/354?grayscale",
                      ),
                      fit: BoxFit.cover,
                    ),
                    border: Border.all(color: Colors.amber, width: 1),
                    color: Colors.white,
                  ),
                ),
                const SizedBox(width: 15),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      username,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w400,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Bio',
                      style: TextStyle(color: Colors.black, fontSize: 16),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 30),

            // --- 2. Header Recently Game ---
            const Text(
              "Recently Game",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 16),

            // --- 3. Daftar Game menggunakan ListView.builder ---
            // Gunakan Column.children karena sudah di dalam SingleChildScrollView
            ...recentGames.map((game) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 16.0),
                child: _buildGameItem(game),
              );
            }).toList(),

            // --------------------------------------------------
          ],
        ),
      ),
    );
  }

  // Widget Pembantu untuk menampilkan satu item game
  Widget _buildGameItem(GameStore game) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 1. Foto Game (Kiri)
        ClipRRect(
          borderRadius: BorderRadius.circular(8.0),
          child: Image.network(
            game.imageUrls[0],
            width: 120,
            height: 120,
            fit: BoxFit.cover,
          ),
        ),
        const SizedBox(width: 16),

        // 2. Judul dan Deskripsi (Kanan)
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Judul Game
              Text(
                game.name,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 4),
              // Deskripsi Singkat Game
              Text(
                // Ambil potongan deskripsi agar ringkas
                game.about.length > 150
                    ? '${game.about.substring(0, 150)}...'
                    : game.about,
                style: const TextStyle(fontSize: 14, color: Colors.white),
                maxLines: 4,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
