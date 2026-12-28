import 'package:material_ui/material_ui.dart';

import '../models/ingredient.dart';

class IngredientTable extends StatelessWidget {
  final List<Ingredient> ingredients;

  const IngredientTable({super.key, required this.ingredients});

  @override
  Widget build(BuildContext context) {
    return Table(
      border: TableBorder(
        horizontalInside: BorderSide(color: Colors.grey[300]!),
      ),
      children: [
        for (final ingredient in ingredients)
          TableRow(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Text(ingredient.name),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Text(ingredient.measure, textAlign: TextAlign.right),
              ),
            ],
          ),
      ],
    );
  }
}
