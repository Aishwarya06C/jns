
# CHANGE JAVA VERSION IF REQUIRED
FROM eclipse-temurin:17-jre

# SET WORKING DIRECTORY
WORKDIR /app

# COPY MAVEN GENERATED JAR
COPY target/*.jar app.jar

# COMMAND EXECUTED WHEN CONTAINER STARTS
CMD ["sh", "-c", "echo 'Java application packaged successfully in Docker image'"]
