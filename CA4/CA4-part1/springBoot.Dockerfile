# syntax=docker/dockerfile:1
FROM ubuntu:22.04

# install dependencies
RUN apt-get update && apt-get install -y git openjdk-17-jdk

# set env variable
ARG TOKEN
ENV TOKEN=$TOKEN

# clone repo
RUN git clone "https://x-access-token:${TOKEN}@github.com/devops2526-1251995-1252009/devops2526-1251995-1252009.git" && \
    cd devops2526-1251995-1252009 && \
    git switch CA2-part2

WORKDIR /devops2526-1251995-1252009/CA2/CA2-part2

EXPOSE 8080

CMD ["./gradlew", "bootRun"]

