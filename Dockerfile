FROM eclipse-temurin:17-jdk AS build
WORKDIR /workspace
COPY .mvn/ .mvn/
COPY mvnw pom.xml ./
COPY src/ src/
RUN sh ./mvnw -B -DskipTests package

FROM eclipse-temurin:17-jre
WORKDIR /app
COPY --from=build /workspace/target/hexora-beta-1.0.0.jar /app/hexora.jar
USER 10001:10001
ENTRYPOINT ["java", "-jar", "/app/hexora.jar"]
