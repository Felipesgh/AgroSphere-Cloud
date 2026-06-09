FROM maven:3.9-eclipse-temurin-17 AS build

WORKDIR /app

COPY pom.xml .
COPY .mvn .mvn
COPY mvnw .
COPY mvnw.cmd .
COPY src src

RUN chmod +x mvnw
RUN ./mvnw clean package -DskipTests

FROM eclipse-temurin:17-jre

WORKDIR /app

COPY --from=build /app/target/agrosphere-0.0.1-SNAPSHOT.jar app.jar

RUN useradd -m agrouser

RUN mkdir -p /app/data

RUN chown -R agrouser:agrouser /app

ENV SPRING_PROFILES_ACTIVE=prod

USER agrouser

EXPOSE 8080

ENTRYPOINT ["java","-jar","app.jar"]