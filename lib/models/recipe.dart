import 'ingredient.dart';

class Recipe {
  final int id;
  final String name;
  final String category;
  final int time;
  final int servings;
  final String image;
  final List<Ingredient> ingredients;
  final List<String> steps;

  Recipe({
    required this.id,
    required this.name,
    required this.category,
    required this.time,
    required this.servings,
    required this.image,
    required this.ingredients,
    required this.steps,
  });

  factory Recipe.fromJson(Map<String, dynamic> json) {
    return Recipe(
      id: json["id"],
      name: json["name"],
      category: json["category"],
      time: json["time"],
      servings: json["servings"],
      image: json["image"],
      ingredients: (json["ingredients"] as List)
          .map((i) => Ingredient.fromJson(i))
          .toList(),
      steps: List<String>.from(json["steps"]),
    );
  }
}
