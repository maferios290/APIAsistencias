# API Asistencias

¡Bienvenida, Mafe! 👋

Este proyecto es una API para gestionar asistencias, estudiantes, profesores y materias en una institución educativa. Está construido con FastAPI y SQLAlchemy, y utiliza MySQL como base de datos.

## Características principales
- Registro y consulta de estudiantes
- Registro y consulta de profesores
- Gestión de materias y asignaciones
- Registro de asistencias
- Endpoints RESTful fáciles de usar
- Logging para monitorear cada consulta SQL
- Configuración segura mediante archivo `.env`

## Instalación rápida
1. Clona el repositorio:
   ```bash
   git clone https://github.com/maferios290/APIAsistencias.git
   ```
2. Instala las dependencias:
   ```bash
   pip install -r requirements.txt
   ```
3. Copia el archivo de ejemplo de entorno y configura tu conexión:
   ```bash
   cp .env.example .env
   # Edita .env con tus datos de conexión
   ```
4. Ejecuta el servidor:
   ```bash
   uvicorn main:app --reload
   ```

## Endpoints principales
- `GET /estudiantes/` — Lista todos los estudiantes
- `GET /estudiante/{idestudiante}` — Consulta un estudiante por ID
- `POST /estudiantes/` — Agrega un nuevo estudiante
- `GET /materias/` — Lista todas las materias
- `POST /asistencias/` — Registra una asistencia

## Estructura del proyecto
```
├── main.py            # Código principal de la API
├── requirements.txt   # Dependencias del proyecto
├── .env.example       # Ejemplo de configuración de entorno
├── README.md          # Este archivo
├── asistencia.sql     # Script SQL de la base de datos
└── ...
```

## Recomendaciones
- No subas tu archivo `.env` real al repositorio.
- Revisa los logs en consola para monitorear el estado de las consultas.
- Si tienes dudas, ¡pregunta! 😊

---

Hecho con 💙 para Mafe.
