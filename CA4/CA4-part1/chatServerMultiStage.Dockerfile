# syntax=docker/dockerfile:1

# stage 1 - build
FROM eclipse-temurin:17-jdk AS builder

# install git
RUN apt-get update && apt-get install -y git

# set env variable
ARG TOKEN
ENV TOKEN=$TOKEN

# clone repo
RUN git clone "https://x-access-token:${TOKEN}@github.com/devops2526-1251995-1252009/devops2526-1251995-1252009.git"

WORKDIR /devops2526-1251995-1252009/CA2/CA2-part1/gradle_basic_demo

RUN ./gradlew jar

# stage 2 - Runtime
FROM alpine:3.20

RUN apk update && apk add --no-cache openjdk17-jre

COPY --from=builder /devops2526-1251995-1252009/CA2/CA2-part1/gradle_basic_demo/build/libs/basic_demo-0.1.0.jar .

EXPOSE 59001

CMD ["java", "-cp", "./basic_demo-0.1.0.jar", "basic_demo.ChatServerApp", "59001"]