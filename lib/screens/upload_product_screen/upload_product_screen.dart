import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:shoes_buyer_app/provider/post_product_provider.dart';
import 'package:shoes_buyer_app/services/apis/local/secure_storage_service.dart';

class AddProductUIScreen extends StatefulWidget {
  const AddProductUIScreen({super.key});

  @override
  State<AddProductUIScreen> createState() =>
      _AddProductUIScreenState();
}

class _AddProductUIScreenState extends State<AddProductUIScreen> {

  final nameController = TextEditingController();
  final brandController = TextEditingController();
  final priceController = TextEditingController();
  final colorController = TextEditingController();

  File? imageFile;

  /// PICK IMAGE
  Future<void> pickImage() async {

    final pickedImage =
    await ImagePicker().pickImage(
      source: ImageSource.gallery,
    );

    if (pickedImage != null) {

      setState(() {

        imageFile = File(pickedImage.path);

      });

    }

  }

  /// UPLOAD PRODUCT
  Future<void> uploadProduct() async {

    if (imageFile == null) {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please select image"),
        ),
      );

      return;

    }

    final provider =
    Provider.of<ProductProvider>(
      context,
      listen: false,
    );

    String? token = await SecureStorageService.instance.getToken();

    if (token == null || token.isEmpty) {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Token not found")),
      );

      return;

    }
    bool success =
    await provider.uploadProduct(

      token: token,

      name: nameController.text,

      brand: brandController.text,

      color: colorController.text,

      price: int.parse(priceController.text),

      imageFile: imageFile!,

    );
    if (kDebugMode) {
      print("TOKEN: $token");
    }
    if (success) {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Product Uploaded Successfully"),
        ),
      );

    } else {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Upload Failed"),
        ),
      );

    }

  }

  Widget buildTextField(

      String label,
      TextEditingController controller,
      {TextInputType keyboardType =
          TextInputType.text}) {

    return Column(

      crossAxisAlignment:
      CrossAxisAlignment.start,

      children: [

        Text(label),

        const SizedBox(height: 5),

        TextField(

          controller: controller,

          keyboardType: keyboardType,

          decoration: const InputDecoration(
            border: OutlineInputBorder(),
          ),

        ),

        const SizedBox(height: 15),

      ],

    );

  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Add Product"),
      ),

      body: Consumer<ProductProvider>(

        builder: (context, provider, child) {

          return SingleChildScrollView(

            padding:
            const EdgeInsets.all(16),

            child: Column(

              children: [

                GestureDetector(

                  onTap: pickImage,

                  child: Container(

                    height: 140,

                    width: double.infinity,

                    decoration:
                    BoxDecoration(
                      border: Border.all(),
                    ),

                    child: imageFile == null
                        ? const Icon(
                      Icons.add_a_photo,
                      size: 50,
                    )
                        : Image.file(
                      imageFile!,
                      fit: BoxFit.cover,
                    ),

                  ),

                ),

                const SizedBox(height: 20),

                buildTextField(
                    "Name",
                    nameController),

                buildTextField(
                    "Brand",
                    brandController),

                buildTextField(
                  "Price",
                  priceController,
                  keyboardType:
                  TextInputType.number,
                ),

                buildTextField(
                    "Color",
                    colorController),

                const SizedBox(height: 20),

                SizedBox(

                  width: double.infinity,

                  height: 50,

                  child: ElevatedButton(

                    onPressed:
                    provider.loading
                        ? null
                        : uploadProduct,

                    child:
                    provider.loading
                        ? const CircularProgressIndicator(
                      color:
                      Colors
                          .white,
                    )
                        : const Text(
                      "Upload Product",
                    ),

                  ),

                ),

              ],

            ),

          );

        },

      ),

    );

  }

}