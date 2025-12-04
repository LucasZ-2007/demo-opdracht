# Build stage: gebruik Maven met JDK 21
FROM maven:3.9-eclipse-temurin-21 AS builder
# Stel de werkdirectory in
WORKDIR /app
# Kopieer eerst de pom.xml en download dependencies (sneller door cache)
COPY pom.xml .
RUN mvn -q dependency:go-offline
# Kopieer nu de volledige broncode en bouw de JAR
COPY src ./src
RUN mvn -q clean package -DskipTests
# Runtime stage: gebruik kleine, veilige JRE
FROM eclipse-temurin:21-jre
# Stel de werkdirectory in
WORKDIR /app
# Kopieer alleen de JAR uit de builder stage
COPY --from=builder /app/target/*.jar app.jar
# Niet als root draaien (veiligheid)
RUN useradd -r -s /bin/false spring
USER spring
# Expose de poort (optioneel, documentatief)
EXPOSE 8080
# Start de app
ENTRYPOINT ["java", "-jar", "app.jar"]