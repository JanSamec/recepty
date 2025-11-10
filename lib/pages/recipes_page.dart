import 'dart:convert';
import 'package:flutter/material.dart';
import '../models/recipe.dart';
import 'recipe_detail_page.dart';

class RecipesPage extends StatefulWidget {
  @override
  State<RecipesPage> createState() => _RecipesPageState();
}

class _RecipesPageState extends State<RecipesPage> {
  List<Recipe> _recipes = [];
  String _search = "";

  @override
  void initState() {
    super.initState();
    _loadRecipes();
  }

  Future<void> _loadRecipes() async {
    final data = await DefaultAssetBundle.of(context).loadString("assets/data/recipes.json");
    final jsonData = json.decode(data) as List;
    setState(() {
      _recipes = jsonData.map((e) => Recipe.fromJson(e)).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _recipes.where((r) => r.name.toLowerCase().contains(_search.toLowerCase())).toList();

    return Scaffold(
      appBar: AppBar(title: Text("Recepty")),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(12),
            child: TextField(
              decoration: InputDecoration(labelText: "Hledat..."),
              onChanged: (v) => setState(() => _search = v),
            ),
          ),
          Expanded(
            child: filtered.isEmpty
                ? Center(child: Text("Zkuste upravit vyhledávání"))
                : ListView.builder(
                    itemCount: filtered.length,
                    itemBuilder: (_, i) {
                      final r = filtered[i];
                      return Card(
                        child: ListTile(
                          leading: Image.asset(r.image, width: 60, fit: BoxFit.cover),
                          title: Text(r.name),
                          subtitle: Text("${r.time} min • ${r.servings} porce"),
                          onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => RecipeDetailPage(recipe: r))),
                        ),
                      );
                    },
                  ),
          )
        ],
      ),
    );
  }
}
