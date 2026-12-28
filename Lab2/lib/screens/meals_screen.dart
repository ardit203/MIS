import 'package:material_ui/material_ui.dart';

import '../models/meal.dart';
import '../services/api_service.dart';
import '../widgets/meal_tile.dart';
import '../widgets/search_box.dart';
import 'recipe_screen.dart';

class MealsScreen extends StatefulWidget {
  final String category;

  const MealsScreen({super.key, required this.category});

  @override
  State<MealsScreen> createState() => _MealsScreenState();
}

class _MealsScreenState extends State<MealsScreen> {
  final ApiService _api = ApiService();
  late final Future<List<Meal>> _allMeals;
  late Future<List<Meal>> _meals;

  @override
  void initState() {
    super.initState();
    _allMeals = _api.getMealsByCategory(widget.category);
    _meals = _allMeals;
  }

  void _search(String value) {
    final query = value.trim();
    setState(() {
      _meals = query.isEmpty
          ? _allMeals
          : _api.searchMeals(query, widget.category);
    });
  }

  void _openMeal(Meal meal) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => RecipeScreen(mealId: meal.id)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.category)),
      body: Column(
        children: [
          SearchBox(hint: 'Search dishes', onChanged: _search),
          Expanded(
            child: FutureBuilder<List<Meal>>(
              future: _meals,
              builder: (context, snapshot) {
                if (snapshot.connectionState != ConnectionState.done) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (snapshot.hasError) {
                  return const Center(child: Text('Could not load dishes'));
                }

                final meals = snapshot.data!;

                if (meals.isEmpty) {
                  return const Center(child: Text('No dishes found'));
                }

                return GridView.builder(
                  gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                    maxCrossAxisExtent: 240,
                    crossAxisSpacing: 2,
                    mainAxisSpacing: 2,
                  ),
                  itemCount: meals.length,
                  itemBuilder: (context, index) => MealTile(
                    meal: meals[index],
                    onTap: () => _openMeal(meals[index]),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
