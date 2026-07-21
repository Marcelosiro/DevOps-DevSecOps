# syntax=docker/dockerfile:1

# stage 1 - build
FROM eclipse-temurin:17-jdk AS builder

# install git
RUN apt-get update && apt-get install -y git curl

# set env variable
ARG TOKEN
ENV TOKEN=$TOKEN

# clone repo
RUN git clone "https://x-access-token:${TOKEN}@github.com/devops2526-1251995-1252009/devops2526-1251995-1252009.git"  && \
    cd devops2526-1251995-1252009 && \
    git switch CA4-part2

WORKDIR /devops2526-1251995-1252009/CA2/CA2-part2/app

RUN ../gradlew bootJar

# stage 2 - Runtime
FROM alpine:3.20 AS runtime

RUN apk add --no-cache openjdk17-jre

COPY --from=builder /devops2526-1251995-1252009/CA2/CA2-part2/app/build/libs/app-1.0.0.jar .

EXPOSE 8080

CMD ["java", "-jar", "./app-1.0.0.jar"]