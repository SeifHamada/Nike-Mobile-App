import 'package:flutter/foundation.dart';
import 'package:flutter_application_1/models/shoe.dart';

class Cart extends ChangeNotifier {
  List<Shoe> shoeShop = [
    Shoe(
      name: 'Zoom Freak',
      price: '236',
      description:
          'lightweight, high-performance basketball shoes engineered for explosive speed.',
      imagePath: 'lib/images/ZoomFreak.png',
    ),
    Shoe(
      name: 'Air Jordans',
      price: '220',
      description:
          'groundbreaking Nike Air cushioning, these shoes revolutionized sneaker culture.',
      imagePath: 'lib/images/AirJordan.png',
    ),
    Shoe(
      name: 'Kd Treys',
      price: '240',
      description:
          'a budget-friendly signature basketball shoe designed for versatility.',
      imagePath: 'lib/images/KDTREY.png',
    ),
    Shoe(
      name: 'Kyrie 6',
      price: '190',
      description:
          'The Nike Kyrie 6 is a high-performance, mid-top basketball shoe.',
      imagePath: 'lib/images/Kyrie.png',
    ),
  ];

  List<Shoe> userCart = [];

  List<Shoe> getShoeList() {
    return shoeShop;
  }

  List<Shoe> getUserCart() {
    return userCart;
  }

  void addItemToCart(Shoe shoe) {
    userCart.add(shoe);
    notifyListeners();
  }

  void removeItemFromCart(Shoe shoe) {
    userCart.remove(shoe);
    notifyListeners();
  }
}
