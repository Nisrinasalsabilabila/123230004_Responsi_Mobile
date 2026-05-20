import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/auth_controller.dart';
import '../controllers/favorite_controller.dart';

class ProfileView extends StatelessWidget {
  final AuthController authCtrl = Get.find<AuthController>();
  final FavoriteController favCtrl = Get.find<FavoriteController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(32),
        child: Column(
          children: [
            SizedBox(height: 30),
            CircleAvatar(
              radius: 40,
              backgroundColor: Colors.teal,
              child: Icon(Icons.face, size: 45, color: Colors.white),
            ),
            SizedBox(height: 12),
            Obx(
              () => Text(
                authCtrl.currentUsername.value,
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
            Divider(height: 40),
            Obx(
              () => Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Koleksi Library:"),
                  Text(
                    "${favCtrl.favItems.length} Anime",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.teal,
                    ),
                  ),
                ],
              ),
            ),
            Spacer(),
            OutlinedButton(
              style: OutlinedButton.styleFrom(
                side: BorderSide(color: Colors.red),
                minimumSize: Size(double.infinity, 45),
              ),
              onPressed: () => authCtrl.logout(),
              child: Text("SIGN OUT", style: TextStyle(color: Colors.red)),
            ),
          ],
        ),
      ),
    );
  }
}
