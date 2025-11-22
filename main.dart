
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;

class Recipe {
  final int id;
  final String title;
  final String description;
  final int calories;

  Recipe({
    required this.id,
    required this.title,
    required this.description,
    required this.calories,
  });

  factory Recipe.fromJson(Map<String, dynamic> json) {
    return Recipe(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      calories: json['calories'],
    );
  }
}

Future<List<Recipe>> loadRecipes() async {
  final jsonStr = await rootBundle.loadString('assets/recipes.json');
  final data = json.decode(jsonStr) as List;
  return data.map((e) => Recipe.fromJson(e)).toList();
}

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: RecipeListPage(),
    );
  }
}

class RecipeListPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Recipes")),
      body: FutureBuilder<List<Recipe>>(
        future: loadRecipes(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
          final recipes = snapshot.data!;
          return ListView.builder(
            itemCount: recipes.length,
            itemBuilder: (context, index) {
              final r = recipes[index];
              return ListTile(
                title: Text(r.title),
                subtitle: Text(r.description),
                trailing: Text("${r.calories} cal"),
              );
            },
          );
        },
      ),
    );
  }
}
