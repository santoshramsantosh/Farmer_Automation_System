# Farmer Automation System

## Overview
The Farmer Automation System is a web-based platform that connects farmers, laborers, and customers to manage agricultural products, labor jobs, orders, and communication efficiently. It provides easy-to-use dashboards tailored for all user roles.

## Features
- Multi-role user management (Farmers, Labour, Customers, Admin)
- Product listing and management (seeds, fertilizers)
- Labour job posting and application system
- Order placement, cart, and checkout process for customers
- Real-time chat between users
- Agreement generation between farmers and customers
- Notifications system for order and job updates
- Admin control panel to manage users, products, orders, and system reports

## Technology Stack
- Backend: PHP (mysqli)
- Database: MySQL
- Frontend: HTML5, CSS3, JavaScript
- Email: PHPMailer (for sending agreements and notifications)

## Setup Instructions

### Requirements
- Web server (Apache, Nginx, etc.) with PHP support
- MySQL/MariaDB database
- Composer (for installing PHP dependencies like PHPMailer)

### Steps

1. Clone or download the project files to your web root directory.
2. Create a MySQL database named `farmer_automation` (or rename as desired).
3. Import the database schema and initial data from `farmer_automation.sql` using phpMyAdmin or command line:
4. Update database connection settings in `db/config.php` with your MySQL credentials.
5. Install PHP dependencies using Composer:
6. Configure SMTP settings in `agreements/send_email.php` for sending emails.
7. Set proper file permissions for `uploads/` directory to allow file uploads.
8. Access the system via your browser. Use the Admin login to manage the system.

## Default Admin Account
- Email: admin@example.com
- Password: admin123
Email:amma@example.com
password:amma

_(Change default password after first login.)_

## Project Structure

Brief overview of key folders:
- `auth/` — User authentication and registration
- `farmer/` — Farmer dashboards and product management
- `labour/` — Labour job viewing and application
- `customer/` — Product browsing, cart, and orders
- `admin/` — System management and reporting
- `assets/` — CSS, JS, images
- `uploads/` — Media uploads for users and products
- `db/` — Database configuration
- `includes/` — Reusable code files like header, footer, functions

## Contribution
Pull requests and contributions are welcome!

## License
This project is for educational/demo purposes. No license provided.

