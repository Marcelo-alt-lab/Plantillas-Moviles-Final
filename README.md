# Plantillas Móviles — Final (Flutter)

Repositorio de referencia y práctica para el examen final de Aplicaciones para Dispositivos Móviles en Flutter (API REST + Drift SQLite CRUD + SharedPreferences + BLoC).

## Documentos de Referencia
- **[GUIA_FLUTTER.md](GUIA_FLUTTER.md):** Hoja de referencia copy-paste con **8 casos** (Bloque A: Búsqueda Casos 1–4; Bloque B: Catálogo + Detalle + Carrito estilo NetStore Casos 5–8), cada uno con `x.1.1` (2 pantallas), `x.1.2` (con Home) y `x.2` (Con BLoC).
- **[ENUNCIADOS_PRACTICA.md](ENUNCIADOS_PRACTICA.md):** Enunciados de práctica con sus JSON respectivos.

## Casos y Carpetas de Solución

| Caso | Tipo de API / Variante | Carpeta Solución | Estado |
| :--- | :--- | :--- | :--- |
| **Caso 1** | Búsqueda — API Objeto Simple (`Post`: `{id, userId, title, body}`) | [`plantilla/`](plantilla/) | Listo |
| **Caso 2** | Búsqueda — API Lista de Objetos con Imagen (`DrinkyfyApp` / `MealFinderApp`) | [`drinkyfyapp/`](drinkyfyapp/), [`mealfinder/`](mealfinder/) | Listo |
| **Caso 3** | Búsqueda — API Objeto con Arreglo Simple (`RecipeBoxApp` — `ingredients: [...]`) | [`recipeboxapp/`](recipeboxapp/) | Listo |
| **Caso 4 (Sorpresa — BLoC)** | Búsqueda — API Objeto dentro de Objeto (`UserDirectoryApp` — `address`, `company`, 2 vistas + BLoC) | [`userdirectoryapp/`](userdirectoryapp/) | Listo |
| **Caso 5** | Catálogo + Detalle + Carrito — API Objetos Planos (`StoreFlatApp`, 2 vistas sin BLoC) | [`storeflatapp/`](storeflatapp/) | Listo |
| **Caso 6** | Catálogo + Detalle + Carrito — API Lista Envuelta (`DummyShopApp`, 3 vistas con Home) | [`dummyshopapp/`](dummyshopapp/) | Listo |
| **Caso 7 (BLoC)** | Catálogo + Detalle + Carrito — API con Arreglo Simple `tags: [...]` (`TagStoreApp`, con BLoC) | [`tagstoreapp/`](tagstoreapp/) | Listo |
| **Caso 8 (`NetStore` — Sorpresa)** | Catálogo + Detalle + Carrito — API Objeto Anidado `rating` (`fakestoreapi.com/products`) | [`netstore/`](netstore/) | Listo |

## Comandos Rápidos
```bash
flutter pub get
flutter packages pub run build_runner build
flutter clean
```
