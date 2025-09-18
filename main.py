from fastapi import FastAPI, HTTPException
from pydantic import BaseModel
from sqlalchemy import create_engine, Column, Integer, String, ForeignKey, DateTime
from sqlalchemy.ext.declarative import declarative_base
from sqlalchemy.orm import sessionmaker, relationship
from datetime import datetime
from sqlalchemy.exc import SQLAlchemyError
import logging
import os
from dotenv import load_dotenv

logging.basicConfig(
    level=logging.INFO,
    format="%(asctime)s [%(levelname)s] %(message)s",
    handlers=[logging.StreamHandler()]
)
logger = logging.getLogger(__name__)

# Cargar variables de entorno desde .env
load_dotenv()

# Configuración de la base de datos
SQLALCHEMY_DATABASE_URL = os.getenv("SQLALCHEMY_DATABASE_URL")
if not SQLALCHEMY_DATABASE_URL:
    logger.error("No se encontró la variable SQLALCHEMY_DATABASE_URL en el archivo .env")
    raise RuntimeError("No se encontró la variable SQLALCHEMY_DATABASE_URL en el archivo .env")

# Crear el motor de la base de datos
engine = create_engine(SQLALCHEMY_DATABASE_URL, pool_recycle=3600)

# Base para los modelos
Base = declarative_base()
Base.metadata.create_all(bind=engine)

# Sesión de base de datos
SessionLocal = sessionmaker(autocommit=False, autoflush=False, bind=engine)

# Definir el modelo de 'estudiante'
class Estudiante(Base):
    __tablename__ = 'estudiante'

    idestudiante = Column(String(45), primary_key=True)
    nombre = Column(String(100))
    apellido = Column(String(100))
    correoin = Column(String(100))
    programa = Column(String(100))
    semestre = Column(Integer)

# Definir el modelo de 'profesor'
class Profesor(Base):
    __tablename__ = 'profesor'

    cedulaprofe = Column(Integer, primary_key=True)
    nombre = Column(String(100))
    apellido = Column(String(100))

    # Relación con Asignacion (uno a muchos)
    asignaciones = relationship("Asignacion", back_populates="profesor")

# Definir el modelo de 'materias'
class Materia(Base):
    __tablename__ = 'materias'

    idmateria = Column(Integer, primary_key=True)
    nombremateria = Column(String(100))

    # Relación con Asignacion (uno a muchos)
    asignaciones = relationship("Asignacion", back_populates="materia")

# Definir el modelo de 'asignacion'
class Asignacion(Base):
    __tablename__ = 'asignacion'

    idasignacion = Column(Integer, primary_key=True)
    idmateria = Column(Integer, ForeignKey('materias.idmateria'))
    cedulaprofe = Column(Integer, ForeignKey('profesor.cedulaprofe'))

    # Relación bidireccional con 'Materia'
    materia = relationship("Materia", back_populates="asignaciones")

    # Relación bidireccional con 'Profesor'
    profesor = relationship("Profesor", back_populates="asignaciones")

    # Relación con 'Asistencia' (uno a muchos)
    asistencias = relationship("Asistencia", back_populates="asignacion")


# Definir el modelo de 'inscripcion'
class Inscripcion(Base):
    __tablename__ = 'inscripcion'

    idinscripcion = Column(Integer, primary_key=True)
    idestudiante = Column(String(45), ForeignKey('estudiante.idestudiante'))
    idasignacion = Column(Integer, ForeignKey('asignacion.idasignacion'))

# Definir el modelo de 'asistencias'
class Asistencia(Base):
    __tablename__ = 'asistencias'

    idasistencia = Column(Integer, primary_key=True)
    idasignacion = Column(Integer, ForeignKey('asignacion.idasignacion'))
    fecha = Column(DateTime, default=datetime.utcnow)

    # Relación con 'Asignacion'
    asignacion = relationship("Asignacion", back_populates="asistencias")



# Crear todas las tablas en la base de datos
Base.metadata.create_all(bind=engine)

# Instanciar la app de FastAPI
app = FastAPI()

# Crear un modelo para las respuestas de Estudiante
class EstudianteBase(BaseModel):
    idestudiante: str
    nombre: str
    apellido: str
    correoin: str
    programa: str
    semestre: int

# Ruta para obtener todos los estudiantes
@app.get("/estudiantes/")
def obtener_estudiantes(skip: int = 0, limit: int = 10):
    db = SessionLocal()
    logger.info(f"Consulta: Obtener estudiantes (skip={skip}, limit={limit})")
    try:
        estudiantes = db.query(Estudiante).offset(skip).limit(limit).all()
        logger.info(f"Resultado: {len(estudiantes)} estudiantes obtenidos")
        return estudiantes
    except SQLAlchemyError as e:
        db.rollback()
        logger.error(f"Error al obtener estudiantes: {e}")
        raise HTTPException(status_code=500, detail="Error al obtener estudiantes")
    finally:
        db.close()

# Ruta para obtener un estudiante por su ID
@app.get("/estudiante/{idestudiante}")
def obtener_estudiante(idestudiante: str):
    db = SessionLocal()
    logger.info(f"Consulta: Obtener estudiante por ID ({idestudiante})")
    try:
        estudiante = db.query(Estudiante).filter(Estudiante.idestudiante == idestudiante).first()
        if estudiante is None:
            logger.warning(f"Estudiante no encontrado: {idestudiante}")
            raise HTTPException(status_code=404, detail="Estudiante no encontrado")
        logger.info(f"Estudiante encontrado: {estudiante.idestudiante}")
        return estudiante
    except SQLAlchemyError as e:
        db.rollback()
        logger.error(f"Error al obtener el estudiante: {e}")
        raise HTTPException(status_code=500, detail="Error al obtener el estudiante")
    finally:
        db.close()

# Ruta para agregar un nuevo estudiante
@app.post("/estudiantes/")
def agregar_estudiante(estudiante: EstudianteBase):
    db = SessionLocal()
    logger.info(f"Consulta: Agregar estudiante ({estudiante.idestudiante})")
    try:
        db_estudiante = Estudiante(**estudiante.dict())
        db.add(db_estudiante)
        db.commit()
        db.refresh(db_estudiante)
        logger.info(f"Estudiante agregado: {db_estudiante.idestudiante}")
        return db_estudiante
    except SQLAlchemyError as e:
        db.rollback()
        logger.error(f"Error al agregar estudiante: {e}")
        raise HTTPException(status_code=500, detail="Error al agregar estudiante")
    finally:
        db.close()

# Ruta para obtener todas las materias
@app.get("/materias/")
def obtener_materias():
    db = SessionLocal()
    logger.info("Consulta: Obtener todas las materias")
    try:
        materias = db.query(Materia).all()
        logger.info(f"Resultado: {len(materias)} materias obtenidas")
        return materias
    except SQLAlchemyError as e:
        db.rollback()
        logger.error(f"Error al obtener materias: {e}")
        raise HTTPException(status_code=500, detail="Error al obtener materias")
    finally:
        db.close()

# Ruta para registrar una asistencia
@app.post("/asistencias/")
def registrar_asistencia(idasignacion: int, fecha: datetime):
    db = SessionLocal()
    logger.info(f"Consulta: Registrar asistencia (idasignacion={idasignacion}, fecha={fecha})")
    try:
        nueva_asistencia = Asistencia(idasignacion=idasignacion, fecha=fecha)
        db.add(nueva_asistencia)
        db.commit()
        db.refresh(nueva_asistencia)
        logger.info(f"Asistencia registrada: {nueva_asistencia.idasistencia}")
        return nueva_asistencia
    except SQLAlchemyError as e:
        db.rollback()
        logger.error(f"Error al registrar la asistencia: {e}")
        raise HTTPException(status_code=500, detail="Error al registrar la asistencia")
    finally:
        db.close()
