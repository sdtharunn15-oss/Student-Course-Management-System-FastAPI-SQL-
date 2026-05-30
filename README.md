Student Course Management System

## Objective
A FastAPI-based backend application to manage students, courses, and enrollments using MySQL and SQLAlchemy.


## Tech Stack

- Python 3.x
- FastAPI
- SQLAlchemy
- Pydantic
- MySQL
- Uvicorn



## Project Features

### Student Management
- Add Student
- View All Students
- View Student by ID
- Update Student Details
- Delete Student

### Course Management
- Add Course
- View All Courses
- Update Course Details
- Delete Course

### Enrollment Management
- Enroll Student in Course
- View All Enrollments
- View Student Enrollments
- Prevent Duplicate Enrollment


## Database Tables

### Students

| Column | Type |
|----------|----------|
| id | Integer |
| name | String |
| email | String |
| age | Integer |

### Courses

| Column | Type |
|----------|----------|
| id | Integer |
| title | String |
| description | String |

### Enrollments

| Column | Type |
|----------|----------|
| id | Integer |
| student_id | Integer |
| course_id | Integer |



## API Endpoints

### Students

| Method | Endpoint | Description |
|----------|----------|----------|
| POST | /students/ | Create Student |
| GET | /students/ | Get All Students |
| GET | /students/{student_id} | Get Student By ID |
| PUT | /students/{student_id} | Update Student |
| DELETE | /students/{student_id} | Delete Student |

### Courses

| Method | Endpoint | Description |
|----------|----------|----------|
| POST | /courses/ | Create Course |
| GET | /courses/ | Get All Courses |
| PUT | /courses/{course_id} | Update Course |
| DELETE | /courses/{course_id} | Delete Course |

### Enrollments

| Method | Endpoint | Description |
|----------|----------|----------|
| POST | /enrollments/ | Enroll Student |
| GET | /enrollments/ | Get All Enrollments |
| GET | /enrollments/student/{student_id} | Get Student Enrollments |



