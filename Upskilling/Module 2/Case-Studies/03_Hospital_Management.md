# Hospital Management System

## Problem Statement

Manage patients, doctors,
appointments and billing.

------------------------------------------------

## Doctor

doctor_id
doctor_name
specialization

------------------------------------------------

## Patient

patient_id
patient_name
gender
age

------------------------------------------------

## Appointment

appointment_id
doctor_id
patient_id
appointment_date

------------------------------------------------

## Medicine

medicine_id
medicine_name
price

------------------------------------------------

## Billing

bill_id
patient_id
amount

------------------------------------------------

## Relationships

Doctor -> Appointment

1 : Many

Patient -> Appointment

1 : Many

Patient -> Billing

1 : Many

------------------------------------------------

## Queries

Most Busy Doctor

Today's Appointments

Patient History

Revenue Per Doctor

Department Wise Revenue