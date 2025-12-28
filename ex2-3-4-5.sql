-- EX2
CREATE DATABASE ex2_school_db;
USE ex2_school_db;

CREATE TABLE Student (
    student_id CHAR(10) PRIMARY KEY,
    full_name VARCHAR(50) NOT NULL
);

CREATE TABLE Subject (
    subject_id CHAR(10) PRIMARY KEY,
    subject_name VARCHAR(50) NOT NULL,
    credit INT NOT NULL,
    CONSTRAINT chk_credit CHECK (credit > 0)
);

-- EX3
CREATE TABLE Enrollment (
    student_id CHAR(10) NOT NULL,
    subject_id CHAR(10) NOT NULL,
    enroll_date DATE NOT NULL,
    CONSTRAINT pk_enrollment PRIMARY KEY (student_id, subject_id),
    CONSTRAINT fk_enroll_student FOREIGN KEY (student_id) REFERENCES Student(student_id),
    CONSTRAINT fk_enroll_subject FOREIGN KEY (subject_id) REFERENCES Subject(subject_id)
);

-- EX4
CREATE TABLE Teacher (
    teacher_id CHAR(10) PRIMARY KEY,
    full_name VARCHAR(50) NOT NULL,
    email VARCHAR(50) UNIQUE
);

ALTER TABLE Subject
ADD teacher_id CHAR(10);
ALTER TABLE Subject
ADD CONSTRAINT fk_subject_teacher FOREIGN KEY (teacher_id) REFERENCES Teacher(teacher_id);

-- EX5
CREATE TABLE Score (
    student_id CHAR(10) NOT NULL,
    subject_id CHAR(10) NOT NULL,
    process_score DECIMAL(4,2) NOT NULL,
    final_score DECIMAL(4,2) NOT NULL,

    CONSTRAINT pk_score PRIMARY KEY (student_id, subject_id),
    CONSTRAINT fk_score_student FOREIGN KEY (student_id) REFERENCES Student(student_id),
    CONSTRAINT fk_score_subject FOREIGN KEY (subject_id) REFERENCES Subject(subject_id),
    CONSTRAINT chk_process_score CHECK (process_score BETWEEN 0 AND 10),
    CONSTRAINT chk_final_score CHECK (final_score BETWEEN 0 AND 10)
);