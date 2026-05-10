# Class Exercise 3 - Secure CI/CD Pipelines
#### DevSecOps 2025/2026 - 1251995

Author: Marcelo Rocha

<hr style="height:2px; background-color:navajowhite;">

# Overview

This technical report documents the implementation of CE3, focused on **Secure CI/CD (Continuous Integration / Continuous Delivery) Pipelines**. The goal is to extend the CI/CD pipeline built in CE2 by embedding security checks at every stage — transforming a standard pipeline into a **DevSecOps** pipeline.

The core principle is **Shift Left Security**: instead of checking for security issues after deployment, we integrate automated security scans directly into the pipeline. Every time code is pushed, it is automatically scanned for vulnerabilities, insecure dependencies, policy violations, and leaked secrets.

This document is shaped like a tutorial. Each section explains what was done, why it was done, and how to reproduce it.

> Note: This setup was developed on a macOS arm64 machine (Apple Silicon). All commands assume a macOS/Linux environment. The Jenkins container runs Linux arm64.

<hr style="height:2px; background-color:navajowhite;">

# Table of Contents

- [Before Everything — Key Concepts](#before-everything--key-concepts)
- [Project Structure](#project-structure)
- [Chapter 1 — Preparing the Jenkins Environment](#chapter-1--preparing-the-jenkins-environment)
  - [The Jenkins Dockerfile](#the-jenkins-dockerfile)
  - [Building and running Jenkins](#building-and-running-jenkins)
  - [Running SonarQube](#running-sonarqube)
  - [Jenkins tools and plugins](#jenkins-tools-and-plugins)
  - [Configuring credentials](#configuring-credentials)
- [Chapter 2 — Unit Tests and Code Coverage](#chapter-2--unit-tests-and-code-coverage)
  - [Unit tests added](#unit-tests-added)
  - [JaCoCo configuration](#jacoco-configuration)
- [Chapter 3 — The Secure Pipeline](#chapter-3--the-secure-pipeline)
  - [The complete Jenkinsfile](#the-complete-jenkinsfile)
  - [Stage 1: Checkout](#stage-1-checkout)
  - [Stage 2: Assemble](#stage-2-assemble)
  - [Stage 3: Test](#stage-3-test)
  - [Stage 4: Coverage](#stage-4-coverage)
  - [Stage 5: Build Docker Image](#stage-5-build-docker-image)
  - [Stage 6: SAST with Semgrep](#stage-6-sast-with-semgrep)
  - [Stage 7: SonarQube Analysis](#stage-7-sonarqube-analysis)
  - [Stage 8: SCA with OWASP Dependency-Check](#stage-8-sca-with-owasp-dependency-check)
  - [Stage 9: Trivy Container Scanning](#stage-9-trivy-container-scanning)
  - [Stage 10: Policy Check with Conftest](#stage-10-policy-check-with-conftest)
  - [Stage 11: Gitleaks Secrets Scanning](#stage-11-gitleaks-secrets-scanning)
  - [Stage 12: Archive](#stage-12-archive)
- [Quality Gates](#quality-gates)
- [Validation](#validation)
- [Summary](#summary)

<hr style="height:2px; background-color:navajowhite;">

# Before Everything — Key Concepts

## What is DevSecOps?

DevSecOps stands for **Development, Security, and Operations**. It integrates security practices into the DevOps workflow. Rather than treating security as a separate phase after the application is built, DevSecOps makes every pipeline stage responsible for security.

```
Traditional:   Code → Build → Test → Deploy → [Security team checks] → Fix → Redeploy
Shift Left:    Code → [Security] → Build → [Security] → Test → [Security] → Deploy
```

___

## What is a Quality Gate?

A Quality Gate is an **automated decision point** that stops the build if thresholds are not met:

- if test coverage drops below the threshold 0→ **pipeline fails**
- if the Dockerfile violates a security policy → **pipeline fails**

Without Quality Gates, insecure code can still be deployed.

___

## The Security Pillars and Tools

| Pillar                                           | Tool                   | What it checks                                 |
|--------------------------------------------------|------------------------|------------------------------------------------|
| **SAST** (Static Application Security Testing)   | Semgrep + SonarQube    | Source code vulnerabilities and code quality   |
| **SCA** (Software Composition Analysis)          | OWASP Dependency-Check | Library/dependency vulnerabilities (CVEs)      |
| **Policy as Code**                               | Conftest + Rego        | Infrastructure and pipeline policy compliance  |
| **Secrets Detection**                            | Gitleaks               | Accidentally committed secrets                 |
| **Container Scanning**                           | Trivy                  | Docker image OS and library vulnerabilities    |
| **Code Coverage**                                | JaCoCo                 | Minimum 80% test coverage enforced             |

___

### Semgrep
Semgrep reads source code **without executing it** and looks for patterns matching known vulnerability signatures. It supports Java and JavaScript and uses rules written in YAML (YAML Ain't Markup Language). It generates a JSON (JavaScript Object Notation) report archived in Jenkins.
___
### SonarQube
SonarQube is a continuous code quality and security platform. It performs deep static analysis detecting bugs, code smells, security vulnerabilities, and tracks metrics like coverage and duplications over time. Unlike Semgrep which runs and exits, SonarQube runs as a **server** that receives analysis reports and stores historical data. It provides a rich visual dashboard at `http://localhost:9000`.
___
### OWASP Dependency-Check
OWASP (Open Web Application Security Project) Dependency-Check checks each project library against the NVD (National Vulnerability Database), a public database maintained by NIST (National Institute of Standards and Technology) listing all known CVEs (Common Vulnerabilities and Exposures). In this pipeline it runs as a Jenkins tool (not a Gradle plugin) for better separation of concerns.
___
### Conftest + Rego
Conftest tests **configuration files against policies** written in Rego, the language of OPA (Open Policy Agent). Rules are written once and enforced automatically on every build. If violated, Conftest returns a non-zero exit code and the pipeline fails — a hard Quality Gate.
___
### Gitleaks
Gitleaks scans the entire Git repository history for secrets — API (Application Programming Interface) keys, passwords, tokens, private keys. Even deleted secrets still exist in Git history and can be extracted. Gitleaks finds these before they become a problem.
___
### Trivy
Trivy is a comprehensive container image scanner. While OWASP checks Java libraries in `build.gradle`, Trivy scans the **actual Docker image** — OS packages, the JDK (Java Development Kit), Tomcat, and all installed software. Vulnerabilities in the base image would be missed by OWASP but caught by Trivy.
___
### JaCoCo
JaCoCo (Java Code Coverage) instruments Java bytecode at runtime to measure how much source code is executed during tests. It generates HTML (HyperText Markup Language) and XML (Extensible Markup Language) reports. In this pipeline, JaCoCo enforces a Quality Gate — if coverage drops below 80%, the pipeline fails.
___

With these concepts clear, let's see how the project is organized!

<hr style="height:2px; background-color:navajowhite;">

# Project Structure

```
CE3/
├── Jenkinsfile                         ← The secure CI/CD pipeline definition
├── jenkins/
│   └── Dockerfile                      ← Custom Jenkins image with security tools
├── policies/
│   └── pipeline-policy.rego            ← Security policies in Rego language
└── reports/                            ← Security reports archived here
```

The pipeline targets the `tut-basic-gradle` Spring Boot application from CE2.

**Separation of concerns**: the `build.gradle` contains **only project-specific configuration** (compilation, dependencies, JaCoCo). All security infrastructure (OWASP, SonarQube, Semgrep, Trivy, Gitleaks, Conftest) is defined exclusively in the `CE3/Jenkinsfile`. The project should not know about CI/CD infrastructure.
___
Time to roll up our sleeves and set up our secure Jenkins environment!

<hr style="height:2px; background-color:navajowhite;">

# Chapter 1 — Preparing the Jenkins Environment

## The Jenkins Dockerfile

The standard `jenkins/jenkins:lts-jdk17` image does not include security tools. A custom Docker image pre-installs everything needed, making versions fixed and reproducible.

`CE3/jenkins/Dockerfile`:

```dockerfile
FROM jenkins/jenkins:lts-jdk17
USER root

# Install basic dependencies and Docker CLI (Command Line Interface)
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

# Install Semgrep (SAST)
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

Each `RUN` instruction installs a specific tool:
- **Docker CLI** — allows Jenkins to run `docker build` commands, forwarded to the Docker-in-Docker (dind) container
- **Semgrep** — installed via pip (Python package manager). The `--break-system-packages` flag is required on newer Debian systems
- **Gitleaks 8.18.2** — pre-compiled binary for Linux arm64
- **Conftest 0.50.0** — pre-compiled binary for Linux arm64
- **Trivy** — installed via official install script, auto-detects platform

The final `USER jenkins` switches back to the non-root user — Jenkins should never run as root.

Our Dockerfile is ready — let's bring it to life!
___

## Building and running Jenkins

Build the custom image:

```bash
docker build -t myjenkins-ce3 CE3/jenkins/
```

Stop the existing Jenkins and start the new one:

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

The `--network jenkins` places Jenkins on the same Docker network as the dind container and SonarQube, enabling communication by hostname.

Verify all tools:

```bash
docker exec jenkins-blueocean semgrep --version   
docker exec jenkins-blueocean gitleaks version    
docker exec jenkins-blueocean conftest --version  
docker exec jenkins-blueocean trivy --version     
```

The ouput should look like this:
```bash
marcelosirocha@MacBookAir DevSecOps-25-26-1251995 % docker exec jenkins-blueocean semgrep --version 
1.161.0

marcelosirocha@MacBookAir DevSecOps-25-26-1251995 % docker exec jenkins-blueocean gitleaks version
8.18.2

marcelosirocha@MacBookAir DevSecOps-25-26-1251995 % docker exec jenkins-blueocean conftest --version 
Conftest: 0.50.0
OPA: 0.62.1

marcelosirocha@MacBookAir DevSecOps-25-26-1251995 % docker exec jenkins-blueocean trivy --version
Version: 0.70.0
Vulnerability DB:
  Version: 2
  UpdatedAt: 2026-05-08 12:57:39.380920574 +0000 UTC
  NextUpdate: 2026-05-09 12:57:39.380920274 +0000 UTC
  DownloadedAt: 2026-05-08 14:28:36.86591197 +0000 UTC
Java DB:
  Version: 1
  UpdatedAt: 2026-05-08 01:57:48.783648596 +0000 UTC
  NextUpdate: 2026-05-11 01:57:48.783648445 +0000 UTC
  DownloadedAt: 2026-05-08 14:30:50.392923254 +0000 UTC
```

Jenkins is up and running with all security tools installed. Now let's add SonarQube to the mix!

___

## Running SonarQube

SonarQube runs as a separate container on the same Docker network. Jenkins sends analysis reports to SonarQube using the hostname `sonarqube`:

```bash
docker run -d \
  --name sonarqube \
  --network jenkins \
  -p 9000:9000 \
  sonarqube:lts-community
```

After starting (takes 1-2 minutes), access `http://localhost:9000`. Default credentials: `admin` / `admin` — change password on first login.

A **Global Analysis Token** was created in SonarQube at `My Account → Security → Generate Tokens` (type: Global Analysis Token, name: `jenkins`). This token is stored in Jenkins Credentials.

SonarQube is live! Next, we need to configure some additional tools and plugins inside Jenkins to complete our security arsenal.
___

## Jenkins tools and plugins

**Plugins installed** (via `Manage Jenkins → Plugins`):
- `SonarQube Scanner` — enables `withSonarQubeEnv` and SonarQube server configuration
- `OWASP Dependency-Check` — enables the `dependencyCheck` and `dependencyCheckPublisher` pipeline steps

**Tools configured** (via `Manage Jenkins → Tools`):
- **SonarQube Scanner** version `6.2.1.4610` (name: `sonar-scanner`)
- **OWASP Dependency-Check** version `10.0.4` (name: `DC`)

**SonarQube Server configured** (via `Manage Jenkins → System → SonarQube servers`):
- Name: `sonarqube`
- Server URL: `http://sonarqube:9000`
- Authentication token: `sonarqube-token`

We use `http://sonarqube:9000` instead of `http://localhost:9000` because the Jenkins container cannot reach `localhost` of the host machine — it uses the Docker network hostname `sonarqube`.

All credentials are securely stored — no secrets in our code, ever! Now let's make sure our application has proper tests before we start scanning it.
___

## Configuring credentials

All sensitive values are stored in Jenkins Credentials and injected at runtime — **never hardcoded**.

Go to `http://localhost:8080/credentials` and add:

| ID                  | Kind                   | Value                                                         | How to obtain                                                                      |
|---------------------|------------------------|---------------------------------------------------------------|------------------------------------------------------------------------------------|
| `GithubCredentials` | Username with password | GitHub username (`Marcelosiro`) + PAT (Personal Access Token) | `https://github.com/settings/tokens` → Generate new token (classic) → scope `repo` |
| `nvd-api-key`       | Secret text            | NVD API Key                                                   | `https://nvd.nist.gov/developers/request-an-api-key` — free, sent by email         |
| `sonarqube-token`   | Secret text            | Global Analysis Token                                         | SonarQube → My Account → Security → Generate Tokens                                |

All credentials use **Scope: Global**.
[credentials](images/credentials.png)

<hr style="height:2px; background-color:navajowhite;">

# Chapter 2 — Unit Tests and Code Coverage

## Unit tests added

Three test classes were created under `CE2/tut-basic-gradle/src/test/java/com/greglturnquist/payroll/`:

**`EmployeeTest.java`** — tests the `Employee` entity (constructor, getters, setters, `equals()`, `hashCode()`, `toString()`):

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
    void testEmployeeEquals() {
        Employee e1 = new Employee("Bilbo", "Baggins", "burglar");
        Employee e2 = new Employee("Bilbo", "Baggins", "burglar");
        e1.setId(1L);
        e2.setId(1L);
        assertEquals(e1, e2);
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
    }

    // ... additional tests for setters, null checks, inequality
}
```

**`HomeControllerTest.java`** — tests the view name returned by the controller:

```java
@Test
void testIndexReturnsCorrectView() {
    HomeController controller = new HomeController();
    assertEquals("index", controller.index());
}
```

**`DatabaseLoaderTest.java`** — tests instantiation using Mockito to mock the repository:

```java
@Test
void testDatabaseLoaderInstantiation() {
    EmployeeRepository mockRepo = mock(EmployeeRepository.class);
    DatabaseLoader loader = new DatabaseLoader(mockRepo);
    assertNotNull(loader);
}
```

Mockito dependencies in `build.gradle`:

```groovy
testImplementation 'org.mockito:mockito-core:4.8.0'
testImplementation 'org.mockito:mockito-junit-jupiter:4.8.0'
```

___

## JaCoCo configuration

JaCoCo was added to `build.gradle` with an **80% threshold**:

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
                minimum = 0.8
            }
        }
    }
}
```

JaCoCo stays in `build.gradle` because it **instruments Java bytecode during the test run** — it must be integrated with Gradle's `test` task. Without it in `build.gradle`, Gradle would not generate coverage reports. All other security tools are external and defined exclusively in the Jenkinsfile.

**Final coverage achieved: 82%**

> **SCREENSHOT**: [JaCoCo HTML report showing 82% total coverage](images/JaCoCo_Coverage_Report.png)

Tests are in place and coverage is looking healthy at 82%. Time for the main event, building the secure pipeline!

<hr style="height:2px; background-color:navajowhite;">

# Chapter 3 — The Secure Pipeline

The pipeline runs 12 stages in this order:

```
Checkout → Assemble → Test → Coverage → Build Docker Image → SAST → SonarQube → SCA → Trivy → Policy Check → Gitleaks → Archive
```

Let's walk through each stage, one by one. Buckle up — this is where all the pieces come together!

---
## Stage 1: Checkout

First things first, we need to get the code. This stage clones the repository from GitHub:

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

- `git url:` — URL of the GitHub repository to clone
- `branch: 'master'` — branch to check out
- `credentialsId: 'GithubCredentials'` — reference to the credential stored in Jenkins (username + PAT)

Repository cloned successfully! Now let's compile the application.

___

## Stage 2: Assemble

With the code in hand, it's time to build the application:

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

- `dir('CE2/tut-basic-gradle')` — changes the working directory to the project folder
- `clean` — removes artifacts from previous builds
- `assemble` — compiles and packages into WAR (without running tests — those are in the next stage)

The application is compiled and packaged. Let's make sure it actually works!

___

## Stage 3: Test

No pipeline is complete without running the tests. Let's verify our application logic is correct:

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

- `./gradlew test` — runs all JUnit 5 unit tests
- `post { always { junit } }` — publishes test results in Jenkins even if tests fail
- `allowEmptyResults: true` — does not fail if no results are found (e.g. compilation error)

> **SCREENSHOT**: [Jenkins Test Results page](images/jenkins_test_results.png)

All tests green! But how much of our code did those tests actually cover? Let's find out.

___

## Stage 4: Coverage

This is where we enforce our first Quality Gate, the code coverage threshold:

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

- `jacocoTestReport` — generates HTML and XML coverage reports
- `jacocoTestCoverageVerification` — **Quality Gate**: fails if coverage < 80%
- `publishHTML` — makes the report accessible from the Jenkins build page
- `keepAll: true` — preserves reports from all builds

> ** SCREENSHOT**: [JaCoCo Coverage Report showing 82%](images/JaCoCo_Coverage_Report.png)

Coverage is at 82%, well above our 80% threshold. Now we need a Docker image for the container scanning stage later on.

___

## Stage 5: Build Docker Image

Before we can scan the container for vulnerabilities, we need to build it first:

```groovy
stage('Build Docker Image') {
    steps {
        echo 'Building Docker image...'
        dir('CE2/tut-basic-gradle') {
            sh 'docker build -t marcelosiro/tut-basic-gradle:latest .'
        }
    }
}
```

- `docker build` — builds the Docker image from the project's Dockerfile
- `-t marcelosiro/tut-basic-gradle:latest` — image name and tag (used by Trivy in a later stage)
- The command is executed by the Docker CLI inside Jenkins and forwarded to the dind (Docker-in-Docker) container

Docker image built and ready! Now the fun begins. Let's start the security scans.

___

## Stage 6: SAST with Semgrep

First security scan, Semgrep analyses the source code for vulnerability patterns without executing it:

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

- `--config=auto` — automatically selects relevant rules for the detected languages
- `--json` — JSON output for archiving
- `--output=CE3/reports/semgrep-report.json` — saves the report to the reports folder
- `--severity=ERROR` — only flags critical vulnerabilities
- `|| true` — informational scan, does not fail the pipeline
- `archiveArtifacts` — makes the report downloadable from the build page

> **SCREENSHOT**: [SAST stage passed, semgrep-report.json archived](images/sast_passed.png)

___

## Stage 7: SonarQube Analysis

SonarQube provides a more thorough analysis, tracking code quality metrics over time in a persistent dashboard:

```groovy
stage('SonarQube Analysis') {
    steps {
        echo 'Running SonarQube analysis...'
        withSonarQubeEnv('sonarqube') {
            script {
                def scannerHome = tool 'sonar-scanner'
                sh """
                    ${scannerHome}/bin/sonar-scanner \
                        -Dsonar.projectKey=tut-basic-gradle \
                        -Dsonar.projectName=tut-basic-gradle \
                        -Dsonar.sources=CE2/tut-basic-gradle/src/main/java \
                        -Dsonar.tests=CE2/tut-basic-gradle/src/test/java \
                        -Dsonar.java.binaries=CE2/tut-basic-gradle/build/classes/java/main
                """
            }
        }
    }
}
```

- `withSonarQubeEnv('sonarqube')` — automatically injects the server URL (`http://sonarqube:9000`) and the authentication token configured in Jenkins
- `tool 'sonar-scanner'` — retrieves the path to the SonarQube Scanner (version 6.2.1.4610) installed in Jenkins Tools
- `-Dsonar.projectKey` — unique project identifier in SonarQube
- `-Dsonar.sources` — path to the main Java source files
- `-Dsonar.tests` — path to the test source files
- `-Dsonar.java.binaries` — path to compiled `.class` files (required for accurate analysis)
- SonarQube runs as a separate server in a Docker container on the same `jenkins` network (see [Running SonarQube](#running-sonarqube))
- Results available at `http://localhost:9000/dashboard?id=tut-basic-gradle`

> **SCREENSHOT**: [SonarQube dashboard showing Bugs, Vulnerabilities, Code Smells and Quality Gate](images/sonarqube_report.png)

SonarQube analysis sent successfully! Check the dashboard at http://localhost:9000 for the full results. Now let's check if our dependencies have any known vulnerabilities.

___

## Stage 8: SCA with OWASP Dependency-Check

Time to check our third-party libraries. Even if our code is clean, a vulnerable dependency can compromise the entire application:

```groovy
stage('SCA') {
    steps {
        echo 'Running SCA with OWASP Dependency-Check...'
        withCredentials([string(credentialsId: 'nvd-api-key', variable: 'NVD_API_KEY')]) {
            dependencyCheck additionalArguments: """
                --scan CE2/tut-basic-gradle/src
                --scan CE2/tut-basic-gradle/build/libs
                --format XML
                --format HTML
                --nvdApiKey ${NVD_API_KEY}
                --out CE2/tut-basic-gradle/build/reports/dependency-check
            """, odcInstallation: 'DC'
        }
    }
    post {
        always {
            dependencyCheckPublisher pattern: 'CE2/tut-basic-gradle/build/reports/dependency-check/dependency-check-report.xml',
                                     stopBuild: false
        }
    }
}
```

- `withCredentials` — injects the NVD API Key as the environment variable `$NVD_API_KEY`
- `dependencyCheck` — uses the Jenkins tool (version 10.0.4, name `DC`) instead of a Gradle plugin (separation of concerns)
- `--scan` — directories to analyse (source code and compiled WARs)
- `--format XML --format HTML` — generates XML (for the publisher) and HTML (human-readable) reports
- `--nvdApiKey` — key to access the NVD database
- `--out` — directory where reports are saved
- `dependencyCheckPublisher` — reads the XML and displays results on the build page
- `stopBuild: false` — informational scan, does not fail the pipeline

> **SCREENSHOT**: [OWASP Dependency Check report in Jenkins](images/dependency-check_results.png)

Dependencies scanned and report published! But what about the Docker image itself? The base OS and installed packages might have their own vulnerabilities.
___

## Stage 9: Trivy Container Scanning

Trivy goes deeper than OWASP, it scans the entire Docker image, including the operating system layer:

```groovy
stage('Trivy Scan') {
    steps {
        echo 'Scanning Docker image with Trivy...'
        sh '''
            trivy image \
                --severity HIGH,CRITICAL \
                --format json \
                --output CE3/reports/trivy-report.json \
                --exit-code 0 \
                marcelosiro/tut-basic-gradle:latest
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

- `trivy image` — scans the Docker image built in Stage 5
- `--severity HIGH,CRITICAL` — filters only serious vulnerabilities
- `--format json` — JSON output for archiving
- `--exit-code 0` — informational scan, does not fail the pipeline (change to `1` for a Quality Gate)
- `marcelosiro/tut-basic-gradle:latest` — image to scan (OS, JDK, Tomcat, libraries)

> **SCREENSHOT**: [Trivy stage passed, trivy-report.json archived](images/trivy_scan.png)

Container scanned! Now let's enforce our infrastructure policies.

___

## Stage 10: Policy Check with Conftest

This is our second hard Quality Gate. Conftest checks that the Dockerfile follows our security policies, no exceptions:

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

- `conftest test` — evaluates the Dockerfile against the rules defined in the `.rego` file
- `--policy CE3/policies/pipeline-policy.rego` — path to the security rules
- **No `|| true`** — this is a **mandatory Quality Gate**. If any rule is violated, the pipeline fails

The policies defined in `CE3/policies/pipeline-policy.rego`:

```rego
package main

deny[msg] {
    input[i].Cmd == "from"
    val := input[i].Value
    contains(val[0], ":latest")
    msg := sprintf("Dockerfile uses 'latest' tag: %s", [val[0]])
}

deny[msg] {
    input[i].Cmd == "expose"
    val := input[i].Value
    val[0] == "22"
    msg := "Dockerfile exposes port 22 (SSH)"
}

deny[msg] {
    input[i].Cmd == "user"
    val := input[i].Value
    val[0] == "root"
    msg := "Dockerfile runs as root user"
}
```

- **Rule 1** — prohibits `:latest` in base images (breaks reproducibility)
- **Rule 2** — prohibits exposing port 22/SSH (attack vector)
- **Rule 3** — prohibits `USER root` (privilege escalation risk)

> **SCREENSHOT**: [Policy Check passed](images/policy_check.png)

All policies passed, our Dockerfile is clean! One more check to go.

___

## Stage 11: Gitleaks Secrets Scanning

Last security scan: let's make sure no secrets were accidentally committed to the repository history:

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

- `gitleaks detect` — scans the entire Git repository history
- `--source=.` — directory to scan
- `--report-format=json` — JSON output
- `--exit-code=0` — informational scan, does not fail the pipeline

> **SCREENSHOT**: [Gitleaks stage passed, gitleaks-report.json archived](images/gitleaks_stage.png)

Repository scanned for secrets! Time to wrap things up.
___

## Stage 12: Archive

Final stage, we need to archive the compiled application as a downloadable artifact:

```groovy
stage('Archive') {
    steps {
        echo 'Archiving artifacts...'
        archiveArtifacts artifacts: 'CE2/tut-basic-gradle/build/libs/*.war',
                         allowEmptyArchive: true
    }
}
```

- `archiveArtifacts` — saves the compiled WAR file as a build artifact in Jenkins
- `allowEmptyArchive: true` — does not fail if the WAR does not exist (e.g. a previous stage failed)

___

Your complete Jenkinsfile should look like this:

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

        stage('Build Docker Image') {
            steps {
                echo 'Building Docker image...'
                dir('CE2/tut-basic-gradle') {
                    sh 'docker build -t marcelosiro/tut-basic-gradle:latest .'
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

        stage('SonarQube Analysis') {
            steps {
                echo 'Running SonarQube analysis...'
                withSonarQubeEnv('sonarqube') {
                    script {
                        def scannerHome = tool 'sonar-scanner'
                        sh """
                            ${scannerHome}/bin/sonar-scanner \
                                -Dsonar.projectKey=tut-basic-gradle \
                                -Dsonar.projectName=tut-basic-gradle \
                                -Dsonar.sources=CE2/tut-basic-gradle/src/main/java \
                                -Dsonar.tests=CE2/tut-basic-gradle/src/test/java \
                                -Dsonar.java.binaries=CE2/tut-basic-gradle/build/classes/java/main
                        """
                    }
                }
            }
        }

        stage('SCA') {
            steps {
                echo 'Running SCA with OWASP Dependency-Check...'
                withCredentials([string(credentialsId: 'nvd-api-key', variable: 'NVD_API_KEY')]) {
                    dependencyCheck additionalArguments: """
                        --scan CE2/tut-basic-gradle/src
                        --scan CE2/tut-basic-gradle/build/libs
                        --format XML
                        --format HTML
                        --nvdApiKey ${NVD_API_KEY}
                        --out CE2/tut-basic-gradle/build/reports/dependency-check
                    """, odcInstallation: 'DC'
                }
            }
            post {
                always {
                    dependencyCheckPublisher pattern: 'CE2/tut-basic-gradle/build/reports/dependency-check/dependency-check-report.xml',
                                             stopBuild: false
                }
            }
        }

        stage('Trivy Scan') {
            steps {
                echo 'Scanning Docker image with Trivy...'
                sh '''
                    trivy image \
                        --severity HIGH,CRITICAL \
                        --format json \
                        --output CE3/reports/trivy-report.json \
                        --exit-code 0 \
                        marcelosiro/tut-basic-gradle:latest
                '''
            }
            post {
                always {
                    archiveArtifacts artifacts: 'CE3/reports/trivy-report.json',
                                     allowEmptyArchive: true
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

And that's it, all 12 stages complete! Let's review our Quality Gates and see how they protect the pipeline.


<hr style="height:2px; background-color:navajowhite;">

# Quality Gates

Two hard Quality Gates are configured:

| Stage        | Tool     | Threshold                | Effect                              |
|--------------|----------|--------------------------|-------------------------------------|
| Coverage     | JaCoCo   | 80% instruction coverage | Pipeline fails if < 80%             |
| Policy Check | Conftest | 0 violations             | Pipeline fails if any rule violated |

___

## Demonstrating a Quality Gate failure

To demonstrate the Policy Check Quality Gate, `USER root` was temporarily added to the Dockerfile:

```dockerfile
FROM tomcat:10.1-jdk17-temurin
RUN rm -rf /usr/local/tomcat/webapps/*
COPY build/libs/*.war /usr/local/tomcat/webapps/ROOT.war
EXPOSE 8080
USER root
CMD ["catalina.sh", "run"]
```

The pipeline failed at Policy Check:

```
FAIL - CE2/tut-basic-gradle/Dockerfile - Dockerfile runs as root user which is a security risk
3 tests, 2 passed, 0 warnings, 1 failure, 0 exceptions
```

> **SCREENSHOT**: [Jenkins pipeline Stage View showing Policy Check failed with subsequent stages skipped](images/policy_check_fail.png)

After removing `USER root`, the pipeline passed again.

Quality Gates are working as intended, the pipeline stops when security rules are violated. Let's validate everything one more time.

<hr style="height:2px; background-color:navajowhite;">

# Validation

### Successful build

All 12 stages completed successfully.

> **SCREENSHOT**: [Full pipeline Stage View](images/pipeline_stage_view.png)

Everything checks out! Let's wrap up with a summary of what we accomplished.

<hr style="height:2px; background-color:navajowhite;">

# Summary

With this CE3 implementation:

- Built a **custom Jenkins Docker image** with Semgrep 1.161.0, Gitleaks 8.18.2, Conftest 0.50.0, and Trivy 0.70.0 pre-installed
- Added **SonarQube** as a containerized code quality server providing deep static analysis and a persistent visual dashboard
- Used **OWASP Dependency-Check 10.0.4** as a Jenkins tool (not Gradle plugin) for SCA, scanning dependencies against the NVD
- Added **unit tests** achieving **82% code coverage** — above the 80% Quality Gate threshold
- Configured **JaCoCo** as the only security-adjacent tool in `build.gradle` — all other tools are external
- Added **Semgrep** for fast pattern-based SAST scanning of Java source code
- Added **Trivy** for container image scanning covering OS packages and the JDK
- Defined three **Conftest/Rego security policies** as a hard Quality Gate — no `:latest` tags, no SSH port 22, no `USER root`
- **Demonstrated Quality Gate enforcement** by intentionally violating the root user policy
- Added **Gitleaks** for secrets detection across the entire Git history
- Applied **no hardcoded secrets** — all sensitive values stored in Jenkins Credentials (`GithubCredentials`, `nvd-api-key`, `sonarqube-token`)
- Applied **separation of concerns** — `build.gradle` for the project, Jenkinsfile for all CI/CD security infrastructure
- Applied **Pipeline as Code** — the entire pipeline defined in `CE3/Jenkinsfile` and version-controlled
___
And with that, our secure CI/CD pipeline is complete. From code checkout to security scanning, every stage is automated, reproducible, and version-controlled. Ship it! 

