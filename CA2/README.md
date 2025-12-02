o# Class Assignment 2 - Build Tools
#### Devops2526-1251995-1252009
Authors: Marcelo Rocha and Vítor Hugo Barros

<hr style="height:2px; background-color:navajowhite;">

# Overview

This technical report is aimed at delivering a comprehensive guide to understanding the role, functionalities and application of build tools in software development.

This document is divided in three chapters:

 - Chapter 1 - Gradle
 - Chapter 2 - An overview of alternative build tools
 - Chapter 3 - Ant


This technical report is shaped like a tutorial. We invite the reader to only refer to the chapters and subchapters needed. If any additional info is needed to perform a task, links will be provided for other parts of this document.

>Note: All the members of this group use Mac computers, so every command and action taken on this technical report are based on the assumption that the reader is on a macOS environment.

<hr style="height:2px; background-color:navajowhite;">

# Table of contents

- [Overview](#overview)
- [Table of contents](#table-of-contents)
- [Before everything - What is a build tool?]()
- [Chapter 1 - Gradle](#chapter-1---gradle)
   - [Gradle](#gradle)
   - [Gradle Wrapper](#gradle-wrapper)
   - [Main Gradle commands](#main-git-commands)
       - [???](#adding-and-commiting-files)
       - [???](#checking-status-history-and-differences)
       - [???](#undoing-and-fixing)
   - [Implementing new functionalities on a Gradle build](#implementing-new-features-on-the-tcpecho-clientserver-apps)
       - [Analysis of the problem](#analysis-of-the-problem)
       - [Design of the solution](#design-of-the-solution)
       - [Implementation](#implementation)
           - [#Step 1: ???](#step-1-implementing-a-string-reversal-feature)
           - [#Step 2: ???](#step-2-implementing-a-case-reversal-feature)
           - [#Step 3: ???](#step-3-implementing-the-count-of-lower-case-characters-of-the-output-string)
       - [Last considerations](#last-considerations)
           - [???](#alternative-ways-to-revert-specific-changes-within-a-commit)
           - [???](#show-repository-activity-and-contributors)
   - [Summary of part 1 of CA2](#summary-of-part-1-of-ca1)
   - [Convert a Spring Boot application from Maven to Gradle](#implementing-new-features-on-the-tcpecho-clientserver-apps)
     - [Analysis of the problem](#analysis-of-the-problem-1)
     - [Design of the solution](#design-of-the-solution-1)
     - [Implementation](#implementation-1)
         - [#Step 1: ???](#step-1-create-a-local-branch-named-client)
         - [#Step 2: ???](#step-2-create-and-share-the-cool-devops-branch)
         - [#Step 3: ???](#step-3-implement-the-devops-is-cool-message-generator-function)
         - [#Step 4: ???](#step-4-update-the-tcpechoclient-to-handle-the-new-feature)
         - [#Step 5: ???](#step-5-merge-cool-devops-into-client-and-test-the-integrated-feature)
         - [#Step 6: ???](#step-6-merge-client-branch-into-master-and-perform-a-pull-request)
         - [Repository log](#repository-log)
     - [Last considerations](#last-considerations-1)
   - [Summary of part 2 of CA2](#summary-of-part-2-of-ca1-git-workflow)
- [Chapter 2 - An overview of alternative build tools](#chapter-2---an-overview-of-alternative-version-control-systems)
    - [Situations Where They Might Be Used](#situations-where-they-might-be-used)
    - [Design of Solution With Alternative Tools](#design-of-solution-with-alternative-tools)
- [Chapter 3 - Ant](#chapter-3---subversion)
  - [Implementing new functionalities on an Ant build](#implementing-new-features-on-the-tcpecho-clientserver-apps)
  - [Analysis of the problem](#analysis-of-the-problem)
  - [Design of the solution](#design-of-the-solution)
  - [Implementation](#implementation)
    - [#Step 1: ???](#step-1-implementing-a-string-reversal-feature)
    - [#Step 2: ???](#step-2-implementing-a-case-reversal-feature)
    - [#Step 3: ???](#step-3-implementing-the-count-of-lower-case-characters-of-the-output-string)
  - [Last considerations](#last-considerations)
  - [Summary of part 1 of CA2](#summary-of-part-1-of-ca1)
  - [Convert a Spring Boot application from Ant to Gradle](#implementing-new-features-on-the-tcpecho-clientserver-apps)
    - [Analysis of the problem](#analysis-of-the-problem-1)
    - [Design of the solution](#design-of-the-solution-1)
      - [Implementation](#implementation-1)
      - [#Step 1: ???](#step-1-create-a-local-branch-named-client)
      - [#Step 2: ???](#step-2-create-and-share-the-cool-devops-branch)
      - [#Step 3: ???](#step-3-implement-the-devops-is-cool-message-generator-function)
      - [#Step 4: ???](#step-4-update-the-tcpechoclient-to-handle-the-new-feature)
      - [#Step 5: ???](#step-5-merge-cool-devops-into-client-and-test-the-integrated-feature)
      - [#Step 6: ???](#step-6-merge-client-branch-into-master-and-perform-a-pull-request)
  - [Last considerations](#last-considerations-1)
  - [Summary of part 2 of CA2](#summary-of-part-2-of-ca1-git-workflow)

- [Conclusion and self-evaluation](#conclusion-and-self-evaluation)
<hr style="height:2px; background-color:navajowhite;">

# Chapter 1 - Gradle

### Before everything - What is a build tool?
Before we dive into Gradle, it’s important to understand what build tools are and why they’re so helpful in software development.

Build tools are applications that automate the compilation, testing, packaging, and even deployment of code. Modern projects involve many files and dependencies, making the manual process time-consuming and prone to errors, by utilizing this tools alot of the work and problems can be reduced.

These tools simplify development by defining tasks and workflows that run consistently, managing dependencies, executing tests automatically, and reducing repetitive work.

<hr style="height:2px; background-color:navajowhite;">

### Gradle

Now that we understand the role of build tools, we can take a closer look at Gradle, one of the most modern and flexible build systems used in the Java ecosystem.

Gradle is a build automation tool valued for its flexibility in building software, that streamlines compiling, linking, packaging, testing, and deploying code, making the development process more consistent and reliable.

It supports languages like Java, Scala, Groovy, Android, and C/C++. Unlike XML-based tools, it uses a Groovy-based or Kotlin-based Domain-Specific Language (DSL), making it easy to define and customize tasks. Gradle enables developers to efficiently build, test, and deploy software across multiple platforms.

<hr style="height:2px; background-color:navajowhite;">

### Gradle Wrapper

The Gradle Wrapper ensures that a project always uses a specific Gradle version, regardless of what’s or if it's installed on a developer’s machine. It consists of a few files included in the project that automatically download and run the correct version when executing tasks.

This makes it easy to share projects with developers who don’t have Gradle installed, ensures reproducible builds, and helps teams avoid version conflicts, guaranteeing that everyone builds and runs the project consistently.

<hr style="height:2px; background-color:navajowhite;">

### Main Gradle Commands

#### Core Gradle Commands
- `gradle tasks` lists all available tasks in the project;
- `gradle tasks --all` lists all tasks, including the ones Gradle uses internally;
- `gradle help` shows general Gradle help information and documentation references;
- `gradle wrapper` creates or updates the Gradle Wrapper files;
- `./gradlew <task>` executes any task using the Gradle Wrapper.
___
#### Build lifecycle & Cleaning
- `gradle build` compiles source code, runs tests, and packages the application into a deliverable file (ex: Jar file);
- `gradle assemble` creates the application’s build artifacts without running tests (useful for quick builds);
- `gradle clean` removes the entire build/ directory, ensuring that no old artifacts interfere with the next build; 
- `gradle clean build` performs a full cleanup and then rebuilds everything from scratch.
___
#### Compilation Tasks
- `gradle compileJava` compiles all Java source files into `.class` files;
- `gradle processResources` processes and copies all resource files (ex: `.properties`, `.txt) into the output directory;
- `gradle classes` generates all compiled classes and processed resources in one step.
___
#### Testing & Verification
- `gradle test` runs all unit tests in the project and generates test reports;
- `gradle test --info` runs tests with more detailed output (useful for understanding failures or debugging);
- `gradle test --tests <testName>` runs a specific test class or test method.

---
#### Application Execution & Custom Tasks
- `gradle run` runs the application’s main class (if using the Application plugin);
- `gradle <taskName>` executes any custom task defined in `build.gradle`.
___
#### Debugging, Logging & Diagnostics
- `gradle build --info` shows intermediate-level logs that provide insight into the build process (logs that are more detailed than the default output);
- `gradle build --debug` prints very detailed logs (useful for debugging complex builds);
- `gradle build --scan` generates a complete build scan with diagnostics, performance data, and warnings.
___
#### Dependency Management & Inspection
- `gradle dependencies` displays the full dependency tree of the project, including transitive dependencies;
- `gradle dependencyInsight --dependency <name>` shows detailed information about a specific dependency, including conflicts.

___
#### Toolchain & Environment Information
- `gradle javaToolchain` displays the Java toolchains detected or configured for the project, showing which JDK is being used for builds;
- `gradle --version` shows the installed Gradle version and the environment it is running on;
- `gradle properties` lists all project properties, including paths, plugins, and build configuration details.


<hr style="height:2px; background-color:navajowhite;">

## Implementing new functionalities on a Gradle build

Now that we have a basic understanding of Gradle and how it can be used to automate builds, let's put that knowledge into practice with a simple example.

For this case study, the assignment will be developed in two parts, both should be developed **using branches**.

Before starting, we need to download the sample application from https://github.com/lmpnogueira/gradle_basic_demo, create a folder for Part 1 of CA2 in our repository, move the project files into that folder, and commit them. 

This initial commit will serve as the base for all further modifications, and we will need to tag it as the initial version.

On the terminal, we could run:
```bash
1. cd ./devops2526-1251995-1252009
2. mkdir ./CA2/CA2-part1
3. mv ./Downloads/gradle_basic_demo-main ./CA2-part1
4. git add .
5. git commit -m "Added the required files for the exercise CA2-part1"
6. git push
7. git tag 1.0.0
8. git push --tags
```
___

#### Analysis of the problem
For this assignment, the task is to enhance a basic multithreaded chat server application by developing several Gradle-based features:
- RunServer Gradle task to execute the server.
- Add a unit test and update the Gradle build script to execute it.
- Task of type Copy to make a backup of the sources of the application.
- Task of type Zip to make an archive of the backup of the application.

These changes should be made in the `build.gradle`file, which is the main configuration file for Gradle and it defines how the application is built, tested, and run. It's where dependencies and tasks are configured, ensuring that the server, backups, and zip files work in an integrated and consistent way for all developers.
___

#### Design of the solution

Lets breakdown the requested task and our workflow into smaller parts, focusing on branches, implementation, and merging processes.

For this part of the assignment, we will use branches to organize our work efficiently:

- `master` will store a stable version of the application at all times.
- `CA2-part1` be the branch where both members will apply changes to the build.gradle file and implement new Gradle tasks.
- `CA2-README`will be the branch where both members will work on the README.md file, keeping the master branch free of multiple minor commits updating documentation.

All merges into master will be made through pull requests. This will allow us to review and integrate changes in a controlled manner, ensuring that the master branch always contains a stable and fully tested version of the application.

For ease of implementation, we decided to divide the development of this assignment into several steps. We used GitHub's issues tool to create tasks and allocate them between the collaborators.

For this section of the assignment, the issues included:

1. Develop new features for the TCPEcho app using Git
   1. Create local branches and push them to remote;
   2. Add a new runServer Gradle task to execute the server;
   3. Add a unit test and update the gradle build script to execute it;
   4. Add a new task of type Copy to backup the sources of the app;
   5. Add a new task of type Zip to make an archive of the backup of the app;
   6. Update README.md.
___

#### Implementation

##### #Step 1: *Create local branches and push them to remote

*This issue was allocated to Vítor Hugo Barros*

To start the development of Part 1, we will create dedicated branches to organize our work and keep the master branch stable.

```
git switch -c CA2-part1
git push -u origin CA2-part1
git switch -c CA2-README
git push -u origin CA2-README
```
___

##### #Step 2: *Add a new runServer Gradle task to execute the server*

*This issue was allocated to Vítor Hugo Barros*

To make it easier to start the chat server during development, we can add a custom Gradle task called`runServer`, to launch the chat server directly from Gradle. This lets us start the server quickly without typing Java commands manually.

```bash
task runServer(type:JavaExec, dependsOn: classes){
    group = "DevOps"
    description = "Launches a chat server on port 59001"

    classpath = sourceSets.main.runtimeClasspath

    mainClass = 'basic_demo.ChatServerApp'

    args '59001'
}
```
Let's examine the task:
- It uses JavaExec to run the `ChatServerApp` class, the server’s entry point;
- It depends on `classes`, so Gradle compiles the project before starting the server;
- It belongs to the DevOps group to keep tasks organized (visible with`gradle tasks`);
- The argument `59001` sets the port where the server will listen for client connections.

We can execute the task with:
```bash
./gradlew runServer
```

If the task fails, first check for typos. Before running it again, we can perform a clean build to avoid issues caused by old files or previous builds:
```bash
gradle clean build
./gradlew runServer
```
___

##### #Step 3: *Add a unit test and update the gradle build script to execute it*

*This issue was allocated to Marcelo Rocha*



^/gradle_basic_demo/build.gradle
```bash
implementation group: 'org.junit.jupiter', name: 'junit-jupiter', version: '5.10.0'
}
test {
    useJUnitPlatform()
}
```



novo ficheiro de testes
```bash
package basic_demo;
import org.junit.jupiter.api.Test;
import static org.junit.jupiter.api.Assertions.*;

class AppTest() {

    @Test
    void testSoma{

        int a = 20;
        int b = 20;
        int c = a+b;

        assertEquals (c,40);
    }
}



```


___

##### #Step 4: *Add a new task of type Copy to backup the sources of the app*

*This issue was allocated to Vítor Hugo Barros*


```bash
task backupSrc(type:Copy) {
    group = "DevOps"
    description = "Copies the contents of src to a new folder"

    doFirst {
        println("Backing up src")
    }
    
    from 'src'
    into 'backup'
    
    doLast {
        println("Backup complete! :)")
    }
}
```


___

##### #Step 5: *Add a new task of type Zip to make an archive of the backup of the app*

*This issue was allocated to Marcelo Rocha*

```bash
task archive(type:Zip) {
    group = "DevOps"
    description = "Backups archive to a Zip file"

    dependsOn backupSrc

    from 'backup'

    doFirst{
        println("Archiving...")
    }

    archiveFileName = "backup.zip"
    destinationDirectory = file "$buildDir/archives"


    doLast{
        println("Archiving completed! :p")
    }
}
```

We also experimented and added a option to create a new zip file without replacing the present
```bash
// Add a time variable
    def timestamp = new Date().format("yyyyMMdd_HHmmss")

    archiveFileName = "backup_${timestamp}.zip"
```


<hr style="height:2px; background-color:navajowhite;">

### Last considerations

#### How the Gradle Wrapper and JDK Toolchain Ensure Correct Versions Automatically

The Gradle Wrapper and the JDK Toolchain work together to guarantee that every build uses the correct Gradle and Java versions, no matter who runs the project or where it runs. This eliminates one of the most common development problems: “_It works on my machine, but not on yours._”

Firstly, we recommend brushing up on the [Gradle Wrapper](#gradle-wrapper) concept that we covered earlier.

But let's explore the process. When we run `./gradlew build` Gradle reads the wrapper configuration in gradle/wrapper/gradle-wrapper.properties, downloads the correct version if it’s missing, and uses it to execute the build with it. This ensures that everyone ( developers, CI servers, or teammates) runs the project the same way, without requiring anyone to install Gradle manually.

The JDK Toolchain applies the same idea to Java. Instead of depending on the JDK version that the  developer has installed, we declare the required Java version in `build.gradle`:
```bash
java {
    toolchain {
        languageVersion = JavaLanguageVersion.of(17)
    }
}
```
Gradle makes sure that the correct JDK is used for compiling and running the project, and can automatically download it if missing, avoiding version mismatches like using Java 21 when Java 17 is required.

We can check which JDK Gradle will use by running in the project root:
```bash
./gradlew -q javaToolchain
```

The output lists all detected JDKs and indicates which one Gradle will pick:
```bash
+ Options
     | Auto-detection:     Enabled
     | Auto-download:      Enabled

+ Eclipse Temurin JDK 17.0.17+10
     | Location:           /Users/marcelosirocha/.gradle/jdks/eclipse_adoptium-17-aarch64-os_x.2/jdk-17.0.17+10/Contents/Home
     | Language Version:   17
     | Vendor:             Eclipse Temurin
     | Architecture:       aarch64
     | Is JDK:             true
     | Detected by:        Auto-provisioned by Gradle

+ Microsoft JDK 21.0.8+9-LTS
     | Location:           /Users/marcelosirocha/Library/Java/JavaVirtualMachines/ms-21.0.8/Contents/Home
     | Language Version:   21
     | Vendor:             Microsoft
     | Architecture:       aarch64
     | Is JDK:             true
     | Detected by:        IntelliJ

+ OpenJDK 25+36-3489
     | Location:           /Users/marcelosirocha/Library/Java/JavaVirtualMachines/openjdk-25/Contents/Home
     | Language Version:   25
     | Vendor:             Oracle
     | Architecture:       aarch64
     | Is JDK:             true
     | Detected by:        IntelliJ

+ Oracle JDK 21.0.9+7-LTS-338
     | Location:           /Library/Java/JavaVirtualMachines/jdk-21.jdk/Contents/Home
     | Language Version:   21
     | Vendor:             Oracle
     | Architecture:       aarch64
     | Is JDK:             true
     | Detected by:        Current JVM
```
From this output, we can see that:
- Gradle auto-detects all installed JDKs (`Auto-detection: Enabled`);
- It can download missing versions (`Auto-download: Enabled`); 
- Eclipse Temurin JDK 17 is automatically selected because it matches our toolchain (`Detected by: Auto-provisioned by Gradle`);
- Other installed JDKs are available but ignored by Gradle.

This shows how the Gradle Wrapper and JDK Toolchain create a controlled, reproducible environment. Anyone can clone the project and build it, without worrying about local installations or version conflicts.

By combining the Gradle Wrapper and the JDK Toolchain, the project becomes self-contained, predictable, and easier to maintain. This remove a lot of the usual headaches in team development and ensures that the project works consistently for everyone.

<hr style="height:2px; background-color:navajowhite;">

### Summary of part 1 of CA2 


All done! With this SVN tutorial we:
- .
