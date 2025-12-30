# Event Management System (File-Based)

A simple Event Management System built with Java Servlets, JSP, and file-based storage.

## Features
- **File-Based Storage**: No database required. Uses .txt files for persistence.
- **Role-Based Access**: Admin and User roles (Admin manages events, Users register).
- **Event Management**: Create, Read, Update, Delete events.
- **Registration**: Users can browse and register for events.
- **Responsive UI**: Clean interface with modern CSS.

## Project Structure
- `src/main/java`: Backend source code (Models, Services, Controllers).
- `src/main/webapp`: Frontend code (JSP, CSS).
- `data/`: Directory where `.txt` files are stored (users, events, registrations).

## Prerequisites
- Java JDK 17 or higher
- Apache Maven
- Apache Tomcat 10 or 11 (Supports Jakarta EE)

## Setup & Deployment

1. **Build the Project**:
   Open a terminal in the project root and run:
   ```bash
   mvn clean install
   ```
   This will generate a `EventManagementSystem.war` file in the `target/` directory.

2. **Deploy to Tomcat**:
   - Copy the `EventManagementSystem.war` file to your Tomcat's `webapps/` directory.
   - Start Tomcat (`bin/startup.bat` or `bin/startup.sh`).

3. **Data Configuration**:
   - The application is configured to look for data files in: `C:/Users/rajgu/OneDrive/Desktop/devProject/data/`
   - Ensure the `data/` folder exists and contains `users.txt`, `events.txt`.
   - Sample data is already provided in the `data/` folder of this project.

4. **Access the Application**:
   - Open your browser and go to: `http://localhost:8080/EventManagementSystem/`

## Usage
- **Admin Login**:
  - Username: `admin`
  - Password: `admin123`
  - Use this account to create and manage events.

- **User Login**:
  - Username: `user`
  - Password: `user123`
  - Or register a new account on the login page.
