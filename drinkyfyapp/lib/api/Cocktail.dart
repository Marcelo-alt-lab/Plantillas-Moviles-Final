class Cocktail {
  final int idDrink;
  final String strDrink;
  final String strCategory;
  final String strAlcoholic;
  final String strDrinkThumb;
  final String strInstructionsES;
  final String dateModified;

  Cocktail({
    required this.idDrink,
    required this.strDrink,
    required this.strCategory,
    required this.strAlcoholic,
    required this.strDrinkThumb,
    required this.strInstructionsES,
    required this.dateModified,
  });

  factory Cocktail.fromJson(Map<String, dynamic> json) {
    return Cocktail(
      idDrink: int.tryParse(json['idDrink'].toString()) ?? 0,
      strDrink: json['strDrink'] ?? '',
      strCategory: json['strCategory'] ?? '',
      strAlcoholic: json['strAlcoholic'] ?? '',
      strDrinkThumb: json['strDrinkThumb'] ?? '',
      strInstructionsES:
          json['strInstructionsES'] ?? json['strInstructions'] ?? '',
      dateModified: json['dateModified'] ?? '',
    );
  }
}
