# Class Exercise 2 - CI/CD Pipelines with Jenkins
#### DevSecOps 2025/2026 - 1251995

Author: Marcelo Rocha

<hr style="height:2px; background-color:navajowhite;">

# Overview

This technical report documents the implementation of CE2, focused on **CI/CD (Continuous Integration / Continuous Delivery) Pipelines with Jenkins**. The goal is to create two automated pipelines using Jenkins: one for the `gradle_basic_demo` project and another for the `tut-basic-gradle` Spring Boot application.

The exercise covers the full CI/CD lifecycle: installing Jenkins, writing Jenkinsfiles, running tests, publishing reports, and pushing Docker images to Docker Hub.

This document is structured as a tutorial. Each section explains what was done, why it was done, and how to reproduce it.

> Note: This setup was developed on a macOS arm64 machine (Apple Silicon). All commands assume a macOS/Linux host environment.

<hr style="height:2px; background-color:navajowhite;">

# Table of Contents

- [Overview](#overview)
- [Before Everything — What is Jenkins?](#before-everything--what-is-jenkins)
- [Project Structure](#project-structure)
- [Part 1 — Installing Jenkins with Docker-in-Docker](#part-1--installing-jenkins-with-docker-in-docker)
- [Part 2 — Pipeline for gradle\_basic\_demo](#part-2--pipeline-for-gradle_basic_demo)
    - [Step 1: Fork the repository to Bitbucket](#step-1-fork-the-repository-to-bitbucket)
    - [Step 2: Configure credentials in Jenkins](#step-2-configure-credentials-in-jenkins)
    - [Step 3: Add unit tests to the project](#step-3-add-unit-tests-to-the-project)
    - [Step 4: Update Gradle wrapper for Java 21 compatibility](#step-4-update-gradle-wrapper-for-java-21-compatibility)
    - [Step 5: Create the Jenkinsfile](#step-5-create-the-jenkinsfile)
    - [Step 6: Create the Jenkins job from SCM](#step-6-create-the-jenkins-job-from-scm)
- [Part 3 — Pipeline for tut-basic-gradle (Spring Boot)](#part-3--pipeline-for-tut-basic-gradle-spring-boot)
    - [Step 1: Clone the project and fix compatibility issues](#step-1-clone-the-project-and-fix-compatibility-issues)
    - [Step 2: Create the Dockerfile](#step-2-create-the-dockerfile)
    - [Step 3: Add Docker Hub credentials](#step-3-add-docker-hub-credentials)
    - [Step 4: Create the Jenkinsfile](#step-4-create-the-jenkinsfile)
    - [Step 5: Create the Jenkins job and run the pipeline](#step-5-create-the-jenkins-job-and-run-the-pipeline)
- [Validation](#validation)
- [Summary](#summary)

<hr style="height:2px; background-color:navajowhite;">

# Before Everything — What is Jenkins?

Jenkins is an open-source automation server written in Java. It is the most widely used tool for CI (Continuous Integration) and is the foundation of many CI/CD workflows. It connects to a source code repository, detects changes, and automatically runs a defined sequence of steps — compiling, testing, packaging, and deploying.

The key idea is **Pipeline as Code**: instead of configuring build steps through a GUI (Graphical User Interface), everything is defined in a file called `Jenkinsfile` that lives inside the repository alongside the application code. This way, the build process itself is version-controlled, reviewable, and reproducible.

## Key Jenkins concepts

| Concept                             | What it means                                             |
|-------------------------------------|-----------------------------------------------------------|
| **Job**                             | A task or workflow configured in Jenkins                  |
| **Pipeline**                        | A CI/CD workflow defined as code in a Jenkinsfile         |
| **Stage**                           | A named group of steps (e.g. Checkout, Test, Archive)     |
| **Step**                            | A single instruction within a stage                       |
| **Agent**                           | The machine that executes the pipeline                    |
| **SCM (Source Control Management)** | The version control system Jenkins reads from (e.g. Git)  |

## Why `assemble` and not `build`?

Gradle has two relevant tasks:
- `build` = compiles + **runs tests** + packages
- `assemble` = compiles + packages (no tests)

The pipeline separates these intentionally. If `assemble` fails, it is a compilation problem. If `test` fails, it is a logic problem. Mixing them makes debugging harder.

<hr style="height:2px; background-color:navajowhite;">

# Project Structure

The CE2 folder in the repository is organised as follows:

```
CE2/
├── gradle-basic-demo/
│   ├── Jenkinsfile
│   ├── build.gradle
│   ├── gradle/wrapper/gradle-wrapper.properties
│   └── src/
│       ├── main/java/basic_demo/
│       │   └── App.java
│       └── test/java/basic_demo/
│           └── AppTest.java
└── tut-basic-gradle/
    ├── Jenkinsfile
    ├── Dockerfile
    ├── build.gradle
    └── src/
```

Each project contains a `Jenkinsfile` that defines its pipeline. When creating a Jenkins job, the **Script Path** field is set to the relative path of the relevant Jenkinsfile (e.g. `CE2/gradle-basic-demo/Jenkinsfile`).

<hr style="height:2px; background-color:navajowhite;">

# Part 1 — Installing Jenkins with Docker-in-Docker

The second pipeline needs to build and push Docker images from inside Jenkins. This requires a **Docker-in-Docker (dind)** setup — a dedicated Docker daemon running as a separate container that Jenkins can communicate with.

## Why Docker-in-Docker?

Jenkins runs inside a Docker container. When the pipeline tries to run `docker build`, it needs a Docker daemon to send the request to. Without dind, there is no daemon available inside the container and the command fails.

The solution is to run a second container that acts as a full Docker daemon. Jenkins communicates with it via a TCP (Transmission Control Protocol) connection using TLS (Transport Layer Security) certificates for security.

```
Jenkins container
    └── DOCKER_HOST=tcp://docker:2376
    └── runs docker build → sends request to → dind container (daemon)
                                                    └── builds the image
```

## Step 1: Create the Docker network

```bash
docker network create jenkins
```

This creates an isolated network so Jenkins and dind can communicate by hostname without exposing them to other containers.

## Step 2: Start the dind container

```bash
docker run \
  --name jenkins-docker \
  --rm \
  --detach \
  --privileged \
  --network jenkins \
  --network-alias docker \
  --env DOCKER_TLS_CERTDIR=/certs \
  --volume jenkins-docker-certs:/certs/client \
  --volume jenkins-data:/var/jenkins_home \
  --publish 2376:2376 \
  docker:dind \
  --storage-driver overlay2
```

- `--privileged` — required for Docker-in-Docker to work
- `--network-alias docker` — makes this container reachable as `docker` inside the network
- `--volume jenkins-docker-certs` — shares TLS certificates with Jenkins for secure communication

## Step 3: Build a custom Jenkins image

Create a `Dockerfile` for a customised Jenkins image that includes the Docker CLI (Command Line Interface):

```bash
mkdir ~/jenkins-docker && cd ~/jenkins-docker
```

```dockerfile
FROM jenkins/jenkins:lts-jdk17
USER root
RUN apt-get update && apt-get install -y lsb-release
RUN curl -fsSLo /usr/share/keyrings/docker-archive-keyring.asc \
  https://download.docker.com/linux/debian/gpg
RUN echo "deb [arch=$(dpkg --print-architecture) \
  signed-by=/usr/share/keyrings/docker-archive-keyring.asc] \
  https://download.docker.com/linux/debian \
  $(lsb_release -cs) stable" > /etc/apt/sources.list.d/docker.list
RUN apt-get update && apt-get install -y docker-ce-cli
USER jenkins
RUN jenkins-plugin-cli --plugins "blueocean docker-workflow"
```

Build the image:

```bash
docker build -t myjenkins-blueocean .
```

## Step 4: Start the Jenkins container

```bash
docker run \
  --name jenkins-blueocean \
  --restart=on-failure \
  --detach \
  --network jenkins \
  --env DOCKER_HOST=tcp://docker:2376 \
  --env DOCKER_CERT_PATH=/certs/client \
  --env DOCKER_TLS_VERIFY=1 \
  --volume jenkins-data:/var/jenkins_home \
  --volume jenkins-docker-certs:/certs/client:ro \
  --publish 8080:8080 \
  --publish 50000:50000 \
  myjenkins-blueocean
```

- `DOCKER_HOST=tcp://docker:2376` — tells the Docker CLI where the daemon is (the dind container)
- `DOCKER_TLS_VERIFY=1` — enforces certificate verification for security

## Step 5: First-time setup

Open `http://localhost:8080`. Retrieve the initial admin password:

```bash
docker exec jenkins-blueocean cat /var/jenkins_home/secrets/initialAdminPassword
```

Select **Install Suggested Plugins**, create an admin user, and complete the setup.

<hr style="height:2px; background-color:navajowhite;">

# Part 2 — Pipeline for gradle\_basic\_demo

## Step 1: Fork the repository to Bitbucket

The original `gradle_basic_demo` project is hosted publicly on Bitbucket:

```
https://bitbucket.org/pssmatos/gradle_basic_demo
```

A fork was created on Bitbucket under the account `marcelosiro` and kept private. This gives an independent copy of the project to work with.

---

## Step 2: Configure credentials in Jenkins

### Bitbucket App Password

Since the forked repository is private, Jenkins needs credentials to clone it. A Bitbucket App Password was created at `https://bitbucket.org/account/settings/app-passwords/` with `Repositories → Read` permission.

In Jenkins, go to `http://localhost:8080/credentials` and add:

- **Kind**: `Username with password`
- **Username**: `1251995`
- **Password**: the Bitbucket App Password
- **ID**: `bitbucket-credentials`

### GitHub Personal Access Token

The Jenkinsfile is stored in the GitHub repository. A PAT (Personal Access Token) was created at `https://github.com/settings/tokens` with the `repo` scope.

In Jenkins, add another credential:

- **Kind**: `Username with password`
- **Username**: `Marcelosiro`
- **Password**: the GitHub PAT
- **ID**: `GithubCredentials`

---

## Step 3: Add unit tests to the project

The project had no tests. The `build.gradle` was updated to add JUnit 5 (a Java testing framework) as a test dependency:

```groovy
dependencies {
    implementation group: 'org.apache.logging.log4j', name: 'log4j-api', version: '2.11.2'
    implementation group: 'org.apache.logging.log4j', name: 'log4j-core', version: '2.11.2'
    testImplementation 'org.junit.jupiter:junit-jupiter:5.9.0'
}

test {
    useJUnitPlatform()
}
```

The test directory was created and a simple test was added:

```bash
mkdir -p src/test/java/basic_demo
```

**`src/test/java/basic_demo/AppTest.java`:**

```java
package basic_demo;

import org.junit.jupiter.api.Test;
import static org.junit.jupiter.api.Assertions.assertEquals;

public class AppTest {
    @Test
    void getGreeting_shouldReturnExpectedMessage() {
        App app = new App();
        assertEquals("\nWelcome to \"Multi-User Chat Application\"!\n", app.getGreeting());
    }
}
```

This test verifies that the `getGreeting()` method in `App.java` returns the expected welcome message.

---

## Step 4: Update Gradle wrapper for Java 21 compatibility

The project used Gradle 7.4.1 which does not support Java 21. The Gradle wrapper was updated by editing `gradle/wrapper/gradle-wrapper.properties` directly:

```bash
sed -i '' 's/gradle-7.4.1-bin/gradle-8.5-bin/' gradle/wrapper/gradle-wrapper.properties
```

The `sed` (Stream Editor) command replaces the old Gradle version string with the new one directly in the file. This was necessary because Gradle 7.4.1 cannot launch at all under Java 21, making it impossible to use the wrapper's own update mechanism.

---

## Step 5: Create the Jenkinsfile

The `Jenkinsfile` was created at the root of the `gradle_basic_demo` project and committed to the GitHub repository at `CE2/gradle-basic-demo/Jenkinsfile`:

```groovy
pipeline {
    agent any

    stages {

        stage('Checkout') {
            steps {
                echo 'Cloning the repository...'
                git url: 'https://github.com/Marcelosiro/DevSecOps-25-26-1251995.git',
                        branch: 'master',
                        credentialsId: 'GithubCredentials'
            }
        }

        stage('Assemble') {
            steps {
                echo 'Assembling...'
                dir('CE2/gradle-basic-demo') {
                    sh './gradlew clean assemble'
                }
            }
        }

        stage('Test') {
            steps {
                echo 'Running tests...'
                dir('CE2/gradle-basic-demo') {
                    sh './gradlew test'
                }
            }
            post {
                always {
                    junit 'CE2/gradle-basic-demo/build/test-results/test/*.xml'
                }
            }
        }

        stage('Archive') {
            steps {
                echo 'Archiving...'
                archiveArtifacts artifacts: 'CE2/gradle-basic-demo/build/distributions/*.zip'
            }
        }

    }
}
```

The `post { always { } }` block ensures test results are always published in Jenkins, even when some tests fail. The `junit` step reads the XML (Extensible Markup Language) test result files generated by Gradle and displays them in the Jenkins dashboard.

---

## Step 6: Create the Jenkins job from SCM

In Jenkins, a new Pipeline job was created named `gradle-basic-demo`:

- **Definition**: `Pipeline script from SCM`
- **SCM**: `Git`
- **Repository URL**: `https://github.com/Marcelosiro/DevSecOps-25-26-1251995.git`
- **Credentials**: `GithubCredentials`
- **Branch**: `*/master`
- **Script Path**: `CE2/gradle-basic-demo/Jenkinsfile`

This configuration tells Jenkins to read the pipeline definition directly from the repository instead of storing it in the Jenkins UI. This is the Pipeline as Code principle — the build process is version-controlled alongside the application code.

<hr style="height:2px; background-color:navajowhite;">

# Part 3 — Pipeline for tut-basic-gradle (Spring Boot)

## Step 1: Clone the project and fix compatibility issues

The `tut-basic-gradle` project was cloned from the professor's Bitbucket repository:

```bash
cd CE2
git clone https://bitbucket.org/pssmatos/tut-basic-gradle.git
rm -rf tut-basic-gradle/.git
```

The `.git` folder was removed so the project becomes part of the main repository instead of an embedded submodule.

### Fixing Gradle and Spring Boot compatibility

The project used Gradle 7.0 and Spring Boot 2.2.5, neither of which are compatible with Java 17 (the version running inside the Jenkins container).

Two fixes were applied:

**1. Update the Gradle wrapper** to version 8.3:

```bash
sed -i '' 's/gradle-7.0-bin/gradle-8.3-bin/' gradle/wrapper/gradle-wrapper.properties
```

**2. Update `build.gradle`** — Spring Boot 2.2.5 internally depends on a Gradle Maven Plugin that was removed in Gradle 8. The Spring Boot and dependency management plugins were updated to versions compatible with Gradle 8:

```groovy
plugins {
    id 'org.springframework.boot' version '2.7.18'      // was 2.2.5.RELEASE
    id 'io.spring.dependency-management' version '1.1.4' // was 1.0.9.RELEASE
    id 'java'
    id 'org.siouan.frontend-jdk11' version '6.0.0'
    id 'war'
}
```

---

## Step 2: Create the Dockerfile

A `Dockerfile` was created at the root of `tut-basic-gradle` to package the application into a Docker image with Tomcat:

```dockerfile
FROM tomcat:9.0-jdk11-temurin
RUN rm -rf /usr/local/tomcat/webapps/*
COPY build/libs/*.war /usr/local/tomcat/webapps/ROOT.war
EXPOSE 8080
CMD ["catalina.sh", "run"]
```

- `FROM tomcat:9.0-jdk11-temurin` — uses an official Tomcat 9 image with JDK (Java Development Kit) 11
- `RUN rm -rf` — removes the default Tomcat example applications
- `COPY build/libs/*.war` — copies the WAR (Web Application Archive) file built by Gradle into Tomcat's deployment directory
- `EXPOSE 8080` — documents the port the application listens on
- `CMD ["catalina.sh", "run"]` — starts Tomcat in the foreground when the container starts

---

## Step 3: Add Docker Hub credentials

To push the image to Docker Hub, Jenkins needs credentials. These were added at `http://localhost:8080/credentials`:

- **Kind**: `Username with password`
- **Username**: `marcelosiro`
- **Password**: Docker Hub password
- **ID**: `dockerhub-credentials`

---

## Step 4: Create the Jenkinsfile

The `Jenkinsfile` was created at `CE2/tut-basic-gradle/Jenkinsfile`:

```groovy
pipeline {
    agent any

    stages {

        stage('Checkout') {
            steps {
                echo 'Cloning the repository...'
                git url: 'https://github.com/Marcelosiro/DevSecOps-25-26-1251995.git',
                        branch: 'master',
                        credentialsId: 'GithubCredentials'
            }
        }

        stage('Assemble') {
            steps {
                echo 'Assembling...'
                dir('CE2/tut-basic-gradle') {
                    sh './gradlew clean assemble'
                }
            }
        }

        stage('Test') {
            steps {
                echo 'Running tests...'
                dir('CE2/tut-basic-gradle') {
                    sh './gradlew test'
                }
            }
            post {
                always {
                    junit allowEmptyResults: true,
                          testResults: 'CE2/tut-basic-gradle/build/test-results/test/*.xml'
                }
            }
        }

        stage('Javadoc') {
            steps {
                echo 'Generating Javadoc...'
                dir('CE2/tut-basic-gradle') {
                    sh './gradlew javadoc'
                }
            }
            post {
                always {
                    publishHTML(target: [
                        allowMissing: false,
                        alwaysLinkToLastBuild: true,
                        keepAll: true,
                        reportDir: 'CE2/tut-basic-gradle/build/docs/javadoc',
                        reportFiles: 'index.html',
                        reportName: 'Javadoc'
                    ])
                }
            }
        }

        stage('Archive') {
            steps {
                echo 'Archiving...'
                archiveArtifacts artifacts: 'CE2/tut-basic-gradle/build/libs/*.war'
            }
        }

        stage('Publish Image') {
            steps {
                echo 'Building and publishing Docker image...'
                dir('CE2/tut-basic-gradle') {
                    script {
                        def image = docker.build("marcelosiro/tut-basic-gradle:${env.BUILD_NUMBER}")
                        docker.withRegistry('https://registry.hub.docker.com', 'dockerhub-credentials') {
                            image.push()
                        }
                    }
                }
            }
        }

    }
}
```

Key details about the `Publish Image` stage:

- `docker.build(...)` — builds a Docker image tagged with the Jenkins build number for traceability
- `docker.withRegistry(...)` — authenticates with Docker Hub using the stored credentials, so the password is never written in plain text
- `image.push()` — uploads the image to Docker Hub

The `Javadoc` stage uses `publishHTML` to make the generated API (Application Programming Interface) documentation accessible directly from the Jenkins build page.

---

## Step 5: Create the Jenkins job and run the pipeline

In Jenkins, a new Pipeline job was created named `tut-basic-gradle`:

- **Definition**: `Pipeline script from SCM`
- **SCM**: `Git`
- **Repository URL**: `https://github.com/Marcelosiro/DevSecOps-25-26-1251995.git`
- **Credentials**: `GithubCredentials`
- **Branch**: `*/master`
- **Script Path**: `CE2/tut-basic-gradle/Jenkinsfile`

After clicking **Build Now**, all six stages ran successfully and the Docker image was published to Docker Hub at `marcelosiro/tut-basic-gradle`.

<hr style="height:2px; background-color:navajowhite;">

# Validation

After running both pipelines, the following was verified:

### Pipeline 1 — gradle-basic-demo

All four stages passed — Checkout, Assemble, Test, and Archive. Test results were published in the Jenkins dashboard showing the `AppTest` result.

### Pipeline 2 — tut-basic-gradle

All six stages passed — Checkout, Assemble, Test, Javadoc, Archive, and Publish Image. The Javadoc report is accessible from the Jenkins build page. The Docker image is available on Docker Hub at `marcelosiro/tut-basic-gradle`.

### Repository tag

At the end of the exercise, the repository was tagged with `CE2`:

```bash
git tag CE2
git push origin CE2
```

<hr style="height:2px; background-color:navajowhite;">

# Summary

With this CE2 implementation we:

- Installed Jenkins using Docker with a Docker-in-Docker (dind) setup to enable building and pushing Docker images from inside the pipeline
- Created credentials in Jenkins for GitHub, Bitbucket, and Docker Hub using Personal Access Tokens (PAT) and App Passwords — never hardcoding secrets in the Jenkinsfile
- Built a first pipeline for `gradle_basic_demo` with Checkout, Assemble, Test, and Archive stages, reading the Jenkinsfile from the GitHub repository
- Added JUnit 5 unit tests to the `gradle_basic_demo` project and published results in Jenkins using the `junit` step
- Updated the Gradle wrapper in both projects from incompatible versions to Gradle 8.x to support Java 17/21
- Updated Spring Boot from version 2.2.5 to 2.7.18 to resolve a compatibility issue with Gradle 8 (the older version depended on a Maven plugin that was removed)
- Built a complete six-stage pipeline for the Spring Boot application including Javadoc generation and Docker image publishing
- Created a `Dockerfile` based on Tomcat 9 to containerise the Spring Boot WAR file
- Pushed the final Docker image to Docker Hub using credentials stored securely in Jenkins
- Applied the Pipeline as Code principle throughout — all pipeline logic lives in Jenkinsfiles committed to the repository
