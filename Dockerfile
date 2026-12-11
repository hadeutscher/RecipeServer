FROM amazoncorretto:25.0.5-alpine AS build
WORKDIR /src
COPY gradlew build.gradle.kts settings.gradle.kts gradle.properties ./
COPY gradle ./gradle
COPY src ./src
RUN ./gradlew --no-daemon buildFatJar

FROM amazoncorretto:25.0.5-alpine AS runtime
WORKDIR /
COPY --from=build /src/build/libs/fat.jar /app/fat.jar
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "/app/fat.jar"]
