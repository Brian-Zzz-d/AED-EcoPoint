# 🌱 EcoPoint – Plataforma de Reciclaje Colaborativo

* **Módulo:** Acceso a Datos (AED) — 2º DAM - T (2026–2027)
* **Autor:** Brian Barrera Romero
* **Repositorio:** https://github.com/Brian-Zzz-d/AED-EcoPoint
* **Gestor de tareas:** https://github.com/users/Brian-Zzz-d/projects/5

---

## 1. Descripción del Sistema y Funcionalidades

**EcoPoint** es una aplicación web de reciclaje colaborativo que ayuda a los usuarios a identificar dónde reciclar cada residuo, registrar sus reciclajes diarios, localizar puntos limpios y participar u organizar eventos medioambientales.

* **Búsqueda y catálogo de residuos:** Consulta de materiales y contenedores con registro de historial por usuario.
* **Escáner de reciclaje:** Registro de residuos reciclados con fecha y cantidad.
* **Mapa de puntos limpios:** Consulta de centros disponibles, horarios y residuos admitidos.
* **Eventos colaborativos:** Creación de iniciativas locales e inscripción de participantes.

---

## 2. Casos de Uso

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

## 3. Modelo de Datos

A continuación se presenta el diseño de datos de **EcoPoint** siguiendo su evolución desde el modelo conceptual (**E/R**) y orientado a objetos (**UML**) hasta su implementación lógica (**Relacional**) y física en **MySQL**.

### 3.1. Diagrama Entidad / Relación (E/R)
![Diagrama Entidad Relación](docs/Diagrama%20AED%20ER.drawio.png)

* **Entidades y atributos:** `Usuario` (`id_usuario` PK, `nombre`, `email`, `contraseña`, `codigo_postal`, `localidad`), `Residuo` (`id_residuo` PK, `nombre`, `material`, `categoria`, `contenedor`, `instrucciones`), `Punto_Limpio` (`id_punto` PK, `nombre`, `direccion`, `horario`), `Escaneo` (`id_escaneo` PK, `fecha`, `cantidad`) y `Evento` (`id_evento` PK, `titulo`, `fecha`, `hora`, `punto_encuentro`).
* **Relaciones y cardinalidades:** `REALIZA` (`1:N` Usuario–Escaneo), `IDENTIFICA` (`1:N` Residuo–Escaneo), `ORGANIZA` (`1:N` Usuario–Evento), `SE_DIRIGE_A` (`1:N` Punto_Limpio–Evento), `PARTICIPA` (`N:M` Usuario–Evento con atributo `fecha_inscripcion`) y `ADMITE` (`N:M` Punto_Limpio–Residuo).

### 3.2. Diagrama de Clases UML
![Diagrama UML](docs/Diagrama%20AED%20UML.drawio.png)

* **Clases y asociaciones:** Define las 6 clases de dominio (`Usuario`, `Residuo`, `PuntoLimpio`, `Escaneo`, `Evento` e `InscripcionEvento` como clase asociación) con sus atributos tipados (`Long`, `String`, `Integer`, `LocalDate`, `LocalTime`, `LocalDateTime`) y multiplicidades (`1` a `0..*` y `0..*` a `0..*`).

### 3.3. Diagrama Relacional
![Diagrama Relacional](docs/Diagrama%20AED%20Relacional.drawio.png)

* **Tablas, claves y restricciones:**
  * `usuarios` (`id_usuario` PK, `correo` UNIQUE NOT NULL, `nombre` NOT NULL, `contrasena` NOT NULL, `cp`).
  * `residuos` (`id_residuo` PK, `categoria` NOT NULL, `nombre` NOT NULL).
  * `puntos_limpios` (`id_punto` PK, `direccion` NOT NULL, `horario`).
  * `escaneo` (`id_escaneo` PK, `cantidad` NOT NULL, `fecha` NOT NULL, `id_usuario` FK, `id_residuo` FK).
  * `evento` (`id_evento` PK, `titulo` NOT NULL, `fecha` NOT NULL, `hora` NOT NULL, `punto_encuentro` NOT NULL, `id_organizador` FK, `id_punto` FK NULL).
  * `inscripcion_evento` (`id_evento` PK/FK, `id_usuario` PK/FK, `fecha_inscripcion` NOT NULL).
  * `busquedas` (`id_usuario` PK/FK, `id_residuo` PK/FK) y `residuo_punto` (`id_residuo` PK/FK, `id_punto` PK/FK).

> *Nota:* En la implementación física generada por Hibernate se optimizaron algunos campos del diseño conceptual inicial y se incorporó la tabla intermedia `busquedas` entre `usuarios` y `residuos`.

### 3.4. Script SQL (`ecopoint`)
El esquema completo con las 8 tablas físicas (`InnoDB`, `utf8mb4_general_ci`) y los datos iniciales está disponible en:
* 📄 **[`docs/ecopoint.sql`](docs/ecopoint.sql)**

---

## 4. Arquitectura ORM (Spring Data JPA)

En el paquete `com.example.ecopoint` se implementa el acceso a datos sin SQL manual:

* **`Model/`:** 6 entidades JPA (`Usuario`, `Residuo`, `PuntoLimpio`, `Escaneo`, `Evento`, `InscripcionEvento`) anotadas con `@Entity`, `@Table`, `@Id` y `@GeneratedValue(strategy = GenerationType.IDENTITY)`.
  * **Relaciones `1:N` / `N:1`:** Mapeadas con `@ManyToOne`, `@OneToMany` y `@JoinColumn` (`Escaneo` y `Evento`).
  * **Relación `N:M` con atributo:** Resuelta con la clave compuesta `InscripcionEventoId` (`@Embeddable`) e integrada en `InscripcionEvento` mediante `@EmbeddedId` y `@MapsId` junto a `fecha_inscripcion`.
  * **Relaciones `N:M` puras:** Mapeadas con `@ManyToMany` y `@JoinTable` (`busquedas` y `residuo_punto`).
* **`Repository/`:** Interfaces que extienden `JpaRepository<T, ID>` para operaciones CRUD automáticas.
* **`Controller/`:** Endpoints REST (`@RestController`) consumidos por el frontend React.

---

## 5. Tecnologías, Configuración y Ejecución

* **Base de Datos:** MySQL (`ecopoint` en XAMPP v3.3.0, puerto `3306`, motor `InnoDB`, `utf8mb4_general_ci`).
* **Backend y ORM:** Java 21, Spring Boot, Spring Data JPA / Hibernate (`ddl-auto=update`), Maven.
* **Frontend:** React, Vite v8.3.5, Node.js v24.21.0.
* **Arranque local:**
  1. Iniciar **Apache** y **MySQL** en XAMPP y crear/importar la base de datos `ecopoint`.
  2. Configurar `backend/src/main/resources/application.properties` (`jdbc:mysql://localhost:3306/ecopoint`) y ejecutar `EcoPointApplication.java`.
  3. Ejecutar `npm install && npm run dev` en `frontend/`.

---

## 6. Pruebas Iniciales SGBD

Antes de integrar el cliente web se verificó la conexión JDBC con MySQL (`127.0.0.1:3306`) y el ciclo CRUD completo directamente sobre el SGBD mediante **phpMyAdmin** y peticiones HTTP de prueba (`backend/prueba.http`):

* **Conexión y generación de esquema:** Creación automática de las 8 tablas en `ecopoint` mediante Hibernate.
* **Operaciones CRUD:** Inserción de usuarios y catálogo inicial de 9 residuos (`INSERT`), consultas de lectura y filtrado (`SELECT`), actualización de registros (`UPDATE`) y borrado en cascada (`DELETE`).

---

## 7. Estructura y Manuales del Repositorio

```text
AED-EcoPoint/
├── backend/        # API REST Spring Boot + JPA/Hibernate (com.example.ecopoint)
├── frontend/       # Cliente Web React + Vite
├── docs/           # Diagramas (E/R, UML, Relacional), script ecopoint.sql y manuales PDF
└── README.md       # Documentación técnica del proyecto
```

* 📄 **[`docs/AED - Manual de instalación - Brian Barrera Romero.pdf`](docs/AED%20-%20Manual%20de%20instalaci%C3%B3n%20-%20Brian%20Barrera%20Romero.pdf):** Guía técnica de despliegue local (XAMPP, backend y frontend).
* 📄 **[`docs/AED - Manual de usuario - Brian Barrera Romero.pdf`](docs/AED%20-%20Manual%20de%20usuario%20-%20Brian%20Barrera%20Romero.pdf):** Guía funcional ilustrada de todas las pantallas de la aplicación.
