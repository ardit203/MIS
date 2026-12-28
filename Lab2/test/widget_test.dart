import 'package:flutter_test/flutter_test.dart';
import 'package:lab_2/models/meal_detail.dart';

void main() {
  test('MealDetail skips empty ingredients', () {
    final meal = MealDetail.fromJson({
      'idMeal': '1',
      'strMeal': 'Soup',
      'strIngredient1': 'Salt',
      'strMeasure1': '1 tsp',
      'strIngredient2': '',
      'strIngredient3': null,
    });

    expect(meal.ingredients.length, 1);
    expect(meal.ingredients.first.name, 'Salt');
    expect(meal.ingredients.first.measure, '1 tsp');
    expect(meal.youtubeUrl, '');
  });
}
