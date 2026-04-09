import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../domain/product_model.dart';

// 1. We upgrade to an AsyncNotifier. This acts as both a fetcher AND a storage brain!
class ProductsNotifier extends AsyncNotifier<List<Product>> {
  
  // This 'build' function runs automatically when the app starts
  @override
  Future<List<Product>> build() async {
    final url = Uri.parse('https://fakestoreapi.com/products');
    final response = await http.get(url);
    
    if (response.statusCode == 200) {
      List<dynamic> rawData = jsonDecode(response.body);
      return rawData.map((json) => Product.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load products from the internet');
    }
  }

  // 2. THE MAGIC FUNCTION: This allows us to inject a local product!
  void addProductLocal(Product newProduct) {
    // Get whatever products we currently have loaded from the internet
    final currentProducts = state.value ?? [];
    
    // Update the state! We put 'newProduct' first so it shows up at the top of the Home Screen!
    state = AsyncData([newProduct, ...currentProducts]);
  }
}

// 3. The new Bridge to talk to our upgraded Brain
final productsProvider = AsyncNotifierProvider<ProductsNotifier, List<Product>>(() {
  return ProductsNotifier();
});