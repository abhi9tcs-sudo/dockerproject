# build stage
FROM maven:3.9.2-openjdk-17-slim AS build
WORKDIR /app
COPY pom.xml .
COPY src ./src
# download dependencies and build
RUN mvn -B -DskipTests package

# runtime stage
FROM eclipse-temurin:17-jre-jammy
ARG JAR_FILE=/app/target/*.jar
# create non-root user
RUN addgroup --system appgroup && adduser --system --ingroup appgroup appuser
WORKDIR /opt/app
# copy jar from build
COPY --from=build /app/target/*.jar app.jar
# use non-root user
USER appuser
EXPOSE 8080
ENTRYPOINT ["java","-jar","/opt/app/app.jar","--server.port=8080"]
