# ---------- BUILD STAGE ----------
FROM maven:3.9.2-eclipse-temurin-21-slim AS build

WORKDIR /app

# Copy pom.xml first to leverage Docker cache
COPY pom.xml .
RUN mvn dependency:go-offline -B

# Copy the source code and build
COPY src ./src
RUN mvn clean package -DskipTests -B

# ---------- RUNTIME STAGE ----------
FROM eclipse-temurin:21-jre-jammy

# Create non-root user
RUN addgroup --system appgroup && adduser --system --ingroup appgroup appuser

WORKDIR /opt/app

# Copy jar from build stage
COPY --from=build /app/target/*.jar app.jar

# Use non-root user
USER appuser

EXPOSE 8082

ENTRYPOINT ["java", "-jar", "/opt/app/app.jar", "--server.port=8082"]
