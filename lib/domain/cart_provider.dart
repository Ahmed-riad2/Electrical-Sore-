import 'package:flutter_riverpod/flutter_riverpod.dart';

// 1. The Notifier: This is our modern "Brain"
class CartNotifier extends Notifier<List<String>> {
  
  // In the new Riverpod, we use a build() method to set the starting cart
  @override
  List<String> build() {
    return []; // We start with an empty list []
  }

  // This function allows screens to add items to our cart
  void addToCart(String productName) {
    // We create a brand new list with the old items PLUS the new item.
    state = [...state, productName]; 
  }
}

// 2. The Provider: The "Bridge" that lets our screens talk to the Brain.
// Notice it is now called NotifierProvider!
final cartProvider = NotifierProvider<CartNotifier, List<String>>(() {
  return CartNotifier();
});