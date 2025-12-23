# Vehicle Rental Management System

## Project Overview
This is a **Vehicle Rental Management System** database project built using **PostgreSQL**.  
It includes tables for **users, vehicles, and bookings**, and demonstrates basic **SQL queries, joins, and aggregations**.

## Database Structure
1. **users**: Stores customer and admin information  
   - `id` (Primary Key)  
   - `name`  
   - `email` (Unique)  
   - `password`  
   - `role`  
   - `phone`

2. **vehicle**: Stores vehicles available for rent  
   - `id` (Primary Key)  
   - `v_name`  
   - `type`  
   - `model`  
   - `registration` (Unique)  
   - `rental_price`  
   - `availability`

3. **bookings**: Stores booking details  
   - `id` (Primary Key)  
   - `user_id` (Foreign Key → users.id)  
   - `v_id` (Foreign Key → vehicle.id)  
   - `start_date`  
   - `end_date`  
   - `total_cost`  
   - `booking_status`

## Sample Queries
1. **List all bookings with user and vehicle names**
```sql
SELECT bookings.id AS booking_id, name, v_name
FROM users
JOIN bookings ON bookings.user_id = users.id
JOIN vehicle ON bookings.v_id = vehicle.id;


## ERD

- https://drawsql.app/teams/opar2043/diagrams/vehicle-rental-system

## Viva Video

- https://drive.google.com/file/d/1BF1cKHtXjpxu2S3naBIdL26Q1Ec5q5Ow/view?usp=drivesdk