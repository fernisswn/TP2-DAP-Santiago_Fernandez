import 'package:flutter/material.dart';

import '../logic/product_logic.dart';

class ResultsScreen extends StatelessWidget {
  const ResultsScreen({super.key});

  Widget resultCard(
    String title,
    String name,
    String description,
  ) {
    return Card(
      child: ListTile(
        title: Text(title),
        subtitle: Text(
          '$name\n$description',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Resultados'),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF1565C0),
              Color(0xFF42A5F5),
            ],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: ListView(
            children: [
              resultCard(
                'Más caro',
                mostExpensive!.name,
                mostExpensive!.description,
              ),

              resultCard(
                'Más barato',
                cheapest!.name,
                cheapest!.description,
              ),

              resultCard(
                'Mayor cantidad',
                highestQuantity!.name,
                highestQuantity!.description,
              ),

              resultCard(
                'Menor cantidad',
                lowestQuantity!.name,
                lowestQuantity!.description,
              ),

              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    'Precio promedio: ${averagePrice().toStringAsFixed(2)}',
                    style: const TextStyle(
                      fontSize: 20,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}