from fastapi import APIRouter, Depends
from sqlalchemy.orm import Session
from database import get_db
import models, schemas

router = APIRouter()

@router.post("/")
def enroll_student(enroll: schemas.EnrollmentCreate, db: Session = Depends(get_db)):

    existing = db.query(models.Enrollment).filter(
        models.Enrollment.student_id == enroll.student_id,
        models.Enrollment.course_id == enroll.course_id
    ).first()

    if existing:
        return {"message": "Already enrolled"}

    new_enroll = models.Enrollment(**enroll.dict())
    db.add(new_enroll)
    db.commit()
    db.refresh(new_enroll)
    return new_enroll


@router.get("/")
def get_enrollments(db: Session = Depends(get_db)):
    return db.query(models.Enrollment).all()

@router.get("/student/{student_id}")
def get_student_enrollments(student_id: int, db: Session = Depends(get_db)):
    enrollments = db.query(models.Enrollment).filter(
        models.Enrollment.student_id == student_id
    ).all()

    return enrollments