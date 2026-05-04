sdas# Class Exercise 3 - Secure CI/CD Pipelines
#### DevSecOps 2025/2026 - 1251995

Author: Marcelo Rocha

<hr style="height:2px; background-color:navajowhite;">

# Overview

This technical report is aimed at delivering a comprehensive guide to understanding the role, functionalities and application of **Secure CI/CD (Continuous Integration / Continuous Delivery) Pipelines** in software development.

The goal of this exercise is to extend the CI/CD pipeline built in CE2 by embedding security checks at every stage of the build process — transforming a standard pipeline into a **DevSecOps** pipeline.

The core principle behind this is **Shift Left Security**: instead of checking for security issues at the end of development or after deployment, we integrate automated security scans directly into the pipeline. Every time code is pushed, it is automatically scanned for vulnerabilities, insecure dependencies, policy violations, and leaked secrets.

This document is shaped like a tutorial. Each section explains what was done, why it was done, and how to reproduce it.

> Note: This setup was developed on a macOS arm64 machine (Apple Silicon). All commands and actions assume a macOS/Linux environment. The Jenkins container runs Linux arm64.

> **📸 NOTE FOR SCREENSHOTS**: The professor requires screenshots of builds that passed and builds that failed due to Quality Gates. Look for the screenshot notes throughout this document and add your screenshots where indicated.

<hr style="height:2px; background-color:navajowhite;">

# Table of Contents

- [Overview](#overview)
- [Before Everything — Key Concepts](#before-everything--key-concepts)
  - [What is DevSecOps?](#what-is-devsecops)
  - [What is Shift Left Security?](#what-is-shift-left-security)
  - [What is a Quality Gate?](#what-is-a-quality-gate)
  - [The Security Pillars](#the-security-pillars)
  - [Tools Overview](#tools-overview)
- [Project Structure](#project-structure)
- [Chapter 1 — Preparing the Jenkins Environment](#chapter-1--preparing-the-jenkins-environment)
  - [Why a custom Jenkins image?](#why-a-custom-jenkins-image)
  - [The Jenkins Dockerfile](#the-jenkins-dockerfile)
  - [Building and running the Jenkins image](#building-and-running-the-jenkins-image)
  - [Configuring credentials](#configuring-credentials)
- [Chapter 2 — Unit Tests and Code Coverage](#chapter-2--unit-tests-and-code-coverage)
  - [Why add tests now?](#why-add-tests-now)
  - [Unit tests added](#unit-tests-added)
  - [JaCoCo configuration](#jacoco-configuration)
- [Chapter 3 — The Secure Pipeline](#chapter-3--the-secure-pipeline)
  - [The complete Jenkinsfile](#the-complete-jenkinsfile)
  - [Stage 1: Checkout](#stage-1-checkout)
  - [Stage 2: Assemble](#stage-2-assemble)
  - [Stage 3: Test](#stage-3-test)
  - [Stage 4: Coverage](#stage-4-coverage)
  - [Stage 5: SAST with Semgrep](#stage-5-sast-with-semgrep)
  - [Stage 6: SCA with OWASP Dependency-Check](#stage-6-sca-with-owasp-dependency-check)
  - [Stage 7: Policy Check with Conftest](#stage-7-policy-check-with-conftest)
  - [Stage 8: Trivy Container Scanning](#stage-8-trivy-container-scanning)
  - [Stage 9: Gitleaks Secrets Scanning](#stage-9-gitleaks-secrets-scanning)
  - [Stage 10: Archive](#stage-10-archive)
- [Quality Gates](#quality-gates)
  - [Coverage Quality Gate](#coverage-quality-gate)
  - [Policy Check Quality Gate](#policy-check-quality-gate)
  - [Demonstrating a Quality Gate failure](#demonstrating-a-quality-gate-failure)
- [Validation](#validation)
- [Summary](#summary)

<hr style="height:2px; background-color:navajowhite;">

# Before Everything — Key Concepts

Before diving into implementation, it's important to understand the concepts behind what we are building. This section explains the key ideas that motivate the design of the secure pipeline.

## What is DevSecOps?

DevSecOps stands for **Development, Security, and Operations**. It is an approach that integrates security practices into the DevOps (Development and Operations) workflow. Rather than treating security as a separate phase performed by a dedicated team after the application is built, DevSecOps makes every developer and every pipeline stage responsible for security.

The result is a culture and toolset where security checks are automated, continuous, and part of the normal development cycle — not an afterthought.

___

## What is Shift Left Security?

**Shift Left Security** refers to moving security checks earlier (to the left) in the development timeline. The earlier a vulnerability is found, the cheaper and easier it is to fix.

```
Traditional approach:
Code → Build → Test → Deploy → [Security team checks] → Fix → Redeploy

Shift Left approach:
Code → [Security check] → Build → [Security check] → Test → [Security check] → Deploy
```

By shifting security left, we catch problems before they reach production, reducing risk, cost, and downtime.

___

## What is a Quality Gate?

A Quality Gate is an **automated decision point** in the pipeline that stops the build if certain thresholds are not met. Without Quality Gates, a pipeline simply reports findings but continues regardless — which means insecure code can still be deployed.

With Quality Gates:

- if SAST (Static Application Security Testing) finds critical vulnerabilities → **pipeline fails**
- if the Dockerfile violates a security policy → **pipeline fails**
- if test coverage drops below 50% → **pipeline fails**

Quality Gates make security enforcement **automatic and mandatory**.

___

## The Security Pillars

This exercise is organized around four security pillars, each addressing a different type of risk:

| Pillar | Tool Used | What it checks |
|---|---|---|
| **SAST** (Static Application Security Testing) | Semgrep | Source code vulnerabilities |
| **SCA** (Software Composition Analysis) | OWASP Dependency-Check | Library/dependency vulnerabilities (CVEs) |
| **Policy as Code** | Conftest + Rego | Infrastructure and pipeline policy compliance |
| **Secrets Detection** | Gitleaks | Accidentally committed secrets |

Additionally, two further checks are included:

- **Container Scanning** with Trivy — scans the Docker image for vulnerabilities in OS packages and installed software
- **Code Coverage Quality Gate** with JaCoCo (Java Code Coverage) — ensures tests cover a minimum percentage of the code

___

## Tools Overview

### Semgrep

Semgrep is a static analysis tool that reads source code **without executing it** and looks for patterns that match known vulnerability signatures. It supports many languages including Java and uses rules written in YAML (YAML Ain't Markup Language).

For example, if the code builds a SQL (Structured Query Language) query by concatenating strings — a classic SQL injection risk — Semgrep will flag it. It can also detect hardcoded credentials, insecure random number generation, and many other patterns.

In this pipeline, Semgrep scans the Java source code and generates a JSON (JavaScript Object Notation) report that is archived in Jenkins.

___

### OWASP Dependency-Check

OWASP (Open Web Application Security Project) Dependency-Check reads the project's `build.gradle` file and extracts every library being used. It then checks each library against the NVD (National Vulnerability Database), a public database maintained by NIST (National Institute of Standards and Technology) that lists all publicly known CVEs (Common Vulnerabilities and Exposures).

A CVE is a publicly disclosed security flaw in a specific version of a software library. For example, if the project uses an old version of Spring Boot that has a known remote code execution vulnerability, OWASP will report it.

In this pipeline, OWASP Dependency-Check runs as a Gradle plugin and generates an HTML (HyperText Markup Language) report that is published directly in Jenkins.

___

### Conftest + Rego

Conftest is a tool for **testing configuration files against policies**. Policies are written in Rego, the policy language of OPA (Open Policy Agent).

Instead of manually reviewing Dockerfiles or Kubernetes manifests for security issues, we write rules once in Rego and Conftest enforces them automatically on every build. If a rule is violated, Conftest returns a non-zero exit code and the pipeline fails.

In this pipeline, Conftest validates the `tut-basic-gradle` Dockerfile against three security rules.

___

### Gitleaks

Gitleaks scans the entire Git repository history looking for secrets that may have been accidentally committed — API (Application Programming Interface) keys, passwords, tokens, private keys, and similar sensitive data.

An important detail: even if a secret was committed and then deleted in a later commit, it **still exists in the Git history** and can be extracted by anyone with access to the repository. Gitleaks detects these secrets before they become a problem.

In this pipeline, Gitleaks scans the entire repository and generates a JSON report archived in Jenkins.

___

### Trivy

Trivy is a comprehensive security scanner for container images. While OWASP Dependency-Check checks the Java libraries declared in `build.gradle`, Trivy scans the **actual Docker image** — including the operating system packages, the JDK (Java Development Kit), Tomcat itself, and any other software installed in the container.

A vulnerability in the base `tomcat:9.0-jdk11-temurin` image or the underlying Debian OS would be missed by OWASP but caught by Trivy.

In this pipeline, Trivy scans the `tut-basic-gradle` Docker image and generates a JSON report archived in Jenkins.

___

### JaCoCo

JaCoCo (Java Code Coverage) is a library that **instruments Java bytecode at runtime** to measure how much of the source code is executed during tests. It tracks which lines, branches, and methods are covered, and generates HTML and XML (Extensible Markup Language) reports showing the results.

In this pipeline, JaCoCo is used to enforce a Quality Gate: if instruction coverage drops below 50%, the pipeline fails automatically.

<hr style="height:2px; background-color:navajowhite;">

# Project Structure

The CE3 folder in the repository is organised as follows:

```
CE3/
├── Jenkinsfile                         ← The secure CI/CD pipeline definition
├── jenkins/
│   └── Dockerfile                      ← Custom Jenkins image with security tools installed
├── policies/
│   └── pipeline-policy.rego            ← Security policies written in Rego language
└── reports/                            ← Folder where security reports are archived
```

The pipeline uses the `tut-basic-gradle` Spring Boot application from CE2 as the target application being scanned. All security tools run against that project.

<hr style="height:2px; background-color:navajowhite;">

# Chapter 1 — Preparing the Jenkins Environment

## Why a custom Jenkins image?

The standard `jenkins/jenkins:lts-jdk17` image does not include Semgrep, Gitleaks, Conftest, or Trivy. To use these tools inside the pipeline, they must be available inside the Jenkins container at build time.

The cleanest solution is to create a **custom Docker image** based on Jenkins that pre-installs all required security tools. This approach has several advantages:

- the tools are always available without downloading them on each build run;
- versions are fixed and reproducible — the same tools run on every build;
- the setup is documented as code in the Dockerfile and version-controlled alongside the application.

___

## The Jenkins Dockerfile

The custom Jenkins image is defined at `CE3/jenkins/Dockerfile`. Let's look at it section by section.

```dockerfile
FROM jenkins/jenkins:lts-jdk17
USER root
```

We start from the official Jenkins LTS (Long-Term Support) image with JDK 17. We switch to `root` because installing system packages requires elevated permissions during the image build.

___

```dockerfile
RUN apt-get update && apt-get install -y \
    lsb-release \
    curl \
    wget \
    python3 \
    python3-pip \
    unzip
```

We install the basic tools needed as prerequisites for the security tools. `lsb-release` is needed to detect the Linux distribution, `curl` and `wget` are needed to download binaries, and `python3`/`python3-pip` are needed for Semgrep which is a Python package.

___

```dockerfile
RUN curl -fsSLo /usr/share/keyrings/docker-archive-keyring.asc \
    https://download.docker.com/linux/debian/gpg && \
    echo "deb [arch=$(dpkg --print-architecture) \
    signed-by=/usr/share/keyrings/docker-archive-keyring.asc] \
    https://download.docker.com/linux/debian \
    $(lsb_release -cs) stable" > /etc/apt/sources.list.d/docker.list && \
    apt-get update && apt-get install -y docker-ce-cli
```

We install the **Docker CLI (Command Line Interface)** — not the full Docker daemon, only the client. This allows the Jenkins pipeline to run `docker build` and `docker push` commands, which are forwarded to the Docker-in-Docker (dind) container running alongside Jenkins. This was set up in CE2 and remains the same here.

___

```dockerfile
RUN pip3 install semgrep --break-system-packages
```

We install **Semgrep** via pip (Python's package manager). The `--break-system-packages` flag is required on newer Debian-based systems that protect the system Python environment.

___

```dockerfile
RUN curl -sSL https://github.com/gitleaks/gitleaks/releases/download/v8.18.2/gitleaks_8.18.2_linux_arm64.tar.gz \
    | tar -xz -C /usr/local/bin gitleaks
```

We download **Gitleaks** 8.18.2 as a pre-compiled binary for Linux arm64 (the architecture of our Jenkins container, which runs on Apple Silicon). We extract it directly to `/usr/local/bin` so it is available system-wide.

___

```dockerfile
RUN curl -sSL https://github.com/open-policy-agent/conftest/releases/download/v0.50.0/conftest_0.50.0_Linux_arm64.tar.gz \
    | tar -xz -C /usr/local/bin conftest
```

We install **Conftest** 0.50.0 the same way — a pre-compiled binary for Linux arm64, extracted to `/usr/local/bin`.

___

```dockerfile
RUN curl -sfL https://raw.githubusercontent.com/aquasecurity/trivy/main/contrib/install.sh | sh -s -- -b /usr/local/bin
```

We install **Trivy** using the official installation script, which automatically detects the platform and downloads the latest release. The `-b /usr/local/bin` flag specifies where the binary should be placed.

___

```dockerfile
USER jenkins
RUN jenkins-plugin-cli --plugins "blueocean docker-workflow htmlpublisher"
```

We switch back to the `jenkins` user (never run Jenkins itself as root) and install the required Jenkins plugins:

- `blueocean` — provides a modern pipeline visualization interface;
- `docker-workflow` — enables Docker commands inside Jenkinsfile pipelines;
- `htmlpublisher` — enables publishing HTML reports (used for JaCoCo and OWASP reports) directly in the Jenkins build page.

___

The complete `CE3/jenkins/Dockerfile`:

```dockerfile
FROM jenkins/jenkins:lts-jdk17
USER root

# Install basic dependencies and Docker CLI
RUN apt-get update && apt-get install -y \
    lsb-release \
    curl \
    wget \
    python3 \
    python3-pip \
    unzip

RUN curl -fsSLo /usr/share/keyrings/docker-archive-keyring.asc \
    https://download.docker.com/linux/debian/gpg && \
    echo "deb [arch=$(dpkg --print-architecture) \
    signed-by=/usr/share/keyrings/docker-archive-keyring.asc] \
    https://download.docker.com/linux/debian \
    $(lsb_release -cs) stable" > /etc/apt/sources.list.d/docker.list && \
    apt-get update && apt-get install -y docker-ce-cli

# Install Semgrep (SAST - Static Application Security Testing)
RUN pip3 install semgrep --break-system-packages

# Install Gitleaks (secrets scanner)
RUN curl -sSL https://github.com/gitleaks/gitleaks/releases/download/v8.18.2/gitleaks_8.18.2_linux_arm64.tar.gz \
    | tar -xz -C /usr/local/bin gitleaks

# Install Conftest (Policy as Code)
RUN curl -sSL https://github.com/open-policy-agent/conftest/releases/download/v0.50.0/conftest_0.50.0_Linux_arm64.tar.gz \
    | tar -xz -C /usr/local/bin conftest

# Install Trivy (container scanner)
RUN curl -sfL https://raw.githubusercontent.com/aquasecurity/trivy/main/contrib/install.sh | sh -s -- -b /usr/local/bin

USER jenkins
RUN jenkins-plugin-cli --plugins "blueocean docker-workflow htmlpublisher"
```

___

## Building and running the Jenkins image

With the Dockerfile committed to the repository, build the custom image:

```bash
docker build -t myjenkins-ce3 CE3/jenkins/
```

The build will download the base image, install all dependencies, and produce a tagged image called `myjenkins-ce3`.

Stop the existing Jenkins container from CE2 and start a new one using the CE3 image:

```bash
docker stop jenkins-blueocean
docker rm jenkins-blueocean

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
  myjenkins-ce3
```

We reuse the same `jenkins-data` volume, which preserves the jobs and credentials configured in CE2.

After the container starts, verify that all security tools are installed correctly:

```bash
docker exec jenkins-blueocean semgrep --version   # Expected: 1.161.0
docker exec jenkins-blueocean gitleaks version    # Expected: 8.18.2
docker exec jenkins-blueocean conftest --version  # Expected: Conftest: 0.50.0
docker exec jenkins-blueocean trivy --version     # Expected: Version: 0.70.0
```

> **📸 SCREENSHOT**: Add a screenshot of the terminal showing the output of all four version commands above, confirming all tools are installed.

___

## Configuring credentials

The OWASP Dependency-Check tool queries the NVD (National Vulnerability Database) to check for known CVEs. Without an API Key (Application Programming Interface Key), requests to the NVD are heavily rate-limited and the analysis may fail.

**Obtaining the NVD API Key**

A free API Key can be obtained at `https://nvd.nist.gov/developers/request-an-api-key`. Fill in the form with a name and email address and the key will be sent by email.

**Storing the key securely in Jenkins**

The key must never be hardcoded in any file in the repository. Instead, it is stored in Jenkins Credentials and injected into the build at runtime. This follows the principle of **no hardcoded secrets**.

Go to `http://localhost:8080/credentials` and add a new credential:

- **Kind**: `Secret text`
- **Secret**: the NVD API Key received by email
- **ID**: `nvd-api-key`
- **Description**: `NVD API Key for OWASP Dependency-Check`
- **Scope**: `Global`

In the Jenkinsfile, the key is then injected at runtime using the `withCredentials` block:

```groovy
withCredentials([string(credentialsId: 'nvd-api-key', variable: 'NVD_API_KEY')]) {
    sh './gradlew dependencyCheckAnalyze -PnvdApiKey=$NVD_API_KEY || true'
}
```

The `withCredentials` block ensures that `$NVD_API_KEY` is available as an environment variable only for the duration of that command. The value is masked in the build logs and never stored in any file.

<hr style="height:2px; background-color:navajowhite;">

# Chapter 2 — Unit Tests and Code Coverage

## Why add tests now?

The CE2 pipeline had no unit tests in the `tut-basic-gradle` project — the Test stage was present but reported `NO-SOURCE`. For CE3, unit tests are required for two reasons:

1. The JaCoCo Quality Gate requires tests to run in order to measure coverage;
2. The pipeline should validate that the application logic is correct before running security scans.

Three test classes were created under `CE2/tut-basic-gradle/src/test/java/com/greglturnquist/payroll/`.

___

## Unit tests added

**`EmployeeTest.java`** — tests the `Employee` entity class, which is the core model of the application. Tests cover the constructor, all getters and setters, `equals()`, `hashCode()`, and `toString()` methods:

```java
package com.greglturnquist.payroll;

import org.junit.jupiter.api.Test;
import static org.junit.jupiter.api.Assertions.*;

public class EmployeeTest {

    @Test
    void testEmployeeConstructor() {
        Employee employee = new Employee("Bilbo", "Baggins", "burglar");
        assertEquals("Bilbo", employee.getFirstName());
        assertEquals("Baggins", employee.getLastName());
        assertEquals("burglar", employee.getDescription());
    }

    @Test
    void testEmployeeSetters() {
        Employee employee = new Employee("Bilbo", "Baggins", "burglar");
        employee.setFirstName("Frodo");
        employee.setLastName("Baggins");
        employee.setDescription("thief");
        assertEquals("Frodo", employee.getFirstName());
        assertEquals("Baggins", employee.getLastName());
        assertEquals("thief", employee.getDescription());
    }

    @Test
    void testEmployeeId() {
        Employee employee = new Employee("Bilbo", "Baggins", "burglar");
        employee.setId(1L);
        assertEquals(1L, employee.getId());
    }

    @Test
    void testEmployeeNullId() {
        Employee employee = new Employee("Bilbo", "Baggins", "burglar");
        assertNull(employee.getId());
    }

    @Test
    void testEmployeeEquals() {
        Employee e1 = new Employee("Bilbo", "Baggins", "burglar");
        Employee e2 = new Employee("Bilbo", "Baggins", "burglar");
        e1.setId(1L);
        e2.setId(1L);
        assertEquals(e1, e2);
    }

    @Test
    void testEmployeeNotEquals() {
        Employee e1 = new Employee("Bilbo", "Baggins", "burglar");
        Employee e2 = new Employee("Frodo", "Baggins", "thief");
        assertNotEquals(e1, e2);
    }

    @Test
    void testEmployeeEqualsNull() {
        Employee e1 = new Employee("Bilbo", "Baggins", "burglar");
        assertNotEquals(null, e1);
    }

    @Test
    void testEmployeeEqualsSameObject() {
        Employee e1 = new Employee("Bilbo", "Baggins", "burglar");
        assertEquals(e1, e1);
    }

    @Test
    void testEmployeeHashCode() {
        Employee e1 = new Employee("Bilbo", "Baggins", "burglar");
        Employee e2 = new Employee("Bilbo", "Baggins", "burglar");
        e1.setId(1L);
        e2.setId(1L);
        assertEquals(e1.hashCode(), e2.hashCode());
    }

    @Test
    void testEmployeeToString() {
        Employee employee = new Employee("Bilbo", "Baggins", "burglar");
        String result = employee.toString();
        assertNotNull(result);
        assertTrue(result.contains("Bilbo"));
        assertTrue(result.contains("Baggins"));
    }
}
```

___

**`HomeControllerTest.java`** — tests the `HomeController` class, which handles the web request for the main page and returns the view name:

```java
package com.greglturnquist.payroll;

import org.junit.jupiter.api.Test;
import static org.junit.jupiter.api.Assertions.*;

public class HomeControllerTest {

    @Test
    void testIndexReturnsCorrectView() {
        HomeController controller = new HomeController();
        String result = controller.index();
        assertEquals("index", result);
    }
}
```

___

**`DatabaseLoaderTest.java`** — tests the `DatabaseLoader` class using Mockito to mock the `EmployeeRepository`. Mockito is a Java library that allows creating mock objects — fake implementations of interfaces or classes — so that we can test a class in isolation without requiring a real database connection:

```java
package com.greglturnquist.payroll;

import org.junit.jupiter.api.Test;
import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.Mockito.*;

public class DatabaseLoaderTest {

    @Test
    void testDatabaseLoaderInstantiation() {
        EmployeeRepository mockRepo = mock(EmployeeRepository.class);
        DatabaseLoader loader = new DatabaseLoader(mockRepo);
        assertNotNull(loader);
    }
}
```

The Mockito dependencies were added to `build.gradle`:

```groovy
testImplementation 'org.mockito:mockito-core:4.8.0'
testImplementation 'org.mockito:mockito-junit-jupiter:4.8.0'
```

___

## JaCoCo configuration

JaCoCo was added to `CE2/tut-basic-gradle/build.gradle` to measure and enforce code coverage.

First, the `jacoco` plugin was added to the plugins block:

```groovy
plugins {
    id 'org.springframework.boot' version '2.7.18'
    id 'io.spring.dependency-management' version '1.1.4'
    id 'java'
    id 'org.siouan.frontend-jdk11' version '6.0.0'
    id 'war'
    id 'org.owasp.dependencycheck' version '9.0.7'
    id 'jacoco'
}
```

Then, the JaCoCo configuration was added at the end of the file:

```groovy
jacoco {
    toolVersion = '0.8.11'
}

jacocoTestReport {
    dependsOn test
    reports {
        xml.required = true
        html.required = true
    }
}

jacocoTestCoverageVerification {
    violationRules {
        rule {
            limit {
                minimum = 0.50
            }
        }
    }
}
```

The `jacocoTestCoverageVerification` task checks that instruction coverage meets the minimum threshold. If coverage is below 50%, it throws a build failure, which causes the Jenkins stage to fail and stops the pipeline.

The `toolVersion = '0.8.11'` is important — older versions of JaCoCo do not support Java 21, which is the version running on the host machine and inside the Jenkins container.

**Final coverage achieved: 82%**, well above the 50% threshold.

> **📸 SCREENSHOT**: Add a screenshot of the JaCoCo HTML report opened locally (`build/reports/jacoco/test/html/index.html`) showing the 82% total coverage across all classes.

<hr style="height:2px; background-color:navajowhite;">

# Chapter 3 — The Secure Pipeline

This chapter describes the complete `CE3/Jenkinsfile` and explains each stage in detail — what it does, why it does it, and what the key configuration choices mean.

___

## The complete Jenkinsfile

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

        stage('Coverage') {
            steps {
                echo 'Running test coverage with JaCoCo...'
                dir('CE2/tut-basic-gradle') {
                    sh './gradlew jacocoTestReport jacocoTestCoverageVerification'
                }
            }
            post {
                always {
                    publishHTML(target: [
                        allowMissing: true,
                        alwaysLinkToLastBuild: true,
                        keepAll: true,
                        reportDir: 'CE2/tut-basic-gradle/build/reports/jacoco/test/html',
                        reportFiles: 'index.html',
                        reportName: 'JaCoCo Coverage Report'
                    ])
                }
            }
        }

        stage('SAST') {
            steps {
                echo 'Running SAST with Semgrep...'
                sh '''
                    semgrep --config=auto \
                            --json \
                            --output=CE3/reports/semgrep-report.json \
                            --severity=ERROR \
                            CE2/tut-basic-gradle/src || true
                '''
            }
            post {
                always {
                    archiveArtifacts artifacts: 'CE3/reports/semgrep-report.json',
                                     allowEmptyArchive: true
                }
            }
        }

        stage('SCA') {
            steps {
                echo 'Running SCA with OWASP Dependency-Check...'
                dir('CE2/tut-basic-gradle') {
                    withCredentials([string(credentialsId: 'nvd-api-key', variable: 'NVD_API_KEY')]) {
                        sh './gradlew dependencyCheckAnalyze -PnvdApiKey=$NVD_API_KEY || true'
                    }
                }
            }
            post {
                always {
                    publishHTML(target: [
                        allowMissing: true,
                        alwaysLinkToLastBuild: true,
                        keepAll: true,
                        reportDir: 'CE2/tut-basic-gradle/build/reports/dependency-check',
                        reportFiles: 'dependency-check-report.html',
                        reportName: 'OWASP Dependency Check Report'
                    ])
                }
            }
        }

        stage('Policy Check') {
            steps {
                echo 'Running Policy as Code check with Conftest...'
                sh '''
                    conftest test \
                        --policy CE3/policies/pipeline-policy.rego \
                        CE2/tut-basic-gradle/Dockerfile
                '''
            }
        }

        stage('Trivy') {
            steps {
                echo 'Scanning Docker image with Trivy...'
                sh '''
                    trivy image \
                        --format json \
                        --output CE3/reports/trivy-report.json \
                        --exit-code 0 \
                        marcelosiro/tut-basic-gradle:latest || true
                '''
            }
            post {
                always {
                    archiveArtifacts artifacts: 'CE3/reports/trivy-report.json',
                                     allowEmptyArchive: true
                }
            }
        }

        stage('Gitleaks') {
            steps {
                echo 'Scanning for secrets with Gitleaks...'
                sh '''
                    gitleaks detect \
                        --source=. \
                        --report-format=json \
                        --report-path=CE3/reports/gitleaks-report.json \
                        --exit-code=0
                '''
            }
            post {
                always {
                    archiveArtifacts artifacts: 'CE3/reports/gitleaks-report.json',
                                     allowEmptyArchive: true
                }
            }
        }

        stage('Archive') {
            steps {
                echo 'Archiving artifacts...'
                archiveArtifacts artifacts: 'CE2/tut-basic-gradle/build/libs/*.war',
                                 allowEmptyArchive: true
            }
        }

    }
}
```

___

## Stage 1: Checkout

```groovy
stage('Checkout') {
    steps {
        echo 'Cloning the repository...'
        git url: 'https://github.com/Marcelosiro/DevSecOps-25-26-1251995.git',
                branch: 'master',
                credentialsId: 'GithubCredentials'
    }
}
```

Jenkins clones the repository from GitHub using the credentials stored under the ID `GithubCredentials`. This credential stores the GitHub username and a PAT (Personal Access Token) that was configured in CE2.

The pipeline uses `Pipeline script from SCM` — Jenkins reads the `CE3/Jenkinsfile` from the repository itself. This means the pipeline definition is version-controlled alongside the code it builds, which is the **Pipeline as Code** principle.

___

## Stage 2: Assemble

```groovy
stage('Assemble') {
    steps {
        echo 'Assembling...'
        dir('CE2/tut-basic-gradle') {
            sh './gradlew clean assemble'
        }
    }
}
```

The `dir()` block changes the working directory to the `tut-basic-gradle` project before running Gradle. The `clean` task removes any leftover artifacts from previous builds, and `assemble` compiles the code and packages it into a WAR (Web Application Archive) file.

We deliberately use `assemble` and not `build` — the `build` task would also run tests, but we want to run tests separately in their own stage so that if tests fail, the failure is attributed to the Test stage, not a combined Build stage.

___

## Stage 3: Test

```groovy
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
```

Gradle runs all JUnit 5 tests. The `post { always { junit } }` block publishes the test results in Jenkins regardless of whether tests pass or fail. Jenkins parses the XML (Extensible Markup Language) test result files generated by Gradle and displays them on the build page with a breakdown of passed, failed, and skipped tests.

The `allowEmptyResults: true` flag prevents the pipeline from failing if no test result files are found — this is a safety measure for the case where tests produce no output due to a compilation error.

> **📸 SCREENSHOT**: Add a screenshot of the Jenkins build page showing the Test Results section with the list of test methods that passed.

___

## Stage 4: Coverage

```groovy
stage('Coverage') {
    steps {
        echo 'Running test coverage with JaCoCo...'
        dir('CE2/tut-basic-gradle') {
            sh './gradlew jacocoTestReport jacocoTestCoverageVerification'
        }
    }
    post {
        always {
            publishHTML(target: [
                allowMissing: true,
                alwaysLinkToLastBuild: true,
                keepAll: true,
                reportDir: 'CE2/tut-basic-gradle/build/reports/jacoco/test/html',
                reportFiles: 'index.html',
                reportName: 'JaCoCo Coverage Report'
            ])
        }
    }
}
```

This stage runs two Gradle tasks:

- `jacocoTestReport` generates the HTML and XML coverage reports from the test run;
- `jacocoTestCoverageVerification` checks that instruction coverage meets the 50% minimum. If it does not, Gradle throws an exception, the `sh` command returns a non-zero exit code, and the Jenkins stage fails — **stopping the pipeline**.

The `publishHTML` block in the `post { always { } }` section makes the JaCoCo HTML report accessible directly from the Jenkins build page under a "JaCoCo Coverage Report" link, regardless of whether the stage passed or failed.

> **📸 SCREENSHOT**: Add a screenshot of the Jenkins build page showing the JaCoCo Coverage Report link and the coverage percentage displayed.

___

## Stage 5: SAST with Semgrep

```groovy
stage('SAST') {
    steps {
        echo 'Running SAST with Semgrep...'
        sh '''
            semgrep --config=auto \
                    --json \
                    --output=CE3/reports/semgrep-report.json \
                    --severity=ERROR \
                    CE2/tut-basic-gradle/src || true
        '''
    }
    post {
        always {
            archiveArtifacts artifacts: 'CE3/reports/semgrep-report.json',
                             allowEmptyArchive: true
        }
    }
}
```

Semgrep scans all Java and JavaScript source files in `CE2/tut-basic-gradle/src`.

Key flags explained:

- `--config=auto` — Semgrep automatically selects the most relevant rules for the detected languages (Java, JavaScript) without requiring a manual rule set;
- `--json` — outputs results in JSON format instead of human-readable text, making the report machine-parseable and archivable;
- `--output=CE3/reports/semgrep-report.json` — saves the report to the `CE3/reports` folder inside the workspace;
- `--severity=ERROR` — only flags findings of ERROR severity. Lower-severity findings (WARNING, INFO) are still detected but do not contribute to the exit code;
- `|| true` — prevents the pipeline from failing even if Semgrep finds issues. This is intentional: we want to **collect the report first** and review findings before enforcing the gate. Removing `|| true` would turn this into a hard Quality Gate.

The report is archived as a build artifact, making it downloadable from the Jenkins build page.

> **📸 SCREENSHOT**: Add a screenshot of the Jenkins build page showing the SAST stage passed and the archived `semgrep-report.json` file in the build artifacts.

___

## Stage 6: SCA with OWASP Dependency-Check

```groovy
stage('SCA') {
    steps {
        echo 'Running SCA with OWASP Dependency-Check...'
        dir('CE2/tut-basic-gradle') {
            withCredentials([string(credentialsId: 'nvd-api-key', variable: 'NVD_API_KEY')]) {
                sh './gradlew dependencyCheckAnalyze -PnvdApiKey=$NVD_API_KEY || true'
            }
        }
    }
    post {
        always {
            publishHTML(target: [
                allowMissing: true,
                alwaysLinkToLastBuild: true,
                keepAll: true,
                reportDir: 'CE2/tut-basic-gradle/build/reports/dependency-check',
                reportFiles: 'dependency-check-report.html',
                reportName: 'OWASP Dependency Check Report'
            ])
        }
    }
}
```

The OWASP Dependency-Check Gradle plugin (`org.owasp.dependencycheck` version `9.0.7`) was added to `build.gradle`. It reads all declared dependencies and checks each against the NVD.

The NVD API Key is injected at runtime using `withCredentials`. The `string()` binding retrieves the secret from Jenkins Credentials and makes it available as `$NVD_API_KEY` for the duration of the `sh` block. The key is automatically masked in the build logs.

The `-PnvdApiKey=$NVD_API_KEY` flag passes the key as a Gradle project property. In `build.gradle`, the `dependencyCheck` block reads it with `project.findProperty('nvdApiKey')`:

```groovy
dependencyCheck {
    format = 'HTML'
    outputDirectory = 'build/reports/dependency-check'
    nvd {
        apiKey = project.findProperty('nvdApiKey') ?: ''
    }
}
```

The `publishHTML` block makes the generated HTML report accessible from the Jenkins build page under the "OWASP Dependency Check Report" link.

> **📸 SCREENSHOT**: Add a screenshot of the OWASP Dependency Check Report page in Jenkins, showing the list of dependencies analysed and any CVEs found.

___

## Stage 7: Policy Check with Conftest

```groovy
stage('Policy Check') {
    steps {
        echo 'Running Policy as Code check with Conftest...'
        sh '''
            conftest test \
                --policy CE3/policies/pipeline-policy.rego \
                CE2/tut-basic-gradle/Dockerfile
        '''
    }
}
```

Conftest parses the Dockerfile into a structured format and evaluates each rule in `CE3/policies/pipeline-policy.rego` against it. If any `deny` rule matches, Conftest exits with a non-zero code and the stage fails — **stopping the pipeline**. This is a hard Quality Gate with no `|| true`.

The policies defined in `CE3/policies/pipeline-policy.rego`:

```rego
package main

# Rule 1: Dockerfile must not use 'latest' tag in base images
deny[msg] {
    input[i].Cmd == "from"
    val := input[i].Value
    contains(val[0], ":latest")
    msg := sprintf("Dockerfile uses 'latest' tag in FROM instruction: %s", [val[0]])
}

# Rule 2: Dockerfile must not expose port 22 (SSH)
deny[msg] {
    input[i].Cmd == "expose"
    val := input[i].Value
    val[0] == "22"
    msg := "Dockerfile exposes port 22 (SSH) which is a security risk"
}

# Rule 3: Dockerfile must not run as root user
deny[msg] {
    input[i].Cmd == "user"
    val := input[i].Value
    val[0] == "root"
    msg := "Dockerfile runs as root user which is a security risk"
}
```

**Rule 1 — No `:latest` tag**: Using `:latest` in a `FROM` instruction is dangerous because the base image can change unexpectedly between builds. This breaks reproducibility and can silently introduce vulnerabilities. Always using a specific version tag (e.g., `tomcat:9.0-jdk11-temurin`) ensures the build is deterministic.

**Rule 2 — No port 22 (SSH (Secure Shell))**: Exposing SSH port 22 in a container opens an attack vector for unauthorized remote access. Application containers should only expose the ports their service actually needs.

**Rule 3 — No `USER root`**: Running a container as `root` means that if an attacker gains code execution inside the container, they have full root privileges, which can be used to escape the container or compromise the host. Containers should always run as a non-root user.

> **📸 SCREENSHOT**: Add a screenshot of the Policy Check stage in Jenkins showing it passed, with the console output showing the message `3 tests, 3 passed, 0 warnings, 0 failures, 0 exceptions`.

___

## Stage 8: Trivy Container Scanning

```groovy
stage('Trivy') {
    steps {
        echo 'Scanning Docker image with Trivy...'
        sh '''
            trivy image \
                --format json \
                --output CE3/reports/trivy-report.json \
                --exit-code 0 \
                marcelosiro/tut-basic-gradle:latest || true
        '''
    }
    post {
        always {
            archiveArtifacts artifacts: 'CE3/reports/trivy-report.json',
                             allowEmptyArchive: true
        }
    }
}
```

Trivy scans the `marcelosiro/tut-basic-gradle:latest` Docker image that was pushed to Docker Hub in CE2. It checks every package installed in the image — the Debian OS base, the JDK, Tomcat, and any other software — against multiple vulnerability databases.

The `--exit-code 0` flag means the stage **does not fail** even if vulnerabilities are found. This is intentional for CE3 — the report is generated for visibility. In a production pipeline, changing `--exit-code` to `1` would turn this into a hard Quality Gate that fails the build if any vulnerabilities above a configurable severity are found.

The JSON report is archived as a build artifact.

> **📸 SCREENSHOT**: Add a screenshot of the Jenkins build page showing the Trivy stage passed and the archived `trivy-report.json` in the build artifacts.

___

## Stage 9: Gitleaks Secrets Scanning

```groovy
stage('Gitleaks') {
    steps {
        echo 'Scanning for secrets with Gitleaks...'
        sh '''
            gitleaks detect \
                --source=. \
                --report-format=json \
                --report-path=CE3/reports/gitleaks-report.json \
                --exit-code=0
        '''
    }
    post {
        always {
            archiveArtifacts artifacts: 'CE3/reports/gitleaks-report.json',
                             allowEmptyArchive: true
        }
    }
}
```

Gitleaks scans the entire workspace directory recursively, including the full Git history, looking for patterns that match known secret formats — API keys, tokens, passwords, private keys, and similar sensitive data.

The `--source=.` flag scans the current directory. The `--exit-code=0` flag means the stage does not fail if secrets are found — again, for CE3 we collect the report without enforcing. In production, `--exit-code=1` would block deployment if secrets are detected.

The JSON report is archived as a build artifact.

> **📸 SCREENSHOT**: Add a screenshot of the Jenkins build page showing the Gitleaks stage passed and the archived `gitleaks-report.json` in the build artifacts.

___

## Stage 10: Archive

```groovy
stage('Archive') {
    steps {
        echo 'Archiving artifacts...'
        archiveArtifacts artifacts: 'CE2/tut-basic-gradle/build/libs/*.war',
                         allowEmptyArchive: true
    }
}
```

The final stage archives the compiled WAR file as a Jenkins build artifact. This makes the deployable artifact available for download directly from the Jenkins build page. The `allowEmptyArchive: true` flag prevents the stage from failing if the WAR file is not present (for example, if Assemble failed earlier).

<hr style="height:2px; background-color:navajowhite;">

# Quality Gates

This section summarises the Quality Gates configured in the pipeline and provides evidence of them working correctly.

## Coverage Quality Gate

The JaCoCo task `jacocoTestCoverageVerification` enforces a minimum of **50% instruction coverage**.

| Threshold | Actual coverage | Result |
|---|---|---|
| 50% | 82% | ✅ Pass |

If coverage dropped below 50%, the `jacocoTestCoverageVerification` task would throw an exception:

```
Rule violated for bundle basic: instructions covered ratio is 0.3, but expected minimum is 0.5
```

This was tested locally during development by temporarily lowering the threshold, confirming the gate works correctly.

___

## Policy Check Quality Gate

Conftest enforces zero policy violations. If any rule in `pipeline-policy.rego` matches the Dockerfile, Conftest exits with a non-zero code and the stage fails.

The `tut-basic-gradle` Dockerfile passes all three rules:

```dockerfile
FROM tomcat:9.0-jdk11-temurin    ← no :latest tag ✅
RUN rm -rf /usr/local/tomcat/webapps/*
COPY build/libs/*.war /usr/local/tomcat/webapps/ROOT.war
EXPOSE 8080                      ← not port 22 ✅
CMD ["catalina.sh", "run"]       ← no USER root ✅
```

___

## Demonstrating a Quality Gate failure

To demonstrate the Quality Gate working as intended, `USER root` was temporarily added to the Dockerfile:

```dockerfile
FROM tomcat:9.0-jdk11-temurin
RUN rm -rf /usr/local/tomcat/webapps/*
COPY build/libs/*.war /usr/local/tomcat/webapps/ROOT.war
EXPOSE 8080
USER root                        ← intentional violation
CMD ["catalina.sh", "run"]
```

The pipeline was run, and it failed at the Policy Check stage with the following output:

```
FAIL - CE2/tut-basic-gradle/Dockerfile - main - Dockerfile runs as root user which is a security risk
3 tests, 2 passed, 0 warnings, 1 failure, 0 exceptions
```

Because the Policy Check stage has no `|| true`, Conftest's non-zero exit code propagated to Jenkins and marked the stage as failed. All subsequent stages (Trivy, Gitleaks, Archive) were skipped.

> **📸 SCREENSHOT**: Add a screenshot of the Jenkins pipeline Stage View showing the Policy Check stage in red (failed), with the subsequent stages shown as skipped. This is the key evidence that the Quality Gate is enforced.

After capturing the screenshot, the `USER root` line was removed and the pipeline ran successfully again.

> **📸 SCREENSHOT**: Add a screenshot of the Jenkins pipeline Stage View showing the complete successful run with all ten stages green.

<hr style="height:2px; background-color:navajowhite;">

# Validation

After completing the implementation, the following was verified:

### All stages pass successfully

The pipeline runs end-to-end with all ten stages completing successfully.

> **📸 SCREENSHOT**: Add a screenshot of the full Jenkins pipeline Stage View (the blue ocean or classic view) showing all stages — Checkout, Assemble, Test, Coverage, SAST, SCA, Policy Check, Trivy, Gitleaks, Archive — in green.

___

### Test results published

Unit tests ran successfully with results published in Jenkins.

> **📸 SCREENSHOT**: Add a screenshot of the Jenkins Test Results page showing the number of tests that passed (should show the EmployeeTest, HomeControllerTest, and DatabaseLoaderTest results).

___

### JaCoCo coverage report accessible

The JaCoCo HTML report is accessible directly from the Jenkins build page.

> **📸 SCREENSHOT**: Add a screenshot of the JaCoCo Coverage Report page in Jenkins showing the overall 82% instruction coverage.

___

### OWASP report accessible

The OWASP Dependency Check HTML report is accessible from the Jenkins build page.

> **📸 SCREENSHOT**: Add a screenshot of the OWASP Dependency Check Report in Jenkins showing the dependencies scanned and any CVEs found.

___

### Security reports archived

All security reports are available as downloadable artifacts in the Jenkins build.

> **📸 SCREENSHOT**: Add a screenshot of the Jenkins build artifacts section showing all archived files: `semgrep-report.json`, `trivy-report.json`, and `gitleaks-report.json`.

___

### Repository tag

At the end of the exercise, the repository was tagged with `CE3`:

```bash
git tag CE3
git push origin CE3
```

<hr style="height:2px; background-color:navajowhite;">

# Summary

Throughout CE3, the following was implemented:

- Built a **custom Jenkins Docker image** with Semgrep 1.161.0, Gitleaks 8.18.2, Conftest 0.50.0, and Trivy 0.70.0 pre-installed, keeping the entire security toolchain version-controlled as `CE3/jenkins/Dockerfile`;

- Added **unit tests** to the `tut-basic-gradle` Spring Boot application covering the `Employee`, `HomeController`, and `DatabaseLoader` classes, achieving **82% instruction coverage** — well above the 50% Quality Gate threshold;

- Configured **JaCoCo** with `toolVersion = '0.8.11'` (required for Java 21 compatibility) and a minimum coverage threshold of 50%, turning test coverage into an enforced Quality Gate that fails the pipeline if coverage drops;

- Added a **SAST stage** using Semgrep to scan Java source code for ERROR-severity vulnerabilities using auto-selected rules, with the report archived as a JSON artifact;

- Added an **SCA stage** using the OWASP Dependency-Check Gradle plugin to identify known CVEs in project dependencies, with the NVD API Key stored securely in Jenkins Credentials and injected at runtime — never hardcoded;

- Defined three **security policies** in Rego language for Conftest: no `:latest` Docker image tags, no exposed SSH port 22, and no `USER root` in containers. This stage is a hard Quality Gate that stops the pipeline on any violation;

- **Demonstrated the Policy Check Quality Gate** by intentionally adding `USER root` to the Dockerfile, causing the pipeline to fail. The violation was then fixed and the pipeline ran successfully again;

- Added a **Trivy container scanning stage** to check for vulnerabilities in the `tut-basic-gradle` Docker image itself, covering OS packages and the JDK that would not be detected by OWASP;

- Added a **Gitleaks secrets scanning stage** to detect accidentally committed credentials in the repository history;

- Applied the principle of **no hardcoded secrets** throughout — all sensitive values (GitHub PAT, NVD API Key) are stored in Jenkins Credentials and injected at runtime using `withCredentials`;

- Applied the principle of **Pipeline as Code** — the entire secure pipeline is defined in `CE3/Jenkinsfile` and version-controlled alongside the application code.
