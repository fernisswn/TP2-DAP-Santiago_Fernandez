import 'package:flutter/material.dart';

import '../core/router.dart';
import '../utils/snackbar.dart';
import '../entities/product.dart';
import '../logic/product_logic.dart';

class ProductScreen extends StatefulWidget {
  const ProductScreen({super.key});

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController priceController = TextEditingController();
  final TextEditingController quantityController = TextEditingController();

  void handleAddProduct() {
    String name = nameController.text.trim();
    String description =
        descriptionController.text.trim();
    String priceText = priceController.text.trim();
    String quantityText =
        quantityController.text.trim();

    if (name.isEmpty ||
        description.isEmpty ||
        priceText.isEmpty ||
        quantityText.isEmpty) {
      showErrorSnackBar(
        context,
        'Complete todos los campos',
      );
      return;
    }

    double? price = double.tryParse(priceText);
    int? quantity = int.tryParse(quantityText);

    if (price == null || quantity == null) {
      showErrorSnackBar(
        context,
        'Precio y cantidad deben ser numéricos',
      );
      return;
    }

    if (price <= 0 || quantity <= 0) {
      showErrorSnackBar(
        context,
        'Precio y cantidad deben ser mayores a 0',
      );
      return;
    }

    Product product = Product(
      name: name,
      description: description,
      price: price,
      quantity: quantity,
    );

    addProduct(product);

    showSuccessSnackBar(
      context,
      'Producto cargado correctamente',
    );

    nameController.clear();
    descriptionController.clear();
    priceController.clear();
    quantityController.clear();

    setState(() {});
  }

  void handleCalculate() {
    if (!hasProducts()) {
      showErrorSnackBar(
        context,
        'Debe cargar al menos un producto',
      );
      return;
    }

    Navigator.pushNamed(
      context,
      AppRouter.results,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Productos'),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF1565C0),
              Color(0xFF42A5F5),
            ],
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            child: Card(
              margin: const EdgeInsets.all(24),
              elevation: 8,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      'Carga de Productos',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 20),

                    TextField(
                      controller: nameController,
                      decoration: const InputDecoration(
                        labelText: 'Nombre',
                        border: OutlineInputBorder(),
                      ),
                    ),

                    const SizedBox(height: 12),

                    TextField(
                      controller:
                          descriptionController,
                      decoration: const InputDecoration(
                        labelText: 'Descripción',
                        border: OutlineInputBorder(),
                      ),
                    ),

                    const SizedBox(height: 12),

                    TextField(
                      controller: priceController,
                      keyboardType:
                          const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      decoration: const InputDecoration(
                        labelText: 'Precio',
                        border: OutlineInputBorder(),
                      ),
                    ),

                    const SizedBox(height: 12),

                    TextField(
                      controller: quantityController,
                      keyboardType:
                          TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'Cantidad',
                        border: OutlineInputBorder(),
                      ),
                    ),

                    const SizedBox(height: 20),

                    ElevatedButton(
                      onPressed: handleAddProduct,
                      child: const Text(
                        'Ingresar producto',
                      ),
                    ),

                    const SizedBox(height: 10),

                    ElevatedButton(
                      onPressed: handleCalculate,
                      child: const Text(
                        'Calcular',
                      ),
                    ),

                    const SizedBox(height: 20),

                    Text(
                      'Productos cargados: $productCount',
                      style: const TextStyle(
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}