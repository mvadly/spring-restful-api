# Stage 1: Build the application
FROM docker.io/maven:3.9.5-eclipse-temurin-17 AS builder
WORKDIR /app
COPY pom.xml .
RUN mvn dependency:go-offline
COPY src ./src
RUN mvn clean package -DskipTests

# Stage 2: Run the application
FROM docker.io/eclipse-temurin:17-jre-alpine
WORKDIR /app
COPY --from=builder /app .

EXPOSE 8080
ENTRYPOINT ["java", "-jar", "target/spring-boot-api-1.0.0.jar"]
