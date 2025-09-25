-- Medical Student Study Tracker - MySQL Schema (Week 8 Question 1)
-- Database for tracking study sessions, notes, quizzes in med school subjects
CREATE DATABASE IF NOT EXISTS med_study_tracker;
USE med_study_tracker;
-- Table 1: Students (one student per user; tracks personal info)
CREATE TABLE students (
  student_id INT AUTO_INCREMENT PRIMARY KEY,
  full_name VARCHAR(100) NOT NULL,
  email VARCHAR(100) UNIQUE NOT NULL,
  enrollment_year YEAR NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
-- Table 2: Subjects (e.g., Anatomy; one-to-many with topics)
CREATE TABLE subjects (
  subject_id INT AUTO_INCREMENT PRIMARY KEY,
  subject_name VARCHAR(100) NOT NULL UNIQUE,
  description TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
-- Table 3: Topics (e.g., Cardiovascular; many-to-many with notes via junction)
CREATE TABLE topics (
  topic_id INT AUTO_INCREMENT PRIMARY KEY,
  subject_id INT NOT NULL,
  topic_name VARCHAR(100) NOT NULL,
  description TEXT,
  FOREIGN KEY (subject_id) REFERENCES subjects(subject_id) ON DELETE CASCADE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
-- Table 4: StudySessions (logs sessions; one-to-many with quizzes, belongs to student)
CREATE TABLE study_sessions (
  session_id INT AUTO_INCREMENT PRIMARY KEY,
  student_id INT NOT NULL,
  topic_id INT NOT NULL,
  session_date DATE NOT NULL,
  duration_minutes INT NOT NULL CHECK (duration_minutes > 0),
  notes_summary TEXT,
  FOREIGN KEY (student_id) REFERENCES students(student_id) ON DELETE CASCADE,
  FOREIGN KEY (topic_id) REFERENCES topics(topic_id) ON DELETE CASCADE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
-- Table 5: Quizzes (self-tests; one-to-one with sessions for scores)
CREATE TABLE quizzes (
  quiz_id INT AUTO_INCREMENT PRIMARY KEY,
  session_id INT UNIQUE NOT NULL,
  score_percentage DECIMAL(5, 2) CHECK (
    score_percentage BETWEEN 0 AND 100
  ),
  quiz_date DATE NOT NULL,
  FOREIGN KEY (session_id) REFERENCES study_sessions(session_id) ON DELETE CASCADE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
-- Table 6: Notes (study notes; many-to-many with topics via junction table)
CREATE TABLE notes (
  note_id INT AUTO_INCREMENT PRIMARY KEY,
  student_id INT NOT NULL,
  note_title VARCHAR(200) NOT NULL,
  note_content TEXT NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (student_id) REFERENCES students(student_id) ON DELETE CASCADE
);
-- Junction Table for Many-to-Many: Notes to Topics
CREATE TABLE notes_topics (
  note_id INT NOT NULL,
  topic_id INT NOT NULL,
  PRIMARY KEY (note_id, topic_id),
  FOREIGN KEY (note_id) REFERENCES notes(note_id) ON DELETE CASCADE,
  FOREIGN KEY (topic_id) REFERENCES topics(topic_id) ON DELETE CASCADE
);
-- Sample Data (for testing)
INSERT INTO students (full_name, email, enrollment_year)
VALUES (
    'Adenuga Joshua',
    'Ajoshua248604@ui.edu.ng',
    2025
  );
INSERT INTO subjects (subject_name, description)
VALUES ('Anatomy', 'Human body structure and systems'),
  ('Pharmacology', 'Drug actions and uses');
INSERT INTO topics (subject_id, topic_name, description)
VALUES (
    1,
    'Cardiovascular System',
    'Heart and blood vessels'
  ),
  (
    2,
    'Antibiotics',
    'Drug classifications and mechanisms'
  );
INSERT INTO study_sessions (
    student_id,
    topic_id,
    session_date,
    duration_minutes,
    notes_summary
  )
VALUES (
    1,
    1,
    '2025-09-20',
    120,
    'Reviewed heart anatomy'
  );
INSERT INTO quizzes (session_id, score_percentage, quiz_date)
VALUES (1, 85.50, '2025-09-20');
INSERT INTO notes (student_id, note_title, note_content)
VALUES (1, 'Cardio Notes', 'Detailed heart valves...');
INSERT INTO notes_topics (note_id, topic_id)
VALUES (1, 1);