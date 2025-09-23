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

# Sesión de base de datos
SessionLocal = sessionmaker(autocommit=False, autoflush=False, bind=engine)


class Estudiante(Base):
    __tablename__ = 'estudiante'

    idestudiante = Column(String(45), primary_key=True)
    nombre = Column(String(100))
    apellido = Column(String(100))
    correoins = Column(String(100))  # Aquí debe coincidir con la base
    programa = Column(String(100))
    semestre = Column(Integer)


class Profesor(Base):
    __tablename__ = 'profesor'

    cedulaprofe = Column(Integer, primary_key=True)  # Coincide con la base
    nombre = Column(String(100))
    apellido = Column(String(100))

    asignaciones = relationship("Asignacion", back_populates="profesor")


class Materia(Base):
    __tablename__ = 'materias'

    idmateria = Column(Integer, primary_key=True)
    nombremateria = Column(String(100))

    asignaciones = relationship("Asignacion", back_populates="materia")


class Asignacion(Base):
    __tablename__ = 'asignacion'

    idasignacion = Column(Integer, primary_key=True)
    idmateria = Column(Integer, ForeignKey('materias.idmateria'))
    cedulaprofe = Column(Integer, ForeignKey('profesor.cedulaprofe'))

    materia = relationship("Materia", back_populates="asignaciones")
    profesor = relationship("Profesor", back_populates="asignaciones")
    asistencias = relationship("Asistencia", back_populates="asignacion")


class Inscripcion(Base):
    __tablename__ = 'inscripcion'

    idinscripcion = Column(Integer, primary_key=True)
    idestudiante = Column(String(45), ForeignKey('estudiante.idestudiante'))
    idasignacion = Column(Integer, ForeignKey('asignacion.idasignacion'))

    estudiante = relationship("Estudiante")
    asignacion = relationship("Asignacion")


class Asistencia(Base):
    __tablename__ = 'asistencias'

    idasistencia = Column(Integer, primary_key=True)
    idasignacion = Column(Integer, ForeignKey('asignacion.idasignacion'))
    fecha = Column(DateTime, default=datetime.utcnow)
    idinscripcion = Column(Integer, ForeignKey('inscripcion.idinscripcion'))

    asignacion = relationship("Asignacion", back_populates="asistencias")
    inscripcion = relationship("Inscripcion")


app = FastAPI()


class EstudianteBase(BaseModel):
    idestudiante: str
    nombre: str
    apellido: str
    correoins: str
    programa: str
    semestre: int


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


@app.post("/asistencias/")
def registrar_asistencia(idasignacion: int, idinscripcion: int, fecha: datetime = None):
    db = SessionLocal()
    if fecha is None:
        fecha = datetime.utcnow()
    logger.info(f"Consulta: Registrar asistencia (idasignacion={idasignacion}, idinscripcion={idinscripcion}, fecha={fecha})")
    try:
        nueva_asistencia = Asistencia(idasignacion=idasignacion, idinscripcion=idinscripcion, fecha=fecha)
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
