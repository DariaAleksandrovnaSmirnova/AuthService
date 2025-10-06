FROM openjdk:21-jdk-slim
./gradlew clean buildWORKDIR /app
COPY build/libs/*.jar app.jar
EXPOSE 8081
ENTRYPOINT ["java", "-jar", "app.jar"]