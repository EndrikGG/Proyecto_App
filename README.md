# 🎬 CineApp - Catálogo de Películas

## Descripción

CineApp es una aplicación móvil desarrollada con Flutter que permite consultar un catálogo de películas utilizando la API pública de The Movie Database (TMDB).

La aplicación permite explorar películas populares, consultar películas en cartelera, visualizar las mejor valoradas, buscar películas por nombre y guardar películas favoritas.

Su interfaz utiliza un diseño oscuro inspirado en las plataformas modernas de entretenimiento digital.

## Características principales

- Visualización de películas populares mediante un carrusel.
- Sección de películas en cartelera.
- Sección de películas mejor valoradas.
- Consulta de detalles de cada película.
- Visualización de pósteres, sinopsis, calificación y fecha de estreno.
- Buscador de películas por nombre.
- Sistema para agregar y eliminar películas favoritas.
- Almacenamiento local de películas favoritas.
- Navegación entre diferentes pantallas.
- Indicadores de carga y manejo de errores.

## Tecnologías utilizadas

| Tecnología        | Función                               |
| ----------------- | ------------------------------------- |
| Flutter           | Desarrollo de la aplicación móvil     |
| Dart              | Lenguaje de programación              |
| TMDB API          | Obtención de información de películas |
| Provider          | Manejo del estado                     |
| SharedPreferences | Almacenamiento local de favoritos     |
| HTTP              | Consumo de servicios web              |
| Android Studio    | Desarrollo y emulación                |

## API utilizada

El proyecto utiliza The Movie Database (TMDB), una API que proporciona información sobre películas y contenido audiovisual.

Documentación oficial:

https://developer.themoviedb.org/docs/getting-started

Para utilizar la aplicación es necesario contar con un token de acceso de TMDB.

## Instalación

1. Descargar o clonar el proyecto.
2. Abrir la carpeta del proyecto en Visual Studio Code o Android Studio.
3. Ejecutar el siguiente comando:

```bash
flutter pub get
```

4. Configurar el token de acceso de TMDB en el servicio correspondiente.
5. Iniciar un emulador Android o conectar un dispositivo físico.
6. Ejecutar la aplicación:

```bash
flutter run
```

## Estructura del proyecto

```text
lib/
├── config/
│   └── theme/
├── domain/
│   └── entities/
├── infrastructure/
│   ├── models/
│   └── services/
├── presentation/
│   ├── providers/
│   ├── screens/
│   └── widgets/
└── main.dart
```

### Organización

- **config:** configuración del tema visual.
- **domain:** entidades principales de la aplicación.
- **infrastructure:** modelos y servicios para consumir la API.
- **presentation/providers:** administración del estado.
- **presentation/screens:** pantallas principales.
- **presentation/widgets:** componentes reutilizables.
- **main.dart:** punto de entrada de la aplicación.

## Funcionamiento

### Pantalla principal

Muestra películas populares en un carrusel y diferentes secciones horizontales para explorar películas en cartelera y mejor valoradas.

### Detalles de películas

Permite consultar información de una película seleccionada, incluyendo su póster, título, calificación, fecha de estreno y sinopsis.

### Buscador

Permite buscar películas mediante su nombre y visualizar los resultados obtenidos desde TMDB.

### Favoritos

Permite guardar películas en una lista personal y eliminarlas cuando sea necesario. Los datos se conservan mediante SharedPreferences.

## Manejo del estado

Se utiliza Provider para administrar la información de las películas, los resultados de búsqueda y la lista de favoritos.

Esto permite actualizar la interfaz cuando cambian los datos de la aplicación.

## Autor

Desarrollado como proyecto académico para la asignatura de desarrollo de aplicaciones móviles.

## Créditos

La información y los pósteres de las películas son proporcionados por The Movie Database (TMDB).

Este producto utiliza la API de TMDB, pero no está respaldado ni certificado por TMDB.
