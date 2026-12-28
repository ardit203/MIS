import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/meal_detail.dart';
import '../services/api_service.dart';
import '../widgets/ingredient_table.dart';

class RecipeScreen extends StatefulWidget {
  final String? mealId;

  const RecipeScreen({super.key, this.mealId});

  @override
  State<RecipeScreen> createState() => _RecipeScreenState();
}

class _RecipeScreenState extends State<RecipeScreen> {
  final ApiService _api = ApiService();
  late final Future<MealDetail> _meal;

  @override
  void initState() {
    super.initState();
    final id = widget.mealId;
    _meal = id == null ? _api.getRandomMeal() : _api.getMealById(id);
  }

  Future<void> _openVideo(String url) async {
    bool opened = false;
    try {
      opened = await launchUrl(
        Uri.parse(url),
        mode: LaunchMode.externalApplication,
      );
    } catch (_) {
      opened = false;
    }

    if (!opened && mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Could not open the video')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final titleStyle = TextStyle(
      fontSize: 18,
      fontWeight: FontWeight.w600,
      color: Theme.of(context).colorScheme.primary,
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.mealId == null ? 'Random recipe' : 'Recipe'),
      ),
      body: FutureBuilder<MealDetail>(
        future: _meal,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return const Center(child: Text('Could not load the recipe'));
          }
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final meal = snapshot.data!;

          return ListView(
            children: [
              Image.network(
                meal.image,
                height: 300,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                    const SizedBox.shrink(),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      meal.name,
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 24),
                    ),
                    if (meal.youtubeUrl.isNotEmpty) ...[
                      const SizedBox(height: 12),
                      OutlinedButton(
                        onPressed: () => _openVideo(meal.youtubeUrl),
                        child: const Text('YouTube video'),
                      ),
                    ],
                    const SizedBox(height: 20),
                    Text('Ingredients', style: titleStyle),
                    IngredientTable(ingredients: meal.ingredients),
                    const SizedBox(height: 20),
                    Text('Instructions', style: titleStyle),
                    const SizedBox(height: 8),
                    Text(
                      meal.instructions,
                      style: const TextStyle(height: 1.5),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
