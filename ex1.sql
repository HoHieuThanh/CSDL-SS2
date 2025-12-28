CREATE DATABASE school_db;
USE school_db;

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
