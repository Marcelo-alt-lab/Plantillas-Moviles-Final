class Recipe {
  final int id;
  final String name;
  final String cuisine;
  final String difficulty;
  final String image;
  final List<String> ingredients;

  Recipe({
    required this.id,
    required this.name,
    required this.cuisine,
    required this.difficulty,
    required this.image,
    required this.ingredients,

  });

  factory Recipe.fromJson(Map<String, dynamic> json) {
    return Recipe(
        id: json['id'] ?? 0,
        name: json['name'] ?? '',
        cuisine: json['cuisine'] ?? '',
        difficulty: json['difficulty'] ?? '',
        image: json['image'] ?? '',
        ingredients: List<String>.from(json['ingredients'] ?? [])
    );
  }


}
