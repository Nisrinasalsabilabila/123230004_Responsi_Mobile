import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/anime_model.dart';
import '../controllers/favorite_controller.dart';

class DetailView extends StatelessWidget {
  final Anime anime;
  final FavoriteController favCtrl = Get.find<FavoriteController>();

  DetailView({required this.anime});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Streaming Node"),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Hero(
                    tag: anime.id,
                    child: Image.network(
                      anime.posterImage,
                      width: double.infinity,
                      height: 260,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          anime.title,
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.teal,
                          ),
                        ),
                        SizedBox(height: 6),
                        Text(
                          "Score: ${anime.averageRating} | Limit: ${anime.ageRating}",
                          style: TextStyle(
                            color: Colors.orange[800],
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Divider(height: 30),
                        Text(
                          anime.description,
                          style: TextStyle(
                            color: Colors.black87,
                            fontSize: 13,
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          Container(
            padding: EdgeInsets.all(16),
            color: Colors.teal[50],
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Perbaikan Obx pembungkus status tombol favorit Nisrina
                Obx(() {
                  bool statusFav = favCtrl.isFavorite(anime.id);
                  return ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: statusFav
                          ? Colors.red
                          : Colors.grey[300],
                    ),
                    icon: Icon(
                      Icons.favorite,
                      color: statusFav ? Colors.white : Colors.teal,
                    ),
                    label: Text(
                      statusFav ? "FAVORITED" : "ADD FAVORITE",
                      style: TextStyle(
                        color: statusFav ? Colors.white : Colors.teal,
                      ),
                    ),
                    onPressed: () => favCtrl.toggleFavorite(anime.toMap()),
                  );
                }),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.teal),
                  child: Text(
                    "WATCH STATIC",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
