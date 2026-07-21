# syntax=docker/dockerfile:1

# Use a lightweight JDK
FROM alpine:3.20

# Install Java, wget, and netcat (Alpine uses apk, not apt)
RUN apk update && apk add --no-cache \
    openjdk17-jre \
    wget \
    netcat-openbsd

# Create directory for H2
RUN mkdir -p h2/opt/h2-data

# Set the working directory
WORKDIR /h2

# Download H2 jar from Maven Central
RUN wget -O h2.jar https://repo1.maven.org/maven2/com/h2database/h2/2.2.222/h2-2.2.222.jar

# Expose TCP server and H2 console port
EXPOSE 9092
EXPOSE 8082

# Command: first force-create the DB file if necessary, then start TCP server
CMD sh -c "\
if [ ! -f /h2-data/payroll.mv.db ]; then \
    echo 'Pre-creating payroll database'; \
    java -cp h2.jar org.h2.tools.RunScript -url jdbc:h2:/h2-data/payroll -user sa -password '' -script /dev/null; \
fi; \
java -cp h2.jar org.h2.tools.Server \
  -tcp -tcpAllowOthers -tcpPort 9092 \
  -web -webAllowOthers -webPort 8082 \
  -baseDir /h2-data"