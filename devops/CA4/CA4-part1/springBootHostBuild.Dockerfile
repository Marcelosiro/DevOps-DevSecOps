# syntax=docker/dockerfile:1
FROM alpine:3.20

# install dependencies
RUN apk update && apk add --no-cache openjdk17-jre

COPY ./app-1.0.0.jar .

EXPOSE 8080

CMD ["java", "-jar", "./app-1.0.0.jar"]

