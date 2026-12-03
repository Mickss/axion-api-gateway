FROM maven:3.9-eclipse-temurin-21 AS build
WORKDIR /workspace
COPY . .
RUN mvn -B -DskipTests package

FROM eclipse-temurin:21-jre
WORKDIR /app
COPY --from=build /workspace/target/axion-api-gateway-0.0.1-SNAPSHOT.jar ./app.jar
EXPOSE 24001
ENTRYPOINT ["java", "-jar", "app.jar", "-port", "24001"]
