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
