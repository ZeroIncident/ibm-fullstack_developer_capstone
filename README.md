# Best Car Dealership Review App

## Project Description

A full-stack web application built with Django (backend) and React (frontend) that allows users to browse car dealerships, read reviews, and submit their own reviews. The application includes sentiment analysis on reviews, user authentication, and a CI/CD pipeline with GitHub Actions.

## Team

- Project: Best Car Dealership Review App
- Framework: Django 4.x + React 18
- Database: SQLite (development)

## Features

- Browse car dealerships by state
- View dealer details and customer reviews
- Submit reviews with sentiment analysis
- User authentication (register, login, logout)
- Admin panel for managing dealers, cars, and reviews
- CI/CD with GitHub Actions
- Cloud deployment

## Tech Stack

| Technology | Purpose |
|---|---|
| Django | Backend API & server |
| React | Frontend UI |
| SQLite | Development database |
| GitHub Actions | CI/CD pipeline |

## Setup Instructions

1. Clone the repository
2. Install Python dependencies: `pip install -r requirements.txt`
3. Run migrations: `python manage.py migrate`
4. Create superuser: `python manage.py createsuperuser`
5. Start server: `python manage.py runserver`
