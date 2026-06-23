#Stage 1 -Build the JAR(Java Application Runtime) using maven
FROM maven:3.8.4-openjdk-17 AS builder
WORKDIR /app
COPY . .

# Create Jar file using maven
RUN mvn clean install -DskipTests=true

#Stage 2 - Run the JAR file using openjdk
FROM eclipse-temurin:17-jre-alpine
WORKDIR /app
COPY --from=builder /app/target/*.jar /app/expensesapp.jar
CMD ["java", "-jar", "expensesapp.jar"]