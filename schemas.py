from pydantic import BaseModel

# Student
class StudentCreate(BaseModel):
    name: str
    email: str
    age: int


# Course
class CourseCreate(BaseModel):
    title: str
    description: str


# Enrollment
class EnrollmentCreate(BaseModel):
    student_id: int
    course_id: int