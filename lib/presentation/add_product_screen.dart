import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart'; // NEW RIVERPOD CODE
import '../domain/product_model.dart'; // Import our Product blueprint
import '../data/api_service.dart'; // Import our upgraded Brain

// NEW RIVERPOD CODE: Changed to ConsumerStatefulWidget
class AddProductScreen extends ConsumerStatefulWidget {
  const AddProductScreen({super.key});

  @override
  ConsumerState<AddProductScreen> createState() => _AddProductScreenState();
}

class _AddProductScreenState extends ConsumerState<AddProductScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _priceController = TextEditingController();
  final _descController = TextEditingController();
  final _imageController = TextEditingController();

  @override
  void dispose() {
    _titleController.dispose();
    _priceController.dispose();
    _descController.dispose();
    _imageController.dispose();
    super.dispose();
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      
      // 1. We pack all the user's text into a real Product object!
      final newlyCreatedProduct = Product(
        id: DateTime.now().millisecondsSinceEpoch, // Generates a random unique ID number
        title: _titleController.text,
        price: double.parse(_priceController.text), // Converts the text to a decimal number
        description: _descController.text,
        image: _imageController.text,
      );

      // 2. We send it to our upgraded Riverpod Brain!
      ref.read(productsProvider.notifier).addProductLocal(newlyCreatedProduct);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Product Added Successfully! ✅'), 
          backgroundColor: Colors.green,
        ),
      );

      // Go back to the dashboard
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin: Add Product', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.deepPurple, 
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(labelText: 'Product Title', border: OutlineInputBorder(), prefixIcon: Icon(Icons.title)),
                validator: (value) => value!.isEmpty ? 'Please enter a title' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _priceController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Price (\$)', border: OutlineInputBorder(), prefixIcon: Icon(Icons.attach_money)),
                validator: (value) {
                  if (value == null || value.isEmpty) return 'Please enter a price';
                  if (double.tryParse(value) == null) return 'Please enter a valid number';
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _descController,
                maxLines: 3,
                decoration: const InputDecoration(labelText: 'Description', border: OutlineInputBorder()),
                validator: (value) => value!.isEmpty ? 'Please enter a description' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _imageController,
                decoration: const InputDecoration(labelText: 'Image URL (http://...)', border: OutlineInputBorder(), prefixIcon: Icon(Icons.image)),
                validator: (value) => value!.isEmpty ? 'Please enter an image link' : null,
              ),
              const SizedBox(height: 32),
              SizedBox(
                height: 55,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.deepPurple, foregroundColor: Colors.white),
                  onPressed: _submitForm, // Triggers our new Riverpod submission!
                  child: const Text('Save Product', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}