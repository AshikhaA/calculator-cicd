FROM eclipse-temurin:17
WORKDIR /app
COPY target/*.jar calculator.jar
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "calculator.jar"]