# syntax=docker/dockerfile:1
FROM alpine:3.20

# install dependencies
RUN apk update && apk add openjdk17-jre

COPY ./basic_demo-0.1.0.jar .

WORKDIR .

EXPOSE 59001

CMD ["java", "-cp", "./basic_demo-0.1.0.jar", "basic_demo.ChatServerApp", "59001"]

