import 'package:material_ui/material_ui.dart';

import '../models/category.dart';
import '../services/api_service.dart';
import '../widgets/category_tile.dart';
import '../widgets/search_box.dart';
import 'meals_screen.dart';
import 'recipe_screen.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  final ApiService _api = ApiService();
  late final Future<List<Category>> _categories;
  String _query = '';

  @override
  void initState() {
    super.initState();
    _categories = _api.getCategories();
  }

  void _openRandomRecipe() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const RecipeScreen()),
    );
  }

  void _openCategory(Category category) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => MealsScreen(category: category.name)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Recipes'),
        actions: [
          TextButton(
            onPressed: _openRandomRecipe,
            style: TextButton.styleFrom(foregroundColor: Colors.white),
            child: const Text('Random'),
          ),
        ],
      ),
      body: Column(
        children: [
          SearchBox(
            hint: 'Search categories',
            onChanged: (value) {
              setState(() {
                _query = value.trim().toLowerCase();
              });
            },
          ),
          Expanded(
            child: FutureBuilder<List<Category>>(
              future: _categories,
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  return const Center(child: Text('Could not load categories'));
                }
                if (!snapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }

                final categories = snapshot.data!
                    .where((c) => c.name.toLowerCase().contains(_query))
                    .toList();

                if (categories.isEmpty) {
                  return const Center(child: Text('No categories found'));
                }

                return ListView.builder(
                  itemCount: categories.length,
                  itemBuilder: (context, index) => CategoryTile(
                    category: categories[index],
                    onTap: () => _openCategory(categories[index]),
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
