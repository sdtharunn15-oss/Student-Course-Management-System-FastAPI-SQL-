from fastapi import FastAPI
import models
from database import engine
from routes.student import router as student_router
from routes import student, course, enrollment

models.Base.metadata.create_all(bind=engine)

app = FastAPI()

app.include_router(student.router, prefix="/students")
app.include_router(course.router, prefix="/courses")
app.include_router(enrollment.router, prefix="/enrollments")