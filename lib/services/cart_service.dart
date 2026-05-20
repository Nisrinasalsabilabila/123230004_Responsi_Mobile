import 'package:hive_flutter/hive_flutter.dart';

class CartService {
  final Box _cartBox = Hive.box('cartBox');

  void saveToHive(String uniqueKey, Map<String, dynamic> cartData) {
    _cartBox.put(uniqueKey, cartData);
  }

  void deleteFromHive(String uniqueKey) {
    _cartBox.delete(uniqueKey);
  }

  List<dynamic> getAllItems() {
    return _cartBox.values.toList();
  }
}
