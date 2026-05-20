import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/home_controller.dart';
import 'detail_view.dart';

class HomeView extends StatelessWidget {
  final HomeController homeCtrl = Get.put(HomeController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Urutan Anime "),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Obx(() {
        if (homeCtrl.isLoading.value)
          return Center(child: CircularProgressIndicator(color: Colors.teal));
        return GridView.builder(
          padding: EdgeInsets.all(12),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.65,
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
          ),
          itemCount: homeCtrl.animeList.length,
          itemBuilder: (context, index) {
            final anime = homeCtrl.animeList[index];
            return InkWell(
              onTap: () => Get.to(() => DetailView(anime: anime)),
              child: Card(
                elevation: 2,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: anime.posterImage.isNotEmpty
                          ? Image.network(
                              anime.posterImage,
                              width: double.infinity,
                              fit: BoxFit.cover,
                            )
                          : Container(color: Colors.teal[100]),
                    ),
                    Padding(
                      padding: EdgeInsets.all(6),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            anime.title,
                            maxLines: 1,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.teal[900],
                            ),
                          ),
                          Text(
                            "Rating: ${anime.averageRating} ★",
                            style: TextStyle(color: Colors.teal, fontSize: 11),
                          ),
                          Text(
                            "Eps: ${anime.episodeCount ?? 'Ongoing'}",
                            style: TextStyle(fontSize: 10, color: Colors.grey),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
