class Meal {
  final String idMeal;
  final String strMeal;
  final String strCategory;
  final String strArea;
  final String strMealThumb;

  Meal({
    required this.idMeal,
    required this.strMeal,
    required this.strCategory,
    required this.strArea,
    required this.strMealThumb,

  });

  factory Meal.fromJson(Map<String, dynamic> json){
    return Meal(
        idMeal: json['idMeal'] ?? '',
        strMeal: json['strMeal']?? '',
        strCategory: json['strCategory']?? '',
        strArea: json['strArea']?? '',
        strMealThumb: json['strMealThumb']?? '');
  }
}
