import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/recipe.dart';
import '../models/ingredient.dart';
import '../providers/shopping_list_provider.dart';

class RecipeDetailPage extends StatefulWidget {
  final Recipe recipe;
  RecipeDetailPage({required this.recipe});

  @override
  State<RecipeDetailPage> createState() => _RecipeDetailPageState();
}

class _RecipeDetailPageState extends State<RecipeDetailPage> {
  late int servings;

  @override
  void initState() {
    servings = widget.recipe.servings;
    super.initState();
  }

  List<Ingredient> _scaledIngredients() {
    return widget.recipe.ingredients
        .map((i) => i.copyWithAmount(i.amount * servings / widget.recipe.servings))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final ingredients = _scaledIngredients();

    return Scaffold(
      appBar: AppBar(title: Text(widget.recipe.name)),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        onPressed: () {
          context.read<ShoppingListProvider>().addIngredients(ingredients);
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Ingredience přidány do seznamu")));
        },
      ),
      body: ListView(
        children: [
          Hero(tag: widget.recipe.id, child: Image.asset(widget.recipe.image)),
          Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(widget.recipe.name, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                Text("${widget.recipe.category} • ${widget.recipe.time} min"),
                Row(
                  children: [
                    Text("Porce: "),
                    IconButton(icon: Icon(Icons.remove), onPressed: () => setState(() => servings = (servings - 1).clamp(1, 99))),
                    Text("$servings"),
                    IconButton(icon: Icon(Icons.add), onPressed: () => setState(() => servings++)),
                  ],
                ),
                SizedBox(height: 16),
                Text("Ingredience:", style: TextStyle(fontWeight: FontWeight.bold)),
                ...ingredients.map((i) => Text("${i.name}: ${i.amount.toStringAsFixed(1)} ${i.unit}")),
                SizedBox(height: 16),
                Text("Postup:", style: TextStyle(fontWeight: FontWeight.bold)),
                ...widget.recipe.steps.asMap().entries.map((e) => Text("${e.key + 1}. ${e.value}")),
              ],
            ),
          )
        ],
      ),
    );
  }
}
