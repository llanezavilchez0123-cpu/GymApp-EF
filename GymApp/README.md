
# Gym App · Evaluación Final (EF) · Aula 3

## 1. Descripción del proyecto

Gym App es una aplicación móvil para iOS que permite consultar
ejercicios físicos por categoría y crear una rutina de entrenamiento
almacenada en la nube mediante Cloud Firestore.

La aplicación integra la API REST de wger y cuenta con un sistema
de respaldo offline que permite consultar ejercicios cuando
la conexión con la API no está disponible.

Proyecto desarrollado para el curso Desarrollo de Aplicaciones
Móviles II de CIBERTEC.

## 2. Funcionalidades

- Consulta de ejercicios mediante la API REST de wger.
- Selección de ocho categorías musculares.
- Estados de carga, éxito, error y lista vacía.
- Botón para reintentar la conexión.
- Respaldo offline automático mediante archivos JSON.
- Visualización del detalle de cada ejercicio.
- Visualización de músculos trabajados y descripción.
- Carga de imágenes mediante AsyncImage.
- Icono alternativo cuando no hay imagen disponible.
- Almacenamiento de ejercicios en Cloud Firestore.
- Comprobación de duplicados antes del registro.
- Visualización de la rutina mediante addSnapshotListener.
- Ordenamiento por fecha de registro.
- Reglas de seguridad con validación de campos.
- Interfaz personalizada mediante SwiftUI y GymTheme.

## 3. Tecnologías utilizadas

| Tecnología | Aplicación |
|---|---|
| Swift | Lenguaje de programación |
| SwiftUI | Desarrollo de interfaces |
| Xcode 16 o superior | Entorno de desarrollo |
| iOS 17 o superior | Plataforma de ejecución |
| MVVM | Arquitectura de software |
| Observation | Gestión de estados observables |
| Async/Await | Operaciones asíncronas |
| API REST de wger | Consulta de ejercicios |
| Firebase SDK 11.15.0 | Integración con Firebase |
| Cloud Firestore | Persistencia de datos |
| JSON | Respaldo local de ejercicios |
| Git y GitHub | Control de versiones |

## 4. Arquitectura MVVM

El proyecto utiliza el patrón Model-View-ViewModel para separar
los datos, la interfaz y la lógica de negocio.

### Model

Define las estructuras de datos utilizadas por la aplicación.

- Exercise.swift
- ExerciseDTO.swift
- RoutineItem.swift

### View

Gestiona la presentación visual y la interacción con el usuario.

- ContentView.swift
- ExercisesView.swift
- ExerciseDetailView.swift
- RoutineView.swift
- GymTheme.swift

### ViewModel

Gestiona los estados, las operaciones asíncronas y la lógica
de la aplicación.

- ExercisesViewModel.swift
- RoutineViewModel.swift
- RoutineListViewModel.swift

### Services

Gestiona el acceso a las fuentes de datos de ejercicios.

- ExerciseAPIService.swift:
  consulta la API REST de wger.

- OfflineExerciseService.swift:
  recupera los ejercicios almacenados localmente en archivos JSON.

Los ViewModels de rutina realizan directamente las operaciones
correspondientes sobre Cloud Firestore.

## 5. Estructura del proyecto

```text
GymApp/
├── GymApp.xcodeproj/
├── firestore.rules
├── README.md
└── GymApp/
    ├── GymAppApp.swift
    ├── ContentView.swift
    ├── GoogleService-Info.plist
    ├── Assets.xcassets/
    ├── Data/
    │   ├── SampleExercises.swift
    │   └── WgerData/
    │       ├── chest.json
    │       ├── back.json
    │       ├── legs.json
    │       ├── arms.json
    │       ├── shoulders.json
    │       ├── abs.json
    │       ├── cardio.json
    │       └── calves.json
    ├── Models/
    │   ├── Exercise.swift
    │   ├── ExerciseDTO.swift
    │   └── RoutineItem.swift
    ├── Services/
    │   ├── ExerciseAPIService.swift
    │   └── OfflineExerciseService.swift
    ├── ViewModels/
    │   ├── ExercisesViewModel.swift
    │   ├── RoutineViewModel.swift
    │   └── RoutineListViewModel.swift
    └── Views/
        ├── ExercisesView.swift
        ├── ExerciseDetailView.swift
        ├── RoutineView.swift
        └── GymTheme.swift
```

## 6. API externa

La aplicación utiliza la API pública de wger.

- Sitio oficial: https://wger.de/
- API REST: https://wger.de/api/v2/
- Endpoint: /api/v2/exerciseinfo/

Ejemplo de consulta:

https://wger.de/api/v2/exerciseinfo/?category=11&limit=40

Se utiliza URLSession para realizar solicitudes HTTPS
y JSONDecoder para procesar las respuestas.

El modelo DTO transforma los datos recibidos al modelo Exercise,
priorizando las traducciones en español y utilizando inglés
cuando no existe una traducción en español.

## 7. Sistema de respaldo offline

La aplicación intenta consultar primero la API REST de wger.

Cuando ocurre un error de conexión, respuesta HTTP o decodificación,
ExercisesViewModel utiliza OfflineExerciseService para recuperar
los ejercicios almacenados en el proyecto.

| Categoría | ID wger | Ejercicios |
|---|---:|---:|
| Pecho | 11 | 40 |
| Espalda | 12 | 40 |
| Piernas | 9 | 40 |
| Brazos | 8 | 40 |
| Hombros | 13 | 40 |
| Abdominales | 10 | 40 |
| Cardio | 15 | 40 |
| Pantorrillas | 14 | 16 |
| **Total** | | **296** |

Cuando se utiliza el respaldo local, la interfaz muestra
el indicador "Modo offline" y permite reintentar la conexión.

Los archivos JSON contienen una copia de respuestas de la API
de wger. No se trata de datos simulados.

SampleExercises.swift se conserva para las vistas previas
de SwiftUI.

Las imágenes remotas y la sincronización con Firestore
siguen dependiendo de la conectividad correspondiente.

## 8. Base de datos

Cloud Firestore almacena los ejercicios seleccionados
en la colección `routine`.

| Campo | Tipo |
|---|---|
| exerciseId | Int |
| name | String |
| category | String |
| imageURL | String opcional |
| addedAt | Timestamp |

El identificador del documento se recupera mediante @DocumentID.

RoutineViewModel comprueba si el ejercicio ya existe antes
de almacenarlo.

RoutineListViewModel utiliza addSnapshotListener para observar
los cambios de la colección y mostrar los registros ordenados
por fecha de creación de forma descendente.

La comprobación de duplicados se realiza desde la aplicación
y no constituye una garantía de unicidad ante escrituras concurrentes.

## 9. Reglas de seguridad

Las reglas de Firestore se encuentran en `firestore.rules`.

Las reglas permiten:

- Leer los documentos de la colección routine.
- Crear documentos con los campos y tipos de datos autorizados.
- Validar los campos obligatorios y opcionales.

Las reglas impiden:

- Agregar campos no autorizados.
- Modificar documentos existentes.
- Eliminar documentos.
- Acceder a otras colecciones no autorizadas.

### Consideraciones de seguridad

Las reglas actuales corresponden a un entorno académico.

La lectura y creación de documentos no requieren autenticación,
por lo que existe un riesgo de acceso público y registros no deseados.

Para una implementación en producción se recomienda incorporar
Firebase Authentication, autorización por usuario y controles
adicionales de validación.

## 10. Limitaciones del entorno de ejecución

Durante el desarrollo se presentó un error de validación TLS
al realizar solicitudes HTTPS hacia la API de wger desde
un equipo macOS administrado por una organización.

Los errores registrados fueron:

- ATS failed system trust.
- NSURLErrorDomain Code -1200.
- TLS Trust evaluation failed (-9802).

La validación de confianza de los certificados impidió completar
la conexión desde URLSession en dicho entorno.

Como solución funcional se implementó un respaldo local
de ejercicios mediante archivos JSON obtenidos de wger.

No se deshabilitaron las protecciones TLS ni se modificaron
las políticas de seguridad del equipo.

La aplicación mantiene la consulta a la API REST como primera
opción y utiliza automáticamente el respaldo cuando ocurre un error.

## 11. Instalación y ejecución

1. Descargar o clonar el repositorio.
2. Abrir la carpeta GymApp del proyecto.
3. Abrir GymApp.xcodeproj en Xcode.
4. Verificar el archivo GoogleService-Info.plist.
5. Verificar el Bundle ID: pe.edu.cibertec.GymApp.
6. Esperar la descarga de Firebase SDK 11.15.0.
7. Verificar que Cloud Firestore esté configurado y las reglas
   correspondientes estén publicadas.
8. Seleccionar un simulador de iPhone.
9. Compilar con Command + B.
10. Ejecutar con Command + R.

## 12. Estado de las pruebas

| Funcionalidad | Estado |
|---|---|
| Visualización de ejercicios offline | Verificada |
| Selección de categorías | Verificada |
| Vista de detalle | Verificada |
| Registro de ejercicios en Firestore | Verificado durante el desarrollo |
| Lectura de la rutina | Verificada durante el desarrollo |
| Comprobación de duplicados | Verificada durante el desarrollo |
| Conexión directa con wger desde URLSession | Pendiente por limitación TLS |

## 13. Atribuciones

Los datos de ejercicios provienen de wger Workout Manager
y sus colaboradores.

Los archivos JSON originales conservan los metadatos de
autoría y licencia proporcionados por la API.

Entre las licencias identificadas se encuentran:

- Creative Commons Attribution ShareAlike 3.0.
- Creative Commons Attribution ShareAlike 4.0.
- Creative Commons CC0 1.0.

Cada contenido conserva las condiciones de su licencia
correspondiente.

La aplicación adapta la presentación de los datos mediante
la selección de traducciones y la eliminación de etiquetas HTML.

Las imágenes remotas mantienen sus propias atribuciones y licencias.
Algunos registros de origen no incluyen información completa
de autoría.

Referencias:

- https://wger.de/
- https://github.com/wger-project/wger
- https://wger.readthedocs.io/
- https://creativecommons.org/licenses/by-sa/3.0/
- https://creativecommons.org/licenses/by-sa/4.0/
- https://creativecommons.org/publicdomain/zero/1.0/

## 14. Información académica

| Información | Detalle |
|---|---|
| Institución | CIBERTEC |
| Curso | Desarrollo de Aplicaciones Móviles II |
| Ciclo | Sexto |
| Aula | 3 |
| Evaluación | Evaluación Final (EF) |
| Profesor | Marlon Mauro Arteaga Morales |
| Año | 2026 |
| Modalidad de desarrollo | Individual |

## 15. Integrante

| Código | Apellidos y nombres |
|---|---|
| I202508027 | Vilchez Mendoza Llaneza |
