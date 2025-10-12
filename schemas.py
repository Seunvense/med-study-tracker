from pydantic import BaseModel
from datetime import date

class StudentBase(BaseModel):
    full_name: str
    email: str
    enrollment_year: int

class StudentCreate(StudentBase):
    pass

class Student(StudentBase):
    student_id: int
    class Config:
        orm_mode = True

class StudySessionBase(BaseModel):
    student_id: int
    topic_id: int
    session_date: date
    duration_minutes: int
    notes_summary: str | None = None

class StudySessionCreate(StudySessionBase):
    pass

class StudySession(StudySessionBase):
    session_id: int
    class Config:
        orm_mode = True