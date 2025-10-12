from fastapi import FastAPI, Depends, HTTPException
from sqlalchemy.orm import Session
from typing import List
import models
import schemas
from database import get_db
from models import Student as StudentModel, StudySession
from schemas import Student, StudentCreate, StudySession, StudySessionCreate


app = FastAPI(title="Medical Student Study Tracker API")

# CRUD for Students

@app.post("/students/", response_model=schemas.Student)
def create_student(student: StudentCreate, db: Session = Depends(get_db)):
    db_student = db.query(StudentModel).filter(StudentModel.email == student.email).first()
    if db_student:
        raise HTTPException(status_code=400, detail="Email already exists")
    new_student = StudentModel(**student.dict())  # ✅ use the model here
    db.add(new_student)                           # ✅ add this line (you forgot it)
    db.commit()
    db.refresh(new_student)
    return new_student


@app.get("/students/", response_model=List[Student])
def read_students(db: Session = Depends(get_db)):
    return db.query(models.Student).all()

@app.get("/students/{student_id}", response_model=Student)
def read_student(student_id: int, db: Session = Depends(get_db)):
    student = db.query(models.Student).filter(models.Student.student_id == student_id).first()
    if not student:
        raise HTTPException(status_code=404, detail="Student not found")
    return student

@app.put("/students/{student_id}", response_model=Student)
def update_student(student_id: int, student: StudentCreate, db: Session = Depends(get_db)):
    db_student = db.query(models.Student).filter(models.Student.student_id == student_id).first()
    if not db_student:
        raise HTTPException(status_code=404, detail="Student not found")
    for key, value in student.dict().items():
        setattr(db_student, key, value)
    db.commit()
    db.refresh(db_student)
    return db_student

@app.delete("/students/{student_id}")
def delete_student(student_id: int, db: Session = Depends(get_db)):
    student = db.query(models.Student).filter(models.Student.student_id == student_id).first()
    if not student:
        raise HTTPException(status_code=404, detail="Student not found")
    db.delete(student)
    db.commit()
    return {"detail": "Student deleted"}

# CRUD for StudySessions
@app.post("/study-sessions/", response_model=StudySession)
def create_session(session: StudySessionCreate, db: Session = Depends(get_db)):
    db_session = StudySession(**session.dict())
    db.add(db_session)
    db.commit()
    db.refresh(db_session)
    return db_session

@app.get("/study-sessions/", response_model=List[StudySession])
def read_sessions(db: Session = Depends(get_db)):
     return db.query(models.StudySession).all()

@app.get("/study-sessions/{session_id}", response_model=StudySession)
def read_session(session_id: int, db: Session = Depends(get_db)):
 session = db.query(models.StudySession).filter(models.StudySession.session_id == session_id).first()
 if not session:
        raise HTTPException(status_code=404, detail="Session not found")
 return session

@app.put("/study-sessions/{session_id}", response_model=StudySession)
def update_session(session_id: int, session: StudySessionCreate, db: Session = Depends(get_db)):
    db_session = db.query(models.StudySession).filter(models.StudySession.session_id == session_id).first()
    if not db_session:
        raise HTTPException(status_code=404, detail="Session not found")
    for key, value in session.dict().items():
        setattr(db_session, key, value)
    db.commit()
    db.refresh(db_session)
    return db_session

@app.delete("/study-sessions/{session_id}")
def delete_session(session_id: int, db: Session = Depends(get_db)):
    session = db.query(models.StudySession).filter(models.StudySession.session_id == session_id).first()
    if not session:
        raise HTTPException(status_code=404, detail="Session not found")
    db.delete(session)
    db.commit()
    return {"detail": "Session deleted"}