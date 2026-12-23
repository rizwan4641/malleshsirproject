# Stage 1: Build Spring Boot JAR (Java 8)
FROM maven:3.9-eclipse-temurin-8 AS build
WORKDIR /home/app
COPY pom.xml .
COPY src ./src
RUN mvn clean package -DskipTests

# Stage 2: Lean Java 8 Runtime
FROM eclipse-temurin:8-jre-alpine
WORKDIR /app
COPY --from=build /home/app/target/*.jar /app/app.jar
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "/app/app.jar"]