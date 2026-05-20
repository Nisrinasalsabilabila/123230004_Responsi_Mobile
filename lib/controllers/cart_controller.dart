import 'package:get/get.dart';
import '../services/cart_service.dart';
import 'auth_controller.dart';

class CartController extends GetxController {
  final AuthController authController = Get.find<AuthController>();
  final CartService _cartService = CartService();
  var cartItems = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    fetchUserCart();
    super.onInit();
  }

  void fetchUserCart() {
    String user = authController.currentUsername.value;
    List allData = _cartService.getAllItems();

    var filtered = allData.where((item) => item['username'] == user).toList();
    cartItems.value = filtered
        .map((e) => Map<String, dynamic>.from(e))
        .toList();
  }

  void addToCart(Map<String, dynamic> productMap, int qty) {
    String user = authController.currentUsername.value;
    String key = "${user}_${productMap['id']}";

    Map<String, dynamic> cartData = {
      'uniqueKey': key,
      'username': user,
      'id': productMap['id'],
      'title': productMap['title'],
      'price': productMap['price'],
      'thumbnail': productMap['thumbnail'],
      'qty': qty,
    };

    _cartService.saveToHive(key, cartData);
    fetchUserCart();
    Get.snackbar("Berhasil", "Produk masuk ke keranjang.");
  }

  void removeFromCart(String uniqueKey) {
    _cartService.deleteFromHive(uniqueKey);
    fetchUserCart();
  }

  double get totalPrice {
    return cartItems.fold(
      0,
      (sum, item) => sum + (item['price'] * item['qty']),
    );
  }
}
