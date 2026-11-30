# TokTik

Aplicación móvil desarrollada con Flutter, pensada como punto de partida para explorar una experiencia de videos cortos en formato vertical.

> **Estado:** el proyecto está en desarrollo. La pantalla conectada actualmente en `main.dart` es una vista inicial de prueba; las pantallas y componentes de descubrimiento todavía no están integrados como flujo completo.

## Requisitos

- Flutter SDK instalado.
- Dart SDK compatible con la versión indicada en `pubspec.yaml`.
- Un emulador, simulador o dispositivo conectado.

## Cómo ejecutar

Desde la raíz del proyecto:

```bash
flutter pub get
flutter run
```

## Estructura del proyecto

- `lib/config/`: tema y funciones auxiliares.
- `lib/domain/`: entidades del dominio, como las publicaciones de video.
- `lib/infrastructure/`: modelos de datos.
- `lib/presentation/`: pantallas, proveedores de estado y widgets.
- `lib/shared/data/`: datos locales de publicaciones de video.

## Tecnologías

- Flutter y Dart.
- `material_ui` para los componentes de interfaz.

## Temas puntuales de la sección

En esta sección aprenderemos a crear un reproductor de videos vertical al estilo de TikTok. Puntualmente veremos:

- Manejo de assets.
- Paquetes.
- `GestureDetector`.
- Posicionamiento de widgets.
- Mappers.
- Gradientes.
- Loops.
- Aserciones.
- `Stack`.
- Controladores de video.
- Mucho más.

Esta sección se añadió al curso gracias a la retroalimentación de varias personas que participaron en la clase en vivo de DevTalles, donde presenté esta aplicación y recomendaron incluirla.

Además, el ejercicio va un paso más allá: servirá para aprender dos conceptos nuevos que veremos en la siguiente sección, los repositorios y los datasources.

## Próximos pasos

- Conectar la pantalla de descubrimiento como pantalla principal.
- Completar la experiencia de reproducción y navegación de videos.
- Añadir documentación visual cuando la interfaz esté lista.
