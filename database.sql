CREATE DATABASE IF NOT EXISTS recruitment_db;
USE recruitment_db;

CREATE TABLE users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    email VARCHAR(100) UNIQUE,
    password VARCHAR(255),
    role VARCHAR(20)
);

CREATE TABLE recruiters (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    company VARCHAR(100),
    email VARCHAR(100),
    password VARCHAR(255)
);

CREATE TABLE jobs (
    job_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(100),
    company VARCHAR(100),
    location VARCHAR(100),
    salary VARCHAR(50),
    description TEXT
);

CREATE TABLE applications (
    app_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    job_id INT,
    status VARCHAR(50),
    applied_date DATE,
    FOREIGN KEY (user_id) REFERENCES users(id),
    FOREIGN KEY (job_id) REFERENCES jobs(job_id)
);
