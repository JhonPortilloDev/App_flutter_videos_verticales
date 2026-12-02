# TokTik

TokTik es una aplicación móvil desarrollada con Flutter para explorar una experiencia de videos cortos en formato vertical, inspirada en las plataformas de clips sociales. El proyecto también sirve como material de aprendizaje sobre reproducción de video y construcción de interfaces en Flutter.

> **Estado del proyecto:** en desarrollo. La pantalla principal muestra una lista local de videos y permite reproducirlos; las acciones de interacción y la carga desde un backend todavía no están implementadas.

## Funcionalidades actuales

- Explorar videos deslizando verticalmente.
- Reproducir videos locales automáticamente, en silencio y en bucle.
- Pausar o reanudar la reproducción al tocar el video.
- Mostrar el texto, las vistas y los likes de cada publicación.
- Aplicar un degradado para mejorar la legibilidad del contenido sobre el video.
- Mostrar un indicador mientras se carga la lista o se inicializa un video.

Los botones de likes, vistas y reproducción son actualmente elementos visuales; sus acciones todavía no están conectadas.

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

## Tecnologías principales

- Flutter y Dart.
- `video_player` para la reproducción de videos.
- `provider` para el estado de la pantalla de descubrimiento.
- `animate_do` para animaciones.
- `material_ui` para los componentes de interfaz.

## Estructura del proyecto

- `lib/config/`: tema y funciones auxiliares.
- `lib/domain/`: entidades del dominio, como las publicaciones de video.
- `lib/infrastructure/`: modelos para convertir los datos de video.
- `lib/presentation/`: pantalla de descubrimiento, proveedores y widgets.
- `lib/shared/data/`: datos locales de las publicaciones.
- `assets/videos/`: videos incluidos en la aplicación.

## Contenido de aprendizaje

La aplicación explora conceptos útiles para crear un reproductor vertical de videos:

- Manejo de assets y paquetes.
- `GestureDetector`, posicionamiento y `Stack`.
- Gradientes y reproducción con controladores de video.
- Mappers, loops y aserciones.
- Repositorios y datasources como próximos conceptos.

Esta sección se añadió al curso gracias a la retroalimentación de varias personas que participaron en la clase en vivo de DevTalles.

### Repositorios y datasources

Esta sección introduce dos conceptos importantes: los repositorios y los datasources.

Los **datasources** son los orígenes de datos de nuestra aplicación. Podemos compararlos con los profesores de una universidad: cada profesor imparte una materia distinta, pero todos siguen los lineamientos de la institución. Cada profesor representa un datasource diferente.

Los **repositorios** son la forma en que accedemos a esos datasources. Pensemos en el repositorio como el aula: distintos profesores entran y salen para enseñar sus materias, pero el aula sigue siendo el lugar desde el que accedemos a cada clase.

Estas analogías ayudan a entender conceptos que, aunque son abstracciones del mundo físico, pueden relacionarse con experiencias cotidianas.

### Recursos sobre `animate_do`

- [Playlist: ejemplo de uso](https://www.youtube.com/watch?v=48jIUnc1TQo&list=PLCKuOXG0bPi1E-uXVd4j2iLqkbTYaHARX&index=1), parte del curso intermedio de Flutter: Animaciones y diseños profesionales.
- [Bases de Animate_do](https://www.youtube.com/watch?v=oreOdtQ124M)
- [Uso intermedio de animate_do](https://www.youtube.com/watch?v=QLUI3Pxw1Z8)
- [Nueva funcionalidad: animar entradas y salidas fácilmente](https://www.youtube.com/watch?v=w698MRVTB2E)

## Próximos pasos

- Conectar las acciones de los botones de interacción.
- Separar la carga de videos mediante repositorios y datasources.
- Completar la navegación y la experiencia de reproducción.
