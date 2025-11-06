# Aplicación de Notas - Flutter

Una aplicación móvil completa de gestión de notas desarrollada en Flutter con integración a un backend de Spring Boot.

## 📱 Características

- ✅ **CRUD Completo**: Crear, leer, actualizar y eliminar notas
- 🔍 **Búsqueda en tiempo real**: Filtra notas por título o contenido
- 🎨 **Interfaz moderna**: Diseño Material Design con animaciones
- 📊 **Estados de notas**: Pendiente, En Progreso, Completada
- 🎨 **Código de colores**: Visualización diferenciada según el estado
- 🔄 **Actualización**: Pull-to-refresh para actualizar la lista
- 🗑️ **Eliminación por deslizamiento**: Swipe para eliminar notas
- ⚡ **Gestión de estado con Provider**: Estado reactivo y eficiente

## 🏗️ Arquitectura

```
lib/
├── main.dart                      # Punto de entrada de la aplicación
├── models/
│   └── note.dart                  # Modelo de datos Note
├── providers/
│   └── note_provider.dart         # Gestión de estado con Provider
├── services/
│   └── note_service.dart          # Servicio API para notas
├── pages/
│   ├── notes_list_screen.dart    # Pantalla principal (lista de notas)
│   ├── note_detail_page.dart     # Pantalla de detalles de nota
│   └── note_create_page.dart     # Pantalla para crear/editar notas
└── widgets/
    └── note_card.dart             # Widget reutilizable para tarjetas de notas
```

## 🔧 Configuración

### Prerrequisitos

- Flutter SDK 3.x o superior
- Dart SDK
- Backend de Spring Boot ejecutándose

### Instalación

1. **Instalar dependencias**
   ```bash
   flutter pub get
   ```

2. **Configurar la URL del backend**
   
   Edita el archivo `lib/services/note_service.dart` y cambia la URL base:
   
   ```dart
   static const String baseUrl = 'http://TU_IP:8080/api/notes';
   ```
   
   **Importante:**
   - Para Android Emulator: `http://10.0.2.2:8080/api/notes`
   - Para iOS Simulator: `http://localhost:8080/api/notes`
   - Para dispositivo físico: `http://TU_IP_LOCAL:8080/api/notes`

3. **Ejecutar la aplicación**
   ```bash
   flutter run
   ```

## 🔌 Backend - Spring Boot

### Endpoints Requeridos

| Método | Endpoint | Descripción |
|--------|----------|-------------|
| GET | `/api/notes` | Obtener todas las notas |
| GET | `/api/notes/{id}` | Obtener una nota por ID |
| POST | `/api/notes` | Crear una nueva nota |
| PUT | `/api/notes/{id}` | Actualizar una nota existente |
| DELETE | `/api/notes/{id}` | Eliminar una nota |

## 📦 Dependencias

```yaml
dependencies:
  http: ^1.2.0        # Para peticiones HTTP
  provider: ^6.1.2    # Para gestión de estado
```

## 🎯 Uso de la Aplicación

### Pantalla Principal
- Ver todas las notas en formato de tarjetas
- Buscar notas usando el icono de búsqueda
- Deslizar a la izquierda para eliminar
- Tocar una nota para ver detalles
- Usar el botón flotante (+) para crear

### Crear/Editar Nota
- Ingresar título (mínimo 3 caracteres)
- Ingresar contenido (mínimo 5 caracteres)
- Seleccionar estado
- Guardar con el botón check (✓)

## 🎨 Estados de Notas

| Estado | Color | Icono |
|--------|-------|-------|
| Pendiente | Naranja | 🕐 |
| En Progreso | Azul | ⏳ |
| Completada | Verde | ✅ |

---

Desarrollado con ❤️ usando Flutter
