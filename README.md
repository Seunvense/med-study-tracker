# Medical Student Study Tracker API

Week 8 Final Project (Question 2): FastAPI CRUD app for managing students and study sessions.

## Prerequisites

- Python 3.8+
- MySQL (with `med_study_tracker` database from Question 1)
- Postman (for testing)

## Setup

1. Clone repo: `git clone https://github.com/Seunvense/med-study-tracker.git`
2. Navigate: `cd med-study-tracker`
3. Create virtual env: `python -m venv .venv`
4. Activate: `.venv\Scripts\activate` (Windows)
5. Install dependencies: `pip install fastapi uvicorn sqlalchemy mysql-connector-python pydantic`
6. Update `database.py` with your MySQL password.
7. Ensure MySQL database `med_study_tracker` is running (see med_study_tracker.sql).

## Run

- Start server: `uvicorn main:app --reload`
- Access API: http://127.0.0.1:8000/docs (Swagger UI)
- Test endpoints with Postman (see postman_collection.json).

## Endpoints

- **Students**:
  - POST /students/ - Create student
  - GET /students/ - List all students
  - GET /students/{id} - Get student by ID
  - PUT /students/{id} - Update student
  - DELETE /students/{id} - Delete student
- **StudySessions**:
  - POST /study-sessions/ - Create session
  - GET /study-sessions/ - List all sessions
  - GET /study-sessions/{id} - Get session by ID
  - PUT /study-sessions/{id} - Update session
  - DELETE /study-sessions/{id} - Delete session
