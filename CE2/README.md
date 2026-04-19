# Class Exercise 2 - CI/CD Pipelines with Jenkins
#### DevSecOps 2025/2026 - 1251995

Author: Marcelo Rocha

<hr style="height:2px; background-color:navajowhite;">

# Overview

This technical report documents the implementation of CE2, focused on **CI/CD Pipelines with Jenkins**. The goal is to create two automated pipelines using Jenkins: one for the `gradle_basic_demo` project and another for the `tut-basic-gradle` Spring Boot application.

The exercise covers the full CI/CD lifecycle: installing Jenkins, writing Jenkinsfiles, running tests, publishing reports, and pushing Docker images to Docker Hub.

This document is structured as a tutorial. Each section explains what was done, why it was done, and how to reproduce it.

> Note: This setup was developed on a macOS arm64 machine (Apple Silicon). All commands assume a macOS/Linux host environment.

<hr style="height:2px; background-color:navajowhite;">

# Table of Contents

- [Overview](#overview)
- [Before Everything — What is Jenkins?](#before-everything--what-is-jenkins)
- [Project Structure](#project-structure)
- [Part 1 — Installing Jenkins](#part-1--installing-jenkins)
- [Part 2 — Pipeline for gradle\_basic\_demo](#part-2--pipeline-for-gradle_basic_demo)
  - [Step 1: Fork and prepare the repository](#step-1-fork-and-prepare-the-repository)
  - [Step 2: Create a Jenkins job and write the first pipeline](#step-2-create-a-jenkins-job-and-write-the-first-pipeline)
  - [Step 3: Move to a Jenkinsfile in the repository](#step-3-move-to-a-jenkinsfile-in-the-repository)
  - [Step 4: Configure GitHub credentials in Jenkins](#step-4-configure-github-credentials-in-jenkins)
  - [Step 5: Add unit tests to the project](#step-5-add-unit-tests-to-the-project)
  - [Step 6: Final Jenkinsfile and pipeline from SCM](#step-6-final-jenkinsfile-and-pipeline-from-scm)
- [Part 3 — Pipeline for tut-basic-gradle (Spring Boot)](#part-3--pipeline-for-tut-basic-gradle-spring-boot)
  - [Step 1: Set up Docker-in-Docker for Jenkins](#step-1-set-up-docker-in-docker-for-jenkins)
  - [Step 2: Configure JDK and Gradle tools in Jenkins](#step-2-configure-jdk-and-gradle-tools-in-jenkins)
  - [Step 3: Add Docker Hub credentials](#step-3-add-docker-hub-credentials)
  - [Step 4: Create the Dockerfile](#step-4-create-the-dockerfile)
  - [Step 5: Full Jenkinsfile with Docker image publishing](#step-5-full-jenkinsfile-with-docker-image-publishing)
- [Validation](#validation)
- [Summary](#summary)

<hr style="height:2px; background-color:navajowhite;">

# Before Everything — What is Jenkins?

Jenkins is an open-source automation server written in Java. It is the most widely used tool for Continuous Integration and is the foundation of many CI/CD workflows. It connects to a source code repository, detects changes, and automatically runs a defined sequence of steps — compiling, testing, packaging, and deploying.

The key idea is **Pipeline as Code**: instead of configuring build steps through a GUI, everything is defined in a file called `Jenkinsfile` that lives inside the repository alongside the application code. This way, the build process itself is version-controlled, reviewable, and reproducible.

## Key Jenkins concepts

| Concept | What it means |
|---|---|
| **Job** | A task or workflow configured in Jenkins |
| **Pipeline** | A CI/CD workflow defined as code in a Jenkinsfile |
| **Stage** | A named group of steps (e.g. Checkout, Test, Archive) |
| **Step** | A single instruction within a stage |
| **Node / Agent** | The machine that executes the pipeline |

## Scripted vs Declarative Pipelines

Jenkins supports two pipeline syntaxes. This exercise uses the **Declarative** syntax, which is more structured and easier to read:

```groovy
pipeline {
    agent any
    stages {
        stage('Example') {
            steps {
                echo 'Hello'
            }
        }
    }
}
```

The `agent any` directive means the pipeline can run on any available Jenkins node. Each `stage` groups related steps together, and the Stage View in Jenkins shows a visual timeline of each stage's execution time and result.

<hr style="height:2px; background-color:navajowhite;">

# Project Structure

The CE2 folder in the repository is organised as follows:

```
CE2/
├── README.md
├── gradle-basic-demo/
│   └── Jenkinsfile
└── springboot-basic/
    ├── Jenkinsfile
    └── Dockerfile
```

Each sub-folder contains a `Jenkinsfile` that defines the pipeline for that project. When creating a Jenkins job, the **Script Path** field is set to the relative path of the relevant Jenkinsfile (e.g. `CE2/gradle-basic-demo/Jenkinsfile`).

<hr style="height:2px; background-color:navajowhite;">

# Part 1 — Installing Jenkins

Jenkins can be installed in several ways. For this exercise, a **Docker container** was chosen. This approach is recommended because it isolates Jenkins from the host system, avoids Java version conflicts, and makes it easy to recreate the environment.

## Prerequisites

Confirm that Docker is installed and that Docker Desktop is running:

```bash
docker --version
```

Expected output:

```
Docker version 29.1.3, build f52814d454
```

## Running Jenkins in Docker

Start a Jenkins container with JDK 17, persistent storage, and the required ports:

```bash
docker run -d \
  -p 8080:8080 \
  -p 50000:50000 \
  --name jenkins \
  -v jenkins_home:/var/jenkins_home \
  jenkins/jenkins:lts-jdk17
```

- `-p 8080:8080` — exposes the Jenkins web interface
- `-p 50000:50000` — used for agent communication
- `-v jenkins_home:/var/jenkins_home` — persists Jenkins data across container restarts

## First-time setup

Open Jenkins in the browser at `http://localhost:8080`. You will be prompted for an initial admin password:

![Unlock Jenkins](report_images/1-unlock_Jenkins.jpg)

Retrieve the password from the container:

```bash
docker exec jenkins cat /var/jenkins_home/secrets/initialAdminPassword
```

Paste it into the setup page. On the next screen, select **Install Suggested Plugins**:

![Install suggested plugins](report_images/2-unlock_Jenkins.jpg)

This installs the most important plugins needed for this exercise, including Pipeline, Git, JUnit, Docker Pipeline, and HTML Publisher.

![Plugins installing](report_images/3-unlock_Jenkins.jpg)

After installation, configure the Jenkins URL or leave it as default:

![Configure Jenkins URL](report_images/4-unlock_Jenkins.jpg)

Jenkins is now ready to use:

![Jenkins dashboard](report_images/5-unlock_Jenkins.jpg)

<hr style="height:2px; background-color:navajowhite;">

# Part 2 — Pipeline for gradle\_basic\_demo

## Step 1: Fork and prepare the repository

The `gradle_basic_demo` project is hosted publicly on Bitbucket. To work independently with a private copy, the repository was forked:

![Fork the repository](report_images/fork.jpg)

After forking, clone the repository locally:

```bash
git clone https://bitbucket.org/<your-workspace>/gradle_basic_demo.git
```

Since the fork is private, Jenkins will need credentials to access it. This is configured in a later step.

---

## Step 2: Create a Jenkins job and write the first pipeline

Before committing a Jenkinsfile to the repository, it is useful to test the pipeline script directly in the Jenkins UI. This gives immediate feedback without requiring a commit for each change.

In the Jenkins dashboard, click **New Item**, enter the name `gradle-basic-demo`, and select **Pipeline**:

![Create new Jenkins item](report_images/6-Jenkins_new_item.jpg)

On the configuration page, scroll to the **Pipeline** section and set the definition to **Pipeline script**:

![Configure pipeline script](report_images/7-Jenkins_PipelineScript.jpg)

Enter the following script. This is the initial version of the pipeline — it checks out the code, builds it, and archives the result:

```groovy
pipeline {
    agent any

    stages {

        stage('Checkout') {
            steps {
                echo 'Cloning the repository ...'
                git url: 'https://bitbucket.org/<your-workspace>/gradle_basic_demo.git',
                        branch: 'master',
                        credentialsId: 'bitbucket'
            }
        }

        stage('Assemble') {
            steps {
                echo 'Assembling...'
                sh './gradlew clean assemble'
            }
        }

        stage('Archive') {
            steps {
                echo 'Archiving...'
                archiveArtifacts artifacts: 'build/libs/*.jar'
            }
        }

    }
}
```

> Note: `./gradlew assemble` is used instead of `./gradlew build` because `build` also runs tests. The exercise requires tests to be a separate, dedicated stage.

Click **Save**, then click **Build Now** to run the pipeline:

![Build Now](report_images/8-Jenkins_build.jpg)

Jenkins will display the Stage View and allow you to inspect the **Console Output** for each build:

![Console output](report_images/9-Jenkins_console_output.jpg)

---

## Step 3: Move to a Jenkinsfile in the repository

Once the pipeline is working in the UI, the script is moved to a `Jenkinsfile` inside the repository. This is the core principle of Pipeline as Code — the build definition lives with the source code.

Create the file at:

```
CE2/gradle-basic-demo/Jenkinsfile
```

The contents are the same as the script written in Step 2.

---

## Step 4: Configure GitHub credentials in Jenkins

Since the repository is private, Jenkins needs credentials to clone it. A **Personal Access Token** is used instead of a password.

To generate a token on GitHub:
1. Go to **Settings → Developer Settings → Personal Access Tokens → Tokens (classic)**
2. Click **Generate new token**
3. Select the `repo` scope
4. Copy the token

In Jenkins, go to **Manage Jenkins → Credentials**:

![Credentials page](report_images/10_credentials.jpg)

Click **Add Credentials** and fill in the username and the token as the password:

![Add credentials form](report_images/11_credentials.jpg)

The **ID** field (e.g. `github-credentials`) is what you will reference in the Jenkinsfile to tell Jenkins which credentials to use.

---

## Step 5: Add unit tests to the project

The `Test` stage requires unit tests to exist in the project. The test framework needs to be configured in `build.gradle` first.

Add JUnit 5 as a test dependency and enable the JUnit platform:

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

Create the test directory structure:

```
src/
├── main/java/basic_demo/
│   └── App.java
└── test/java/basic_demo/
    └── AppTest.java
```

Add a simple test that validates the `getGreeting()` method:

```java
package basic_demo;

import org.junit.jupiter.api.Test;
import static org.junit.jupiter.api.Assertions.assertEquals;

public class AppTest {
    @Test
    void getGreeting_shouldReturnExpectedMessage() {
        App app = new App();
        String result = app.getGreeting();
        assertEquals("\nWelcome to \"Multi-User Chat Application\"!\n", result);
    }
}
```

Run the tests locally to confirm they pass before committing:

```bash
./gradlew test
```

Gradle produces XML test result files at `build/test-results/test/`. These can be previewed in a browser:

![Test results in browser](report_images/testbrowser.jpg)

The `junit` step in Jenkins reads these XML files and publishes the results in the pipeline view.

---

## Step 6: Final Jenkinsfile and pipeline from SCM

With tests working, update the Jenkinsfile to include the `Test` stage with result publishing:

```groovy
pipeline {
    agent any

    stages {

        stage('Checkout') {
            steps {
                echo 'Cloning the repository ...'
                git url: 'https://bitbucket.org/<your-workspace>/gradle_basic_demo.git',
                        branch: 'master',
                        credentialsId: 'bitbucket'
            }
        }

        stage('Assemble') {
            steps {
                echo 'Assembling...'
                sh './gradlew clean assemble'
            }
        }

        stage('Test') {
            steps {
                echo 'Running tests...'
                sh './gradlew test'
            }
            post {
                always {
                    junit 'build/test-results/test/*.xml'
                }
            }
        }

        stage('Archive') {
            steps {
                echo 'Archiving...'
                archiveArtifacts artifacts: 'build/libs/*.jar'
            }
        }

    }
}
```

The `post { always { ... } }` block ensures that test results are always published in Jenkins, even if some tests fail. This is important for visibility — you want to see which tests failed, not just that the pipeline failed.

Commit and push the Jenkinsfile to the repository.

Now create a new Jenkins job that reads the pipeline from the repository instead of using an inline script. In the job configuration, set the definition to **Pipeline script from SCM**, select **Git**, enter the repository URL and credentials, and set the **Script Path** to `CE2/gradle-basic-demo/Jenkinsfile`:

![Pipeline from SCM configuration](report_images/12_SCM.jpg)

![Script path field](report_images/13_SCM.jpg)

Save and click **Build Now**. The pipeline will run from the Jenkinsfile in the repository:

![Successful build from SCM](report_images/14_SCM.jpg)

After the build, the test results are visible directly in the Jenkins interface:

![Test results in Jenkins](report_images/tests1.jpg)

![Test results detail](report_images/tests2.jpg)

<hr style="height:2px; background-color:navajowhite;">

# Part 3 — Pipeline for tut-basic-gradle (Spring Boot)

This second pipeline builds the Spring Boot application used in CE1, extends it with Javadoc generation, and adds a final stage that builds a Docker image and pushes it to Docker Hub.

Because this pipeline needs to run Docker commands from inside Jenkins (to build and push images), a **Docker-in-Docker** setup is required.

---

## Step 1: Set up Docker-in-Docker for Jenkins

The Docker-in-Docker setup requires three components: a dedicated Docker network, a `dind` (Docker-in-Docker) container, and a Jenkins container that is connected to it.

**Create the network:**

```bash
docker network create jenkins
```

**Start the Docker-in-Docker container:**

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

**Build and start the Jenkins container connected to the Docker daemon:**

```bash
docker build -t myjenkins-blueocean .
```

```bash
docker run -d \
  --name jenkins-blueocean \
  --network jenkins \
  -e DOCKER_HOST=tcp://docker:2376 \
  -e DOCKER_CERT_PATH=/certs/client \
  -e DOCKER_TLS_VERIFY=1 \
  -p 8084:8080 \
  -v jenkins-data:/var/jenkins_home \
  -v jenkins-docker-certs:/certs/client:ro \
  myjenkins-blueocean
```

Access this new Jenkins instance at `http://localhost:8084`. Retrieve the initial password and complete the setup as before:

```bash
docker exec jenkins-blueocean cat /var/jenkins_home/secrets/initialAdminPassword
```

---

## Step 2: Configure JDK and Gradle tools in Jenkins

The Spring Boot project requires JDK 11 and Gradle 7. These must be registered in Jenkins before the pipeline can reference them.

Go to **Manage Jenkins → Tools → JDK installations** and add a JDK named exactly `jdk11`:

![JDK configuration in Jenkins](report_images/jdk11.jpg)

The name in Jenkins must match the name used in the Jenkinsfile's `tools` block:

```groovy
tools {
    jdk 'jdk11'
    gradle 'gradle7'
}
```

With **Install automatically** enabled, Jenkins will download and install the JDK itself using the download URL provided.

---

## Step 3: Add Docker Hub credentials

To push the Docker image, Jenkins needs credentials for Docker Hub. Add them in **Manage Jenkins → Credentials** using the same steps as for GitHub. Set the ID to `dockerhub` — this is what the Jenkinsfile will reference.

---

## Step 4: Create the Dockerfile

A `Dockerfile` must be created inside the `tut-basic-gradle` project directory. It defines the Docker image that will be built and pushed by the pipeline.

```dockerfile
FROM tomcat:9.0-jdk11-temurin
COPY build/libs/*.war /usr/local/tomcat/webapps/ROOT.war
EXPOSE 8080
CMD ["catalina.sh", "run"]
```

- `FROM tomcat:9.0-jdk11-temurin` — uses an official Tomcat 9 image with OpenJDK 11, compatible with the project
- `COPY build/libs/*.war /usr/local/tomcat/webapps/ROOT.war` — copies the WAR file built by Gradle into Tomcat's deployment directory, renaming it to `ROOT.war` so the app is accessible at the root path `/`
- `EXPOSE 8080` — documents the port that Tomcat listens on
- `CMD ["catalina.sh", "run"]` — starts Tomcat in the foreground, which is required for proper Docker container lifecycle management

The complete build-to-deployment flow looks like this:

```
Source Code
    │
    ▼
Jenkins Pipeline
  - Checkout
  - Assemble (Gradle)
  - Test
  - Javadoc
    │
    ▼
WAR Artifact (build/libs/*.war)
    │
    ▼
Docker Build
  - Base: Tomcat + JDK 11
  - Copy ROOT.war
    │
    ▼
Docker Image (your-username/basic-app:latest)
    │
    ▼
Docker Hub (pushed and available remotely)
```

---

## Step 5: Full Jenkinsfile with Docker image publishing

The complete Jenkinsfile for the Spring Boot pipeline includes all six required stages:

```groovy
pipeline {
    agent any

    tools {
        jdk 'jdk11'
        gradle 'gradle7'
    }

    stages {

        stage('Checkout') {
            steps {
                echo 'Cloning the repository ...'
                git url: 'https://github.com/<your-username>/<your-repo>.git',
                        branch: 'main',
                        credentialsId: 'github-credentials'
            }
        }

        stage('Assemble') {
            steps {
                echo 'Assembling...'
                dir('tut-basic-gradle') {
                    sh 'gradle clean assemble'
                }
            }
        }

        stage('Test') {
            steps {
                echo 'Running tests...'
                dir('tut-basic-gradle') {
                    sh './gradlew test'
                    junit 'build/test-results/test/*.xml'
                }
            }
        }

        stage('Javadoc') {
            steps {
                echo 'Generating Javadoc...'
                dir('tut-basic-gradle') {
                    sh './gradlew javadoc'
                }
            }
        }

        stage('Archive') {
            steps {
                echo 'Archiving artifacts...'
                archiveArtifacts artifacts: 'tut-basic-gradle/build/libs/*.war'
            }
        }

        stage('Publish Image') {
            steps {
                echo 'Building and pushing Docker image...'
                dir('tut-basic-gradle') {
                    script {
                        def imageName = "<your-dockerhub-username>/basic-app"
                        def tag = "latest"

                        sh """
                        docker build -t ${imageName}:${tag} .
                        """

                        withCredentials([usernamePassword(credentialsId: 'dockerhub', usernameVariable: 'USER', passwordVariable: 'PASS')]) {
                            sh """
                            echo $PASS | docker login -u $USER --password-stdin
                            docker push ${imageName}:${tag}
                            """
                        }
                    }
                }
            }
        }

    }
}
```

A few important details about the `Publish Image` stage:

- `dir('tut-basic-gradle')` — changes into the project directory where the Dockerfile is located
- `docker build` — builds the image using the Dockerfile created in Step 4
- `withCredentials` — injects the Docker Hub username and password as environment variables, so they are never written in plain text in the Jenkinsfile
- `docker login --password-stdin` — authenticates securely without exposing the password in the process list
- `docker push` — pushes the image to Docker Hub, making it available for deployment

<hr style="height:2px; background-color:navajowhite;">

# Validation

After running both pipelines, verify the following:

### Pipeline 1 — gradle_basic_demo

The Stage View should show all stages green. Jenkins uses weather icons to summarise pipeline health at a glance:

- ☀️ Sunny — all recent builds passed
- 🌤️ Partly sunny — some tests failed recently  
- 🌧️ Rainy — recent builds have been failing

![Sunny build status](report_images/sunny.jpg)

### Pipeline 2 — Spring Boot

The Docker image should appear in Docker Hub after a successful build:

![Docker Hub published image](report_images/dockerhub.jpg)

You can also pull and run the image locally to confirm it works:

```bash
docker pull <your-dockerhub-username>/basic-app:latest
docker run -p 8080:8080 <your-dockerhub-username>/basic-app:latest
```

Then open `http://localhost:8080` to verify the application is running inside the container.

### Tag the repository

At the end of the exercise, tag the repository with `CE2`:

```bash
git tag CE2
git push origin CE2
```

<hr style="height:2px; background-color:navajowhite;">

# Summary

With this CE2 implementation we:

- Installed Jenkins using Docker and configured it for use with a private GitHub repository
- Built a first pipeline for `gradle_basic_demo` with Checkout, Assemble, Test, and Archive stages
- Moved the pipeline to a `Jenkinsfile` in the repository, applying the Pipeline as Code principle
- Added unit tests to the project using JUnit 5 and configured Gradle to discover and run them
- Published test results directly in Jenkins using the `junit` step
- Set up Docker-in-Docker to allow the Jenkins container to build and push Docker images
- Built a complete six-stage pipeline for the Spring Boot application, including Javadoc generation and Docker image publishing
- Created a `Dockerfile` based on Tomcat to containerise the Spring Boot WAR
- Pushed the final Docker image to Docker Hub using credentials stored securely in Jenkins
- Tagged the repository with `CE2` to mark the completion of the exercise
