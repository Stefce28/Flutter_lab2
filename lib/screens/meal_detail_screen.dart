import 'package:flutter/material.dart';
import '../models/meal_detail.dart';

class MealDetailScreen extends StatelessWidget {
  final MealDetail meal;

  MealDetailScreen({required this.meal});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(meal.name)),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(meal.image),
            SizedBox(height: 16),
            Text("Ingredients", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            ...meal.ingredients.map((i) => Text("• $i")),
            SizedBox(height: 16),
            Text("Instructions", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            Text(meal.instructions),
            SizedBox(height: 16),
            if (meal.youtube != null && meal.youtube!.isNotEmpty)
              ElevatedButton(
                child: Text("Watch on YouTube"),
                onPressed: () {},
              )
          ],
        ),
      ),
    );
  }
}
