# Spring Boot REST API

A simple and scalable RESTful API built with Spring Boot, demonstrating CRUD operations for user management.

## Prerequisites

- Java 17 or higher
- Maven 3.9.5 or higher
- Docker (optional, for containerized deployment)

## Project Structure

```
spring-boot-api/
├── src/
│   ├── main/
│   │   ├── java/com/example/
│   │   │   ├── SpringBootApiApplication.java    # Main application class
│   │   │   ├── controller/
│   │   │   │   └── UserController.java          # REST endpoints
│   │   │   ├── model/
│   │   │   │   └── User.java                    # User entity
│   │   │   └── repository/
│   │   │       └── UserRepository.java          # Data access layer
│   │   └── resources/
│   │       └── application.properties           # Application configuration
│   └── test/
├── pom.xml                                       # Maven dependencies
├── Dockerfile                                    # Docker configuration
├── docker-compose.yml                            # Docker Compose setup
└── README.md                                     # This file
```

## Installation & Setup

### 1. Clone or Download the Project

```bash
cd d:\Projects\Java\spring
```

### 2. Install Dependencies

```bash
mvn clean install
```

### 3. Build the Application

```bash
mvn clean package
```

## Running the Application

### Option 1: Using Maven

```bash
mvn spring-boot:run
```

The application will start on `http://localhost:8080`

### Option 2: Using Docker

Build the Docker image:

```bash
docker build -t spring-boot-api .
```

Run the container:

```bash
docker run -p 8080:8080 spring-boot-api
```

### Option 3: Using Docker Compose

```bash
docker-compose up
```

## API Endpoints

### Base URL

```
http://localhost:8080/api/users
```

### 1. Get All Users

**Request:**

```bash
curl -X GET http://localhost:8080/api/users
```

**Response:** `200 OK`

```json
[
  {
    "id": 1,
    "name": "John Doe",
    "email": "john@example.com"
  },
  {
    "id": 2,
    "name": "Jane Smith",
    "email": "jane@example.com"
  }
]
```

### 2. Get User by ID

**Request:**

```bash
curl -X GET http://localhost:8080/api/users/1
```

**Response:** `200 OK`

```json
{
  "id": 1,
  "name": "John Doe",
  "email": "john@example.com"
}
```

### 3. Create a New User

**Request:**

```bash
curl -X POST http://localhost:8080/api/users \
  -H "Content-Type: application/json" \
  -d '{"name":"John Doe","email":"john@example.com"}'
```

**Response:** `201 Created`

```json
{
  "id": 1,
  "name": "John Doe",
  "email": "john@example.com"
}
```

### 4. Update a User

**Request:**

```bash
curl -X PUT http://localhost:8080/api/users/1 \
  -H "Content-Type: application/json" \
  -d '{"name":"John Updated","email":"john.updated@example.com"}'
```

**Response:** `200 OK`

```json
{
  "id": 1,
  "name": "John Updated",
  "email": "john.updated@example.com"
}
```

### 5. Delete a User

**Request:**

```bash
curl -X DELETE http://localhost:8080/api/users/1
```

**Response:** `204 No Content`

## Configuration

The application uses an H2 in-memory database for development. Configuration is in [src/main/resources/application.properties](src/main/resources/application.properties):

```properties
spring.application.name=spring-boot-api
spring.datasource.url=jdbc:h2:mem:testdb
spring.datasource.driverClassName=org.h2.Driver
spring.datasource.username=sa
spring.datasource.password=
spring.jpa.database-platform=org.hibernate.dialect.H2Dialect
spring.jpa.hibernate.ddl-auto=update
spring.h2.console.enabled=true
server.port=8080
```

### Access H2 Console

When the application is running, access the H2 console at:

```
http://localhost:8080/h2-console
```

## Logging

Enable debug logging by updating `application.properties`:

```properties
logging.level.org.springframework.web=DEBUG
logging.level.com.example=DEBUG
```

## Technologies Used

- **Framework:** Spring Boot 3.1.5
- **Language:** Java 17
- **Build Tool:** Maven 3.9.5
- **Database:** H2 (in-memory)
- **ORM:** Spring Data JPA & Hibernate
- **Container:** Docker & Docker Compose

## Dependencies

- spring-boot-starter-web
- spring-boot-starter-data-jpa
- h2 (runtime)
- spring-boot-starter-test

## Troubleshooting

### Port 8080 already in use

Change the port in `application.properties`:

```properties
server.port=8081
```

### Maven build fails

Clear Maven cache:

```bash
mvn clean
mvn install
```

### Docker build issues

Ensure Docker is running and you have sufficient disk space.

## License

This project is licensed under the MIT License.

## Author

Created on January 1, 2026
