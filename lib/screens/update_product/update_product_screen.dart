import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:shoes_buyer_app/model/get_all_product_model.dart';
import 'package:shoes_buyer_app/provider/update_poduct_provider.dart';

class UpdateProductScreen extends StatefulWidget {
  final Product product;
  final String token;

  const UpdateProductScreen({
    super.key,
    required this.product,
    required this.token,
  });

  @override
  State<UpdateProductScreen> createState() => _UpdateProductScreenState();
}

class _UpdateProductScreenState extends State<UpdateProductScreen> {
  late TextEditingController nameController;
  late TextEditingController brandController;
  late TextEditingController priceController;

  File? selectedImage;

  @override
  void initState() {
    super.initState();
    // Existing product data se controllers fill kar do
    nameController = TextEditingController(text: widget.product.shoeName);
    brandController = TextEditingController(text: widget.product.shoeBrand);
    priceController =
        TextEditingController(text: widget.product.price?.toString() ?? '');
  }

  @override
  void dispose() {
    nameController.dispose();
    brandController.dispose();
    priceController.dispose();
    super.dispose();
  }

  // ================= PICK IMAGE =================
  Future<void> pickImage() async {
    final picked = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() {
        selectedImage = File(picked.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<UpdateProductProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Update Product")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            children: [
              // ================= NAME =================
              TextField(
                controller: nameController,
                decoration: const InputDecoration(
                  labelText: "Shoe Name",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 15),

              // ================= BRAND =================
              TextField(
                controller: brandController,
                decoration: const InputDecoration(
                  labelText: "Shoe Brand",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 15),

              // ================= PRICE =================
              TextField(
                controller: priceController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Price",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 20),

              // ================= IMAGE PREVIEW =================
              if (selectedImage == null)
                Image.network(
                  widget.product.image ?? "",
                  height: 120,
                  errorBuilder: (_, __, ___) => const Icon(Icons.image),
                ),
              if (selectedImage != null)
                Image.file(selectedImage!, height: 120),
              const SizedBox(height: 15),

              ElevatedButton(
                onPressed: pickImage,
                child: const Text("Select New Image"),
              ),
              const SizedBox(height: 25),

              // ================= UPDATE BUTTON =================
              provider.loader
                  ? const CircularProgressIndicator()
                  : SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () async {
                    // Optional Field Logic
                    String? name = nameController.text.isEmpty
                        ? null
                        : nameController.text;
                    String? brand = brandController.text.isEmpty
                        ? null
                        : brandController.text;
                    int? price = priceController.text.isEmpty
                        ? null
                        : int.tryParse(priceController.text);

                    bool success = await provider.updateProduct(
                      id: widget.product.id!,
                      token: widget.token,
                      shoeName: name,
                      shoeBrand: brand,
                      price: price,
                      imageFile: selectedImage,
                    );

                    if (success) {
                      // Update hone ke baad previous screen refresh
                      Navigator.pop(context, true);
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Update Failed"),
                        ),
                      );
                    }
                  },
                  child: const Text("Update Product"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}