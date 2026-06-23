# --- Stage 1: Build the Java application using Maven ---
FROM maven:3.8.5-openjdk-17 AS build
WORKDIR /app
# Copy the source code and the maven configuration file
COPY pom.xml .
COPY src ./src
# Compile and package the application, skipping tests to make it faster for now
RUN mvn clean package -DskipTests

# --- Stage 2: Create the lightweight execution container ---
FROM eclipse-temurin:17-jdk
WORKDIR /app
# Copy the compiled .jar file from Stage 1 into Stage 2
COPY --from=build /app/target/*.jar app.jar
# Expose port 8080 (the default port for Spring Boot)
EXPOSE 8080
# Run the application
ENTRYPOINT ["java", "-jar", "app.jar"]