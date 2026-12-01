# 🌱 EcoPoint 

* **Módulo:** Acceso a Datos (AED) — 2º DAM- T (2026–2027)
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
![Diagrama Entidad Relación](docs/diagrama_er.png)

### Diagrama Relacional
![Diagrama Relacional](docs/diagrama_relacional.png)

### Diagrama de Clases UML
![Diagrama UML](docs/diagrama_uml.png)

> *Nota:* En la implementación física generada por Hibernate se optimizaron algunos campos del diseño conceptual inicial y se incorporó la tabla intermedia `busquedas` entre `usuarios` y `residuos`.

---

## 5. Script SQL (`ecopoint`)

El volcado completo está disponible en [`docs/ecopoint.sql`](docs/ecopoint.sql):

```sql
CREATE DATABASE IF NOT EXISTS ecopoint CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE ecopoint;

CREATE TABLE usuarios (
    id_usuario BIGINT AUTO_INCREMENT PRIMARY KEY,
    correo VARCHAR(150) NOT NULL UNIQUE,
    nombre VARCHAR(100) NOT NULL,
    contrasena VARCHAR(255) NOT NULL,
    cp VARCHAR(10)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE residuos (
    id_residuo BIGINT AUTO_INCREMENT PRIMARY KEY,
    categoria VARCHAR(100) NOT NULL,
    nombre VARCHAR(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE puntos_limpios (
    id_punto BIGINT AUTO_INCREMENT PRIMARY KEY,
    direccion VARCHAR(255) NOT NULL,
    horario VARCHAR(150)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE escaneo (
    id_escaneo BIGINT AUTO_INCREMENT PRIMARY KEY,
    cantidad INT NOT NULL,
    fecha DATETIME(6) NOT NULL,
    id_residuo BIGINT NOT NULL,
    id_usuario BIGINT NOT NULL,
    CONSTRAINT fk_escaneo_residuo FOREIGN KEY (id_residuo) REFERENCES residuos(id_residuo) ON DELETE CASCADE,
    CONSTRAINT fk_escaneo_usuario FOREIGN KEY (id_usuario) REFERENCES usuarios(id_usuario) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE evento (
    id_evento BIGINT AUTO_INCREMENT PRIMARY KEY,
    fecha DATE NOT NULL,
    hora TIME NOT NULL,
    punto_encuentro VARCHAR(255) NOT NULL,
    titulo VARCHAR(150) NOT NULL,
    id_organizador BIGINT NOT NULL,
    id_punto BIGINT NULL,
    CONSTRAINT fk_evento_organizador FOREIGN KEY (id_organizador) REFERENCES usuarios(id_usuario) ON DELETE CASCADE,
    CONSTRAINT fk_evento_punto FOREIGN KEY (id_punto) REFERENCES puntos_limpios(id_punto) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE inscripcion_evento (
    id_evento BIGINT NOT NULL,
    id_usuario BIGINT NOT NULL,
    fecha_inscripcion DATETIME(6) NOT NULL,
    PRIMARY KEY (id_evento, id_usuario),
    CONSTRAINT fk_inscripcion_evento FOREIGN KEY (id_evento) REFERENCES evento(id_evento) ON DELETE CASCADE,
    CONSTRAINT fk_inscripcion_usuario FOREIGN KEY (id_usuario) REFERENCES usuarios(id_usuario) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE busquedas (
    id_usuario BIGINT NOT NULL,
    id_residuo BIGINT NOT NULL,
    PRIMARY KEY (id_usuario, id_residuo),
    CONSTRAINT fk_busquedas_usuario FOREIGN KEY (id_usuario) REFERENCES usuarios(id_usuario) ON DELETE CASCADE,
    CONSTRAINT fk_busquedas_residuo FOREIGN KEY (id_residuo) REFERENCES residuos(id_residuo) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE residuo_punto (
    id_residuo BIGINT NOT NULL,
    id_punto BIGINT NOT NULL,
    PRIMARY KEY (id_residuo, id_punto),
    CONSTRAINT fk_residuo_punto_residuo FOREIGN KEY (id_residuo) REFERENCES residuos(id_residuo) ON DELETE CASCADE,
    CONSTRAINT fk_residuo_punto_punto FOREIGN KEY (id_punto) REFERENCES puntos_limpios(id_punto) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
6. Arquitectura ORM (Spring Data JPA)
En el paquete com.example.ecopoint se implementa el acceso a datos sin SQL manual:

Model/: 6 entidades JPA (Usuario, Residuo, PuntoLimpio, Escaneo, Evento, InscripcionEvento) y la clave primaria compuesta InscripcionEventoId (@Embeddable / @EmbeddedId) para gestionar la relación N:M con atributo fecha_inscripcion. Las relaciones N:M puras (busquedas y residuo_punto) se mapean con @ManyToMany y @JoinTable.

Repository/: Interfaces que extienden JpaRepository para operaciones CRUD automáticas.

Controller/: Endpoints REST consumidos por el frontend React.

7. Estructura del Repositorio
Plaintext
AED-EcoPoint/
├── backend/        # API REST Spring Boot + JPA/Hibernate (com.example.ecopoint)
├── frontend/       # Cliente Web React + Vite
├── docs/           # Diagramas (diagrama_er.png, diagrama_relacional.png, diagrama_uml.png) y ecopoint.sql
└── README.md       # Documentación técnica del proyecto
8. Manuales Adjuntos
Manual_de_instalacion.pdf: Guía técnica de despliegue local (XAMPP, backend y frontend).

Manual_de_usuario.pdf: Guía funcional ilustrada de todas las pantallas de la aplicación.


---

### Comando final para subirlo todo
Cuando guardes el `README.md` y metas los 3 `.png` + `ecopoint.sql` dentro de `docs/`:

```powershell
cd "C:\Users\Briian\Desktop\AED-EcoPoint"
git add README.md docs
git commit -m "Añadida documentación técnica en README.md, diagramas y script SQL"
git push
