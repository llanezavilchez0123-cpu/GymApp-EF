# Gym App · Evaluación final (EF) · Aula 3


## Descripción del proyecto


Gym App es una aplicación móvil para iOS que permite consultar
ejercicios físicos por categoría y crear una rutina de entrenamiento
sincronizada en la nube mediante Cloud Firestore.


Proyecto desarrollado para el curso Desarrollo de Aplicaciones
Móviles II de CIBERTEC.


## Funcionalidades


Consulta de ejercicios mediante la API REST de wger.
Selección de ejercicios por categoría.
Estados de carga, error y datos cargados.
Botón para reintentar la conexión.
Visualización del detalle de cada ejercicio.
Visualización de imágenes mediante AsyncImage.
Almacenamiento de ejercicios en Cloud Firestore.
Prevención de duplicados desde la aplicación.
Visualización de la rutina mediante addSnapshotListener.
Ordenamiento por fecha de registro.
Reglas de seguridad con validación de campos.


## Tecnologías utilizadas


Swift
SwiftUI
Xcode 16 o superior
iOS 17 o superior
Arquitectura MVVM
API REST de wger
Firebase SDK 11.15.0
Cloud Firestore
Git y GitHub


## Arquitectura MVVM


El proyecto utiliza el patrón Model-View-ViewModel para separar
los datos, la interfaz y la lógica de negocio.


### Model


Define las estructuras de datos de la aplicación.


Exercise.swift
ExerciseDTO.swift
RoutineItem.swift


### View


Gestiona la presentación de la interfaz de usuario.


ContentView.swift
ExercisesView.swift
ExerciseDetailView.swift
RoutineView.swift


### ViewModel


Gestiona los estados, las operaciones asíncronas y la lógica
de la aplicación.


ExercisesViewModel.swift
RoutineViewModel.swift
RoutineListViewModel.swift


### Services


Gestiona la comunicación con la API REST.


ExerciseAPIService.swift


## Estructura del proyecto
text
GymApp/
├── GymApp.xcodeproj
├── firestore.rules
├── README.md
└── GymApp/
    ├── GymAppApp.swift
    ├── ContentView.swift
    ├── GoogleService-Info.plist
    ├── Data/
    │   └── SampleExercises.swift
    ├── Models/
    │   ├── Exercise.swift
    │   ├── ExerciseDTO.swift
    │   └── RoutineItem.swift
    ├── Services/
    │   └── ExerciseAPIService.swift
    ├── ViewModels/
    │   ├── ExercisesViewModel.swift
    │   ├── RoutineViewModel.swift
    │   └── RoutineListViewModel.swift
    └── Views/
        ├── ExercisesView.swift
        ├── ExerciseDetailView.swift
        └── RoutineView.swift


## Base de datos


Cloud Firestore almacena los ejercicios en la colección routine.


| Campo | Tipo |
|---|---|
| exerciseId | Int |
| name | String |
| category | String |
| imageURL | String opcional |
| addedAt | Timestamp |


El identificador del documento se recupera mediante @DocumentID.


## Reglas de seguridad


Las reglas de Firestore permiten:


Leer los documentos de la colección routine.
Crear documentos con campos y tipos de datos válidos.


Las reglas impiden:


Agregar campos no autorizados.
Modificar documentos existentes.
Eliminar documentos.
Acceder a otras colecciones.


Las reglas se encuentran en el archivo firestore.rules.


## Instalación y ejecución


Descargar o clonar el repositorio.
Abrir GymApp.xcodeproj en Xcode.
Verificar el archivo GoogleService-Info.plist.
Verificar el bundle ID pe.edu.cibertec.GymApp.
Esperar la descarga de Firebase SDK 11.15.0.
Seleccionar un simulador de iPhone.
Compilar con Command + B.
Ejecutar con Command + R.


## API externa


wger: https://wger.de/api/v2/


API pública de ejercicios físicos que no requiere una clave
para las consultas utilizadas en este proyecto.


## Estado de las pruebas


La escritura y lectura de ejercicios en Cloud Firestore
se comprobaron correctamente.


Debido a un problema de validación de certificados TLS
en el entorno de ejecución, se activó temporalmente el
modo de prueba con SampleExercises.


Para utilizar la API real, cambiar useSampleData a false
en ExercisesViewModel.swift.


La conexión real con wger queda pendiente de verificación.


## Información académica


Institución: CIBERTEC
Curso: Desarrollo de Aplicaciones Móviles II
Ciclo: Sexto
Aula: 3
Evaluación: EF
Profesor: Marlon Mauro Arteaga Morales
Año: 2026


## Integrantes


| Código | Apellidos y nombres |
|---|---|
| I202508027 | Vilchez_Mendoza_Llaneza |