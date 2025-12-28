CREATE DATABASE school_management_db;
USE school_management_db;

CREATE TABLE Class (
    class_id INT PRIMARY KEY,
    class_name VARCHAR(50) NOT NULL,
    school_year INT NOT NULL
);

CREATE TABLE Student (
    student_id CHAR(10) PRIMARY KEY,
    full_name VARCHAR(50) NOT NULL,
    date_of_birth DATE,
    class_id INT NOT NULL,
	CONSTRAINT fk_student_class FOREIGN KEY (class_id) REFERENCES Class(class_id)
);

CREATE TABLE Teacher (
    teacher_id CHAR(10) PRIMARY KEY,
    full_name VARCHAR(50) NOT NULL,
    email VARCHAR(50) UNIQUE
);

CREATE TABLE Subject (
    subject_id CHAR(10) PRIMARY KEY,
    subject_name VARCHAR(50) NOT NULL,
    credit INT NOT NULL,
    teacher_id CHAR(10),

    CONSTRAINT chk_credit CHECK (credit > 0),
    CONSTRAINT fk_subject_teacher FOREIGN KEY (teacher_id) REFERENCES Teacher(teacher_id)
);

CREATE TABLE Enrollment (
    student_id CHAR(10) NOT NULL,
    subject_id CHAR(10) NOT NULL,
    enroll_date DATE NOT NULL,

    CONSTRAINT pk_enrollment PRIMARY KEY (student_id, subject_id),
    CONSTRAINT fk_enroll_student FOREIGN KEY (student_id) REFERENCES Student(student_id),
    CONSTRAINT fk_enroll_subject FOREIGN KEY (subject_id) REFERENCES Subject(subject_id)
);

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
