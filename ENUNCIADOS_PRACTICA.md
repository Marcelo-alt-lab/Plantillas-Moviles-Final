# Enunciados de Práctica (4 Casos de API)

Ejercicios estilo examen final (110 min cada uno) para practicar los 4 patrones de API cubiertos en [GUIA_FLUTTER.md](GUIA_FLUTTER.md).

---

## Enunciado 1 — API Objeto Simple (`TaskTrackerApp`)

**Objetivo:** Desarrollar una app en Flutter que consulte tareas por ID, permita guardarlas en SQLite (Drift), editar su estado/título, eliminarlas y llevar el conteo total en `SharedPreferences`.

**Endpoint real (activo):**
`https://jsonplaceholder.typicode.com/todos/{id}` (ej: `https://jsonplaceholder.typicode.com/todos/1`)

**JSON de respuesta:**
```json
{
  "userId": 1,
  "id": 1,
  "title": "delectus aut autem",
  "completed": false
}
```

**Requerimientos:**
1. **Vista simple (2 pantallas)** con navegación por botón (o `BottomNavigationBar`):
   - **Pantalla 1 (`QueryTodo`):** `TextField` para ingresar ID, botón **Buscar**, mostrar `id`, `userId`, `title` y `completed`, botón **Grabar** (guarda en SQLite y actualiza el contador en `SharedPreferences`) y botón **Ver Guardados**.
   - **Pantalla 2 (`ListTodo`):** muestra los registros guardados en SQLite, el contador leído de `SharedPreferences` en el `AppBar`, botón **Editar** (modal para cambiar `title`) y botón **Eliminar** (borra y actualiza `SharedPreferences`).
2. **Reto extra (1.2):** Reimplementar la consulta de `QueryTodo` usando **Patrón BLoC**.

---

## Enunciado 2 — API Lista de Objetos con Imagen (`DrinkyfyApp` / `MealFinderApp`)

**Objetivo:** Desarrollar una app de 3 pantallas para buscar recetas de comida por nombre desde una API que devuelve una lista de objetos con imagen, guardarlas como favoritas en SQLite y gestionar el contador en `SharedPreferences`.

**Endpoint real (activo):**
`https://www.themealdb.com/api/json/v1/1/search.php?s={nombre}` (ej: `https://www.themealdb.com/api/json/v1/1/search.php?s=chicken`)

**JSON de respuesta:**
```json
{
  "meals": [
    {
      "idMeal": "52795",
      "strMeal": "Chicken Handi",
      "strCategory": "Chicken",
      "strArea": "Indian",
      "strMealThumb": "https://www.themealdb.com/images/media/meals/wyxwsp1486979827.jpg"
    }
  ]
}
```

**Requerimientos:**
1. **Pantalla `HomeView`:** imagen de branding + `BottomNavigationBar` (o 2 botones) hacia **Search Meals** y **Favorite Meals**.
2. **Pantalla `SearchMeals`:** `TextField` + botón **Buscar** → lista de resultados mostrando imagen (`strMealThumb`), `strMeal`, `strCategory`, `strArea` y un ícono para guardar en SQLite + actualizar `SharedPreferences`.
3. **Pantalla `FavoriteMeals`:** muestra los favoritos en `Card` con su imagen, opción de **Editar** categoría, opción de **Eliminar** y el total de `SharedPreferences` al final de la lista.
4. **Reto extra (2.2):** Conectar `SearchMeals` con **Patrón BLoC** (`MealLoaded(List<Meal> meals)`).

---

## Enunciado 3 — API Objeto con Arreglo Simple (`RecipeBoxApp`)

**Objetivo:** Desarrollar una app que consulte una receta por ID desde una API cuyo JSON devuelve un objeto con un arreglo simple de strings (`ingredients`), muestre cada ingrediente del arreglo en pantalla y los guarde en SQLite unidos como texto (`join(', ')`).

**Endpoint real (activo — IDs del 1 al 50):**
`https://dummyjson.com/recipes/{id}` (ej: `https://dummyjson.com/recipes/1`, `/2`, `/3`, ...)

**JSON de respuesta real:**
```json
{
  "id": 1,
  "name": "Classic Margherita Pizza",
  "cuisine": "Italian",
  "difficulty": "Easy",
  "image": "https://cdn.dummyjson.com/recipe-images/1.webp",
  "ingredients": [
    "Pizza dough",
    "Tomato sauce",
    "Fresh mozzarella cheese",
    "Fresh basil leaves",
    "Olive oil",
    "Salt and pepper to taste"
  ],
  "tags": [
    "Pizza",
    "Italian"
  ]
}
```

**Requerimientos:**
1. **Pantalla `QueryRecipe`:** `TextField` para ingresar ID (1–50), botón **Consultar**, mostrar `name`, `cuisine`, `difficulty`, la imagen (`image`) y listar cada elemento del arreglo `ingredients`. Botón **Grabar** que guarda `ingredients.join(', ')` en SQLite y actualiza el contador en `SharedPreferences`.
2. **Pantalla `ListRecipe`:** listar las recetas guardadas mostrando sus ingredientes, permitir **Editar** los ingredientes mediante `AlertDialog`, **Eliminar** y mostrar el contador de `SharedPreferences`.
3. **Reto extra (3.2):** Agregar `HomeView` con 2 botones (o `BottomNavigationBar`) y/o aplicar **Patrón BLoC**.

---

## Enunciado 4 (Sorpresa) — API Objeto dentro de Objeto (`UserDirectoryApp`)

**Objetivo:** Desarrollar una app que consuma un usuario cuyo JSON tiene objetos anidados (`address` y `company`), muestre sus datos internos en pantalla y los guarde aplanados en una tabla SQLite con Drift.

**Endpoint real (activo):**
`https://jsonplaceholder.typicode.com/users/{id}` (ej: `https://jsonplaceholder.typicode.com/users/1`)

**JSON de respuesta:**
```json
{
  "id": 1,
  "name": "Leanne Graham",
  "username": "Bret",
  "email": "Sincere@april.biz",
  "address": {
    "street": "Kulas Light",
    "suite": "Apt. 556",
    "city": "Gwenborough",
    "zipcode": "92998-3874"
  },
  "company": {
    "name": "Romaguera-Crona"
  }
}
```

**Requerimientos:**
1. **Modelo:** crear `Address` (con `street`, `city`) y `User` (con `id`, `name`, `email`, `address`).
2. **Pantalla `QueryUser`:** `TextField` para ID (1–10), botón **Consultar**, mostrar `name`, `email`, `address.street`, `address.city`, botón **Grabar** (guarda en Drift aplanando `street` y `city` + actualiza `SharedPreferences`).
3. **Pantalla `ListUser`:** lista de usuarios guardados con su dirección completa, botón **Editar** ciudad (modal), botón **Eliminar** y total de `SharedPreferences`.
4. **Reto extra (4.2):** Implementar `HomeView` (3 pantallas) + **Patrón BLoC** para la consulta.

---

## Enunciado 5 — Catálogo + Detalle + Carrito (Objetos Planos, 2 vistas sin BLoC — `StoreFlatApp`)

**Objetivo:** Desarrollar una tienda de electrónicos que cargue el catálogo directo desde una API que devuelve una lista directa de objetos planos `[ {...} ]`, permita ver el detalle de cada producto, agregarlo al carrito (incrementando `quantity` si ya existe), eliminar del carrito y mostrar el **total a pagar**.

**Endpoint real (activo):**
`https://fakestoreapi.com/products/category/electronics`

**JSON de respuesta real:**
```json
[
  {
    "id": 9,
    "title": "WD 2TB Elements Portable External Hard Drive - USB 3.0",
    "price": 64,
    "description": "USB 3.0 and USB 2.0 Compatibility Fast data transfers...",
    "category": "electronics",
    "image": "https://fakestoreapi.com/img/61IBBVJvSDL._AC_SY879_t.png"
  }
]
```

**Requerimientos:**
1. **2 pestañas (`MainTabs`) sin BLoC:** `BottomNavigationBar` con **Productos** y **Carrito**.
2. **Catálogo (`CatalogView`):** muestra imagen, título y precio; al tocar abre `DetailView`.
3. **Detalle (`DetailView`):** muestra imagen, título, precio, categoría, descripción y botón **Agregar al carrito** (incrementa `quantity` en Drift si ya existe).
4. **Carrito (`CartView`):** muestra imagen, título, precio, cantidad, botón eliminar y **Total a pagar** al final.

---

## Enunciado 6 — Catálogo + Detalle + Carrito (Lista Envuelta, 3 vistas con Home — `DummyShopApp`)

**Objetivo:** Desarrollar una tienda con pantalla inicial `HomeView` (3 vistas) que consuma una API cuya lista viene envuelta dentro de la clave `"products"`, muestre catálogo, detalle y carrito persistido en Drift con **total a pagar**.

**Endpoint real (activo):**
`https://dummyjson.com/products`

**JSON de respuesta real:**
```json
{
  "products": [
    {
      "id": 1,
      "title": "Essence Mascara Lash Princess",
      "price": 9.99,
      "description": "The Essence Mascara Lash Princess is a popular mascara...",
      "category": "beauty",
      "thumbnail": "https://cdn.dummyjson.com/product-images/beauty/essence-mascara-lash-princess/thumbnail.webp"
    }
  ]
}
```

**Requerimientos:**
1. **3 vistas (`HomeView`):** imagen de branding + botones y `BottomNavigationBar` hacia **Home**, **Productos** y **Carrito**.
2. **Catálogo (`CatalogView`):** parsea `decoded['products']`, muestra `thumbnail`, `title` y `price`, y al tocar abre `DetailView`.
3. **Detalle (`DetailView`) y Carrito (`CartView`):** agregar/incrementar en Drift, sincronizar `SharedPreferences`, eliminar y mostrar **Total a pagar**.

---

## Enunciado 7 — Catálogo + Detalle + Carrito con Arreglo Simple y BLoC (`TagStoreApp`)

**Objetivo:** Desarrollar una tienda usando **Patrón BLoC** que consuma productos con un arreglo simple de etiquetas (`tags: List<String>`), muestre las etiquetas en la pantalla de detalle y las guarde en el carrito de Drift como texto unido (`tags.join(', ')`).

**Endpoint real (activo):**
`https://dummyjson.com/products`

**JSON de respuesta real:**
```json
{
  "products": [
    {
      "id": 1,
      "title": "Essence Mascara Lash Princess",
      "price": 9.99,
      "description": "The Essence Mascara Lash Princess is a popular mascara...",
      "category": "beauty",
      "thumbnail": "https://cdn.dummyjson.com/product-images/beauty/essence-mascara-lash-princess/thumbnail.webp",
      "tags": ["beauty", "mascara"]
    }
  ]
}
```

**Requerimientos:**
1. **Patrón BLoC obligatorio:** `ProductBloc` (`LoadProductsEvent`, `ProductLoading`, `ProductLoaded(List<Product>)`, `ProductError`) conectado con `BlocProvider` en `main.dart` y `BlocBuilder` en `CatalogView`.
2. **Detalle (`DetailView`):** muestra imagen, título, precio, categoría, cada tag de `product.tags` y botón **Agregar al carrito** (guarda `tags.join(', ')` en Drift e incrementa `quantity` si ya existe).
3. **Carrito (`CartView`):** muestra imagen, título, `tags`, precio, cantidad, botón eliminar y **Total a pagar**.

---

## Enunciado 8 — Catálogo + Detalle + Carrito con Objeto Anidado (`NetStore` — Caso 8)

**Objetivo:** Desarrollar una aplicación de comercio electrónico (`NetStore`) que muestre un catálogo de productos directo desde el API (sin buscador), permita ver el detalle de cada producto incluyendo su `rating` anidado, agregarlo a un carrito persistido en SQLite/Drift (incrementando la cantidad si ya existe), eliminar productos y mostrar el **total a pagar** al final del carrito.

**Endpoint real (activo):**
`https://fakestoreapi.com/products`

**JSON de respuesta real:**
```json
[
  {
    "id": 1,
    "title": "Fjallraven - Foldsack No. 1 Backpack, Fits 15 Laptops",
    "price": 109.95,
    "description": "Your perfect pack for everyday use...",
    "category": "men's clothing",
    "image": "https://fakestoreapi.com/img/81fPKd-2AYL._AC_SL1500_t.png",
    "rating": {
      "rate": 3.9,
      "count": 120
    }
  }
]
```

**Requerimientos:**
1. **Vista inicial (`MainTabs`):** `BottomNavigationBar` con 2 pestañas: **Productos** y **Carrito** (opcional: `HomeView` de 3 vistas).
2. **Productos (`Catalogo`):** carga todos los productos del API mostrando imagen, título y precio. Al tocar un producto navega a `Detalle`.
3. **Detalle (`Detalle`):** muestra imagen, nombre, precio, descripción, categoría y rating (`rate` y `count`), más botón **Agregar al carrito** (si ya existe en SQLite, incrementa la cantidad).
4. **Carrito (`Carrito`):** muestra imagen, nombre, precio, cantidad, botón **Eliminar** y al final el **Total a pagar** (`sum(price * count)`).
5. **Persistencia:** Drift / SQLite + `SharedPreferences`.
