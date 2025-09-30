import 'package:flutter/material.dart';
import 'package:pengolahan_data_d/data/game_store_data.dart';
import 'package:pengolahan_data_d/pages/login_page.dart';
import 'package:pengolahan_data_d/pages/profile_page.dart';
import 'detailpage.dart';

class HomePage extends StatelessWidget {
  final String username;
  const HomePage({super.key, required this.username});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Home Page'),
        //automaticallyImplyLeading: true, (dia jadi ada tombol backnya, false jadi hilang)
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return ProfilePage(
                      username: username,
                      recentGames: gameList,
                    );
                  },
                ),
              );
            },
            icon: Icon(Icons.person),
          ),
          IconButton(
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return LoginPage();
                  },
                ),
                (route) => false,
              );
            },
            icon: Icon(Icons.logout_outlined, color: Colors.red),
            // Aksi ketika ikon ditekan
          ),
        ],
      ),

      body: Padding(
        padding: EdgeInsets.all(30),
        child: Column(
          children: [
            Text(
              "Welcome $username",
              style: TextStyle(fontSize: 50, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            //gridview
            Expanded(
              child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2, //jumlah kolom
                  crossAxisSpacing: 30, //jarak antar kolom
                  mainAxisSpacing: 16, //jarak antar baris
                ),
                itemBuilder: (context, index) {
                  return _gameStore(context, index);
                },
                itemCount: gameList.length,
              ),
            ),
          ],
        ), //menampilkan data username
      ),
    );
  }

  Widget _gameStore(BuildContext content, int index) {
    return InkWell(
      onTap: () {
        Navigator.push(
          content,
          MaterialPageRoute(
            builder: (context) => Detailpage(game: gameList[index]),
          ),
        );
      },
      child: Container(
        padding: EdgeInsets.all(12),

        decoration: BoxDecoration(
          color: Colors.blue,

          border: BoxBorder.all(width: 2),
        ),
        child: Column(
          children: [
            Image.network(
              gameList[index].imageUrls[0],
              width: double.infinity, // Gambar mengambil lebar penuh Container
              height:
                  450, // Opsional: Berikan tinggi tetap agar tampilan konsisten
              fit: BoxFit
                  .cover, // Gambar dipotong sedikit agar pas di ruang yang diberikan
            ),

            SizedBox(height: 10),

            Text(
              gameList[index].name,
              style: TextStyle(
                fontSize: 50,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            SizedBox(height: 8),

            Text(
              "Genre: ${gameList[index].tags}",
              style: const TextStyle(fontSize: 20, color: Colors.black),
            ),
            SizedBox(height: 8),

            Text(
              "Price : ${gameList[index].price}",
              style: const TextStyle(fontSize: 20, color: Colors.red),
            ),
          ],
        ),
      ),
    ); //inkwell biar bisa di klik
  }
}
