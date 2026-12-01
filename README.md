# 🌱 EcoPoint – Plataforma de Reciclaje Colaborativo

* **Módulo:** Acceso a Datos (AED) — 2º DAM - T (2026–2027)
* **Autor:** Brian Barrera Romero
* **Repositorio:** https://github.com/Brian-Zzz-d/AED-EcoPoint
* **Gestor de tareas:** https://github.com/users/Brian-Zzz-d/projects/5

---

## 1. Descripción del Proyecto

**EcoPoint** es una aplicación web de reciclaje colaborativo que ayuda a los usuarios a identificar dónde reciclar cada residuo, registrar sus reciclajes diarios, localizar puntos limpios y participar u organizar eventos medioambientales.

### Funcionalidades principales
* **Búsqueda y catálogo de residuos:** Consulta de materiales y contenedores con registro de historial por usuario.
* **Escáner de reciclaje:** Registro de residuos reciclados con fecha y cantidad.
* **Mapa de puntos limpios:** Consulta de centros disponibles, horarios y residuos admitidos.
* **Eventos colaborativos:** Creación de iniciativas locales e inscripción de participantes.

---

## 2. Stack Tecnológico

* **Base de Datos:** MySQL (`ecopoint` en XAMPP v3.3.0, motor `InnoDB`, `utf8mb4_general_ci`).
* **Backend y ORM:** Java 21, Spring Boot, Spring Data JPA / Hibernate (`ddl-auto=update`), Maven.
* **Frontend:** React, Vite v8.3.5, Node.js v24.21.0.

---

## 3. Casos de Uso

| ID | Caso de Uso | Descripción |
| :--- | :--- | :--- |
| **CU-01** | Gestión de Cuenta | Registro e inicio de sesión de usuarios (`correo`, `nombre`, `contrasena`, `cp`). |
| **CU-02** | Búsqueda de Residuos | Filtrado de residuos por nombre/categoría y registro en la relación `busquedas`. |
| **CU-03** | Escaneo de Residuos | Alta de un nuevo registro en `escaneo` asociado al usuario y al residuo. |
| **CU-04** | Puntos Limpios | Consulta de ubicaciones, horarios y residuos admitidos (`residuo_punto`). |
| **CU-05** | Eventos | Listado y creación de eventos vinculados a un organizador y punto limpio. |
| **CU-06** | Inscripción a Eventos | Alta/baja de asistencia mediante relación `N:M` con clave compuesta (`inscripcion_evento`). |
| **CU-07** | Perfil de Usuario | Visualización de datos personales, escaneos realizados y eventos inscritos. |

---

## 4. Diseño de la Base de Datos y Modelo UML

### Diagrama Entidad / Relación (E/R)
![Diagrama Entidad Relación](docs/Diagrama%20AED%20ER.drawio.png)

### Diagrama Relacional
![Diagrama Relacional](docs/Diagrama%20AED%20Relacional.drawio.png)

### Diagrama de Clases UML
![Diagrama UML](docs/Diagrama%20AED%20UML.drawio.png)

> *Nota:* En la implementación física generada por Hibernate se optimizaron algunos campos del diseño conceptual inicial y se incorporó la tabla intermedia `busquedas` entre `usuarios` y `residuos`.

---

## 5. Base de Datos (`ecopoint`)

El esquema consta de **8 tablas físicas** (`usuarios`, `residuos`, `puntos_limpios`, `escaneo`, `evento`, `inscripcion_evento`, `busquedas` y `residuo_punto`). El script SQL completo con su estructura y datos de prueba se encuentra disponible en:

* 📄 **[`docs/ecopoint.sql`](docs/ecopoint.sql)**

---

## 6. Arquitectura ORM (Spring Data JPA)

En el paquete `com.example.ecopoint` se implementa el acceso a datos sin SQL manual:

* **`Model/`:** 6 entidades JPA (`Usuario`, `Residuo`, `PuntoLimpio`, `Escaneo`, `Evento`, `InscripcionEvento`) y la clave primaria compuesta `InscripcionEventoId` (`@Embeddable` / `@EmbeddedId`) para gestionar la relación `N:M` con atributo `fecha_inscripcion`. Las relaciones `N:M` puras (`busquedas` y `residuo_punto`) se mapean con `@ManyToMany` y `@JoinTable`.
* **`Repository/`:** Interfaces que extienden `JpaRepository` para operaciones CRUD automáticas.
* **`Controller/`:** Endpoints REST consumidos por el frontend React.

---

## 7. Estructura del Repositorio

```text
AED-EcoPoint/
├── backend/        # API REST Spring Boot + JPA/Hibernate (com.example.ecopoint)
├── frontend/       # Cliente Web React + Vite
├── docs/           # Diagramas (E/R, Relacional, UML) y script ecopoint.sql
└── README.md       # Documentación técnica del proyecto
```

---

## 8. Manuales Adjuntos

* 📄 **[`docs/Manual_de_instalacion.pdf`](docs/Manual_de_instalacion.pdf):** Guía técnica de despliegue local (XAMPP, backend y frontend).
* 📄 **[`docs/Manual_de_usuario.pdf`](docs/Manual_de_usuario.pdf):** Guía funcional ilustrada de todas las pantallas de la aplicación.
