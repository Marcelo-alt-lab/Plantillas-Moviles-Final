# Plantillas Móviles — Final (Flutter)

Repositorio de referencia y práctica para el examen final de Aplicaciones para Dispositivos Móviles en Flutter (API REST + Drift SQLite CRUD + SharedPreferences + BLoC).

## Documentos de Referencia
- **[GUIA_FLUTTER.md](GUIA_FLUTTER.md):** Hoja de referencia copy-paste organizada por tipo de API (Sin BLoC y Con BLoC, 2 pantallas y 3 pantallas con Home).
- **[ENUNCIADOS_PRACTICA.md](ENUNCIADOS_PRACTICA.md):** 4 enunciados de práctica con sus JSON respectivos.

## Casos y Carpetas de Solución

| Caso | Tipo de API | Carpeta Solución | Estado |
| :--- | :--- | :--- | :--- |
| **Caso 1** | API Objeto Simple (`Post`: `{id, userId, title, body}`) | [`plantilla/`](plantilla/) | Listo |
| **Caso 2** | API Lista de Objetos con Imagen (`DrinkyfyApp` / `MealFinderApp`) | [`drinkyfyapp/`](drinkyfyapp/), [`mealfinder/`](mealfinder/) | Listo |
| **Caso 3** | API Objeto con Arreglo Simple (`RecipeBoxApp` — `ingredients: [...]`) | [`recipeboxapp/`](recipeboxapp/) | Listo |
| **Caso 4 (Sorpresa)** | API Objeto dentro de Objeto (`address: {street, city}`) | *(Pendiente)* | Por practicar |

## Comandos Rápidos
```bash
flutter pub get
flutter packages pub run build_runner build
flutter clean
```
