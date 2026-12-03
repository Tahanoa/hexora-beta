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
# Render provides a postgres URI. JDBC takes the host and database separately
# from the credentials, which are supplied through Spring's environment.
CMD ["sh", "-ec", "if [ -z \"$DATABASE_URL\" ] && [ -n \"$RENDER_POSTGRES_URL\" ]; then export DATABASE_URL=\"jdbc:postgresql://${RENDER_POSTGRES_URL##*@}\"; fi; exec java -XX:MaxRAMPercentage=55.0 -jar /app/hexora.jar"]
