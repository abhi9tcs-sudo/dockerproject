# ---------- BUILD STAGE ----------
FROM maven:3.9.2-openjdk-17-slim AS build

WORKDIR /app

# Copy pom.xml first to cache dependencies
COPY pom.xml .
RUN mvn dependency:go-offline -B

# Copy source code and build jar
COPY src ./src
RUN mvn clean package -DskipTests -B

# ---------- RUNTIME STAGE ----------
FROM eclipse-temurin:17-jre-jammy

# Create non-root user
RUN addgroup --system appgroup && adduser --system --ingroup appgroup appuser

WORKDIR /opt/app

# Copy jar from build stage
COPY --from=build /app/target/*.jar app.jar

# Use non-root user
USER nobody

EXPOSE 8080

ENTRYPOINT ["java", "-jar", "/opt/app/app.jar", "--server.port=8080"]
