# University Management System

## Problem Statement

Manage students, courses,
faculty and enrollments.

------------------------------------------------

## Student

student_id
name
branch

------------------------------------------------

## Faculty

faculty_id
faculty_name

------------------------------------------------

## Course

course_id
course_name
credits

------------------------------------------------

## Enrollment

enrollment_id
student_id
course_id

------------------------------------------------

## Relationships

Student -> Enrollment

1 : Many

Course -> Enrollment

1 : Many

Faculty -> Course

1 : Many

------------------------------------------------

## Queries

Topper Student

Course Wise Students

Faculty Workload

Student GPA

Pass Percentage