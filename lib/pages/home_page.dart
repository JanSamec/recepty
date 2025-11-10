import 'package:flutter/material.dart';
import 'recipes_page.dart';
import 'shopping_list_page.dart';

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Recepty & Nákup")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              child: Text("Recepty"),
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => RecipesPage())),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              child: Text("Nákupní seznam"),
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ShoppingListPage())),
            )
          ],
        ),
      ),
    );
  }
}
