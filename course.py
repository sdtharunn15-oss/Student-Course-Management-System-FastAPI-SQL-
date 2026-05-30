from fastapi import APIRouter, Depends, HTTPException
from sqlalchemy.orm import Session

from database import get_db
import models, schemas

router = APIRouter()

# CREATE
@router.post("/")
def create_course(course: schemas.CourseCreate, db: Session = Depends(get_db)):
    db_course = models.Course(**course.dict())
    db.add(db_course)
    db.commit()
    db.refresh(db_course)
    return db_course


# READ ALL
@router.get("/")
def get_courses(db: Session = Depends(get_db)):
    return db.query(models.Course).all()


# UPDATE
@router.put("/{course_id}")
def update_course(course_id: int, course: schemas.CourseCreate, db: Session = Depends(get_db)):
    db_course = db.query(models.Course).filter(models.Course.id == course_id).first()

    if not db_course:
        raise HTTPException(status_code=404, detail="Course not found")

    db_course.title = course.title
    db_course.description = course.description

    db.commit()
    db.refresh(db_course)
    return db_course


# DELETE
@router.delete("/{course_id}")
def delete_course(course_id: int, db: Session = Depends(get_db)):
    db_course = db.query(models.Course).filter(models.Course.id == course_id).first()

    if not db_course:
        raise HTTPException(status_code=404, detail="Course not found")

    db.delete(db_course)
    db.commit()
    return {"message": "Course deleted successfully"}