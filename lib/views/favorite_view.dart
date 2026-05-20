import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/favorite_controller.dart';

class FavoriteView extends StatelessWidget {
  final FavoriteController favCtrl = Get.find<FavoriteController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("My Library"),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Obx(() {
        if (favCtrl.favItems.isEmpty)
          return Center(child: Text("Library is empty."));
        return ListView.builder(
          padding: EdgeInsets.all(16),
          itemCount: favCtrl.favItems.length,
          itemBuilder: (context, index) {
            final data = favCtrl.favItems[index];
            return Container(
              margin: EdgeInsets.only(bottom: 10),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.teal[100]!),
                borderRadius: BorderRadius.circular(8),
              ),
              child: ListTile(
                leading: Image.network(
                  data['posterImage'],
                  width: 40,
                  fit: BoxFit.cover,
                ),
                title: Text(
                  data['title'],
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                subtitle: Text("Score: ${data['averageRating']}"),
                trailing: IconButton(
                  icon: Icon(Icons.clear, color: Colors.red),
                  onPressed: () => favCtrl.removeFavoriteDirectly(data['id']),
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
