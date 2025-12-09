# Class Assignment 2 - Build Tools
#### Devops2526-1251995-1252009
Authors: Marcelo Rocha and Vítor Hugo Barros

<hr style="height:2px; background-color:navajowhite;">

# Overview

This technical report is aimed at delivering a comprehensive guide to understanding the role, functionalities and application of build tools in software development.

This document is divided in three chapters:

 - Chapter 1 - Gradle
 - Chapter 2 - An overview of alternative build tools
 - Chapter 3 - Ant + Ivy

This technical report is shaped like a tutorial. We invite the reader to only refer to the chapters and subchapters needed. If any additional info is needed to perform or understand a task, links will be provided for other parts of this document.

>Note: All the members of this group use Mac computers, so every command and action taken on this technical report are based on the assumption that the reader is on a macOS environment.

<hr style="height:2px; background-color:navajowhite;">

# Table of contents

- [Overview](#overview)
- [Table of contents](#table-of-contents)
- [Before everything - What is a build tool?](#before-everything---what-is-a-build-tool)
- [Chapter 1 - Gradle](#chapter-1---gradle)
   - [Gradle](#gradle)
     - [A Typical Gradle Project Layout](#a-typical-gradle-project-layout)
       - [Understanding the Key Directories](#understanding-the-key-directories)
       - [Application Resources](#application-resources)
       - [Generated Files and Build Outputs](#generated-files-and-build-outputs)
       - [Optional Libraries](#optional-libraries)
     - [Gradle Wrapper](#gradle-wrapper)
     - [Plugins](#plugins)
     - [Dependecies](#dependencies)
     - [Main Gradle Tasks](#main-gradle-tasks)
       - [Core Gradle Tasks](#core-gradle-tasks)
       - [Build lifecycle & Cleaning](#build-lifecycle--cleaning)
       - [Compilation Tasks](#compilation-tasks)
       - [Testing & Verification](#testing--verification)
       - [Application Execution & Custom Tasks](#application-execution--custom-tasks)
       - [Debugging, Logging & Diagnostics](#debugging-logging--diagnostics)
       - [Dependency Management & Inspection](#dependency-management--inspection)
       - [Toolchain & Environment Information](#toolchain--environment-information)
   - [Implementing new functionalities on a Gradle build](#implementing-new-functionalities-on-a-gradle-build)
     - [Analysis of the problem](#analysis-of-the-problem)
       - [Design of the solution](#design-of-the-solution)
       - [Implementation](#implementation)
         - [#Step 1: Create local branches and push them to remote](#step-1-_create-local-branches-and-push-them-to-remote_)
         - [#Step 2: Add a new runServer Gradle task to execute the server](#step-2-add-a-new-runserver-gradle-task-to-execute-the-server)
         - [#Step 3: Add a unit test and update the gradle build script to execute it](#step-3-add-a-unit-test-and-update-the-gradle-build-script-to-execute-it)
         - [#Step 4: Add a new task of type Copy to backup the sources of the app](#step-4-add-a-new-task-of-type-copy-to-backup-the-sources-of-the-app)
         - [#Step 5: Add a new task of type Zip to make an archive of the backup of the app](#step-5-add-a-new-task-of-type-zip-to-make-an-archive-of-the-backup-of-the-app)
     - [Last considerations](#last-considerations)
       - [Complete build](#complete-build)
       - [How the Gradle Wrapper and JDK Toolchain Ensure Correct Versions Automatically](#how-the-gradle-wrapper-and-jdk-toolchain-ensure-correct-versions-automatically)
   - [Summary of part 1 of CA2 - Gradle](#summary-of-part-1-of-ca2---gradle)
   - [Converting a Spring Boot application from Maven to Gradle](#converting-a-spring-boot-application-from-maven-to-gradle)
     - [Initial setup](#initial-setup-1)
     - [Analysis of the problem](#analysis-of-the-problem-1)
     - [Design of the solution](#design-of-the-solution-1)
     - [Implementation](#implementation-1)
         - [#Step 1: Create local branches in git](#step-1-create-local-branches-in-git-and-push-them-to-a-remote-repo)
         - [#Step 2: Understanding how the Maven application runs](#step-2-understanding-how-the-maven-application-runs)
         - [#Step 3: Convert the Maven build to a Gradle build](#step-3-convert-the-maven-build-into-a-gradle-build)
         - [#Step 4: Creating a custom task named deployToDev](#step-4-creating-a-custom-task-named-deploytodev)
         - [#Step 5: Creating a custom task named runFromDistribution](#step-5-creating-a-custom-task-named-runfromdistribution)
         - [#Step 6: Creating a custom task named zipJavadoc](#step-6-creating-a-custom-task-named-zipjavadoc)
     - [Last considerations](#last-considerations-1)
   - [Summary of part 2 of CA2 - Gradle](#summary-of-part-2-of-ca2---gradle)
- [Chapter 2 - An overview of alternative build tools](#chapter-2---an-overview-of-alternative-build-tools)
    - [Alternative build tools compared to Gradle](#alternative-build-tools-compared-to-gradle)
      - [Pre Gradle build tools](#pre-gradle-build-tools)
        - [GNU Make](#gnu-make-1976)
        - [Apache Ant](#apache-ant-2000)
          - [Apache Ivy](#apache-ivy-2004)
        - [Apache Maven](#apache-maven-2004)
        - [Apache Buildr](#apache-buildr-2007)
        - [sbt](#sbt-simple-build-tool-2008)
      - [Post Gradle build tools](#post-gradle-build-tools)
        - [Mill](#mill-2010)
        - [Bazel](#bazel-2015)
        - [Pants v2](#pants-v2-2020)
        - [Buck2](#buck2-2023)
    - [Situations where build tools might be used](#situations-where-build-tools-might-be-used)
    - [Design of solutions with alternative tools](#design-of-solutions-with-alternative-tools)
      - [GNU MAKE](#gnu-make)
      - [Apache Buildr](#apache-buildr)
      - [Pants V2](#pants-v2)
- [Chapter 3 - Ant + Ivy](#chapter-3---ant--ivy)
  - [What is Ant and Ivy?](#what-is-ant-and-ivy)
  - [The build.xml configuration file](#the-buildxml-configuration-file)
  - [The ivy.xml and ivysettings.xml configuration files](#the-ivyxml-and-ivysettingsxml-configuration-files-dependency-management)
  - [A typical Ant + Ivy project layout](#a-typical-ant--ivy-project-layout)
  - [Generated files and key outputs](#generated-files-and-key-outputs)
  - [Main Ant commands](#main-ant-commands)
  - [Implementing new functionalities on an Ant build](#implementing-new-functionalities-on-an-ant-build-without-ivy)
    - [Analysis of the problem](#analysis-of-the-problem-2)
    - [Design of the solution](#design-of-the-solution-2)
    - [Implementation](#implementation-2)
      - [#Step 1: Create local branches in Git](#step-1-create-local-branches-in-git-and-push-them-to-a-remote-repo-1)
      - [#Step 2: Convert the Gradle build into an Ant build](#step-2-convert-the-gradle-build-into-an-ant-build)
      - [#Step 3: Add a new runServer Ant task to execute the chat server](#step-3-add-a-new-runserver-ant-task-to-execute-the-chat-server)
      - [#Step 4: Add a unit test and update the Ant build](#step-4-add-a-unit-test-and-update-the-ant-build)
      - [#Step 5: Add a new task to back up the source files of the app](#step-5-add-a-new-task-to-back-up-the-source-files-of-the-app)
      - [#Step 6: Add a new task to create a Zip archive of the backup of the app](#step-6-add-a-new-task-to-create-a-zip-archive-of-the-backup-of-the-app)
    - [Last considerations](#last-considerations-2)
    - [Summary of part 1 of CA2 - Ant](#summary-of-part-1-of-ca2---ant)
  - [Converting a Spring Boot application from Maven to Ant](#converting-a-spring-boot-application-from-maven-to-gradle)
    - [Analysis of the problem](#analysis-of-the-problem-3)
    - [Design of the solution](#design-of-the-solution-3)
      - [Implementation](#implementation-3)
      - [#Step 1: Create local branches in Git](#step-1-_create-local-branches-in-git-and-push-them-to-a-remote-repo_)
      - [#Step 2: Convert the Maven build into a Ant + Ivy build](#step-2-_convert-the-maven-build-into-a-ant--ivy-build_)
      - [#Step 3: Creating a custom task named deployToDev](#step-3-_creating-a-custom-task-named-deploytodev_)
      - [#Step 4: Creating a custom task named runDist](#step-4-_creating-a-custom-task-named-rundist_)
      - [#Step 5: Creating a custom task named ZipJavadoc](#step-5-_creating-a-custom-task-named-zipjavadoc_)
    - [Last considerations](#last-considerations-3)
    - [Summary of part 2 of CA2 - Ant + Ivy](#summary-of-part-2-of-ca2---ant--ivy)
- [Conclusion and self-evaluation](#conclusion-and-self-evaluation)

<hr style="height:2px; background-color:navajowhite;">

# Before everything - What is a build tool?

Before we dive into Gradle, it’s important to understand what build tools are and why they’re so helpful in software development.

Build tools are applications that automate the compilation, testing, packaging, and even deployment of code. Modern projects involve many files and dependencies, making the manual process time-consuming and prone to errors. So, by utilizing build tools, a lot of the work load and issues can be reduced.

These tools simplify development by defining tasks and workflows that run consistently, managing dependencies, executing tests automatically, and reducing repetitive work.

So, essentially, build tools make complex development processes predictable, repeatable, and scalable. They help developers focus more on writing code and less on managing the mechanics of building and delivering software. Whether you’re working alone or on a large team, build tools ensure that everyone follows the same build process—resulting in cleaner, safer, and more maintainable projects.

So, a standard build process from code to deployment could look a lot like this:

```
          ┌────────────────────────┐
          │      Source Files      │
          │   (code, resources)    │
          └────────────────────────┘
                      │
                      v
          ┌────────────────────────┐
          │       Build Tool       │
          │  (Gradle, Maven, etc.) │
          └────────────────────────┘
                      │
      ┌---------------┼---------------┐
      v               v               v
┌───────────┐   ┌───────────┐   ┌───────────┐
│  Compile  │   │   Test    │   │  Package  │
└───────────┘   └───────────┘   └───────────┘
                      │
                      v
             ┌─────────────────┐
             │   Deploy / Run  │
             └─────────────────┘
```

<hr style="height:2px; background-color:navajowhite;">

# Chapter 1 - Gradle

### What is Gradle?

Now that we understand the role of build tools, we can take a closer look at Gradle, one of the most modern and flexible build systems used in the Java ecosystem.

Gradle was originally conceived by Hans Dockter, who aimed to create a modern, flexible build automation tool to overcome the limitations of Ant and Maven by combining powerful scripting with efficient, incremental builds for large-scale projects.

Gradle is valued for its flexibility in building software, that streamlines compiling, linking, packaging, testing, and deploying code, making the development process more consistent and reliable.

It supports languages like Java, Scala, Groovy, Android, and C/C++. Unlike XML-based tools, it uses a Groovy-based or Kotlin-based Domain-Specific Language (DSL), making it easy to define and customize build logic in tasks. Its DSL encourages a declarative style, allowing developers to describe what should happen in the build rather than manually scripting every step. Gradle enables developers to efficiently build, test, and deploy software across multiple platforms.

> Fun Fact: Founder and CEO Hans Dockter has said that he originally wanted to name the project "Cradle". However, to make the name unique and less "diminutive" he instead chose "Gradle", taking the "G" from the use of Groovy.
 
___

### The build.gradle configuration file

Gradle organizes a build around **tasks**. A task represents a single build operation — for example, compiling code, running tests, creating a JAR, or generating documentation. Tasks can depend on other tasks, forming a directed graph of actions that Gradle executes automatically in the correct order. The extensive **plugin ecosystem** provides prebuilt tasks for common operations, reducing the need for boilerplate configuration.

Gradle supports two DSLs for writing build scripts: **Groovy** and **Kotlin**.
- **Groovy DSL** is more concise and flexible, with a dynamic syntax that is forgiving and widely used in existing projects.
- **Kotlin DSL** is statically typed, providing better IDE support, autocompletion, and compile-time safety, making it easier to catch errors before running the build.

#### Dependency management

Gradle natively manages dependencies through **repositories**, such as Maven Central. Declaring dependencies in `build.gradle` automatically downloads the required libraries and adds them to the **classpath**.

A **classpath** in Gradle (and Java) is the set of locations where the JVM or compiler looks for `.class` files and JARs. Gradle automatically constructs and manages the classpath for all tasks, streamlining compilation, testing, and execution.

___

### A typical Gradle project layout

To get a clearer picture of a Gradle project, it’s helpful to see how a typical Gradle directory layout.

Gradle blends both declarative and imperative paradigms, allowing developers to declare what the build should do while still enabling imperative logic when fine-grained customization is needed.

So, by convention, Gradle projects follow a clear directory structure that separates source code, test code, resources, build outputs, and configuration files. This makes it easy to find what we need, keeps things tidy, and helps Gradle handle compilation, testing, and packaging smoothly.

Here’s a visual overview of a standard Gradle project layout:
```bash
my-gradle-project/
│
│
├── gradlew                               # Gradle command (Linux/macOS)
├── gradlew.bat                           # Gradle command (Windows)
├── build.gradle                          # Main build script
├── settings.gradle                       # Project settings
│
├── gradle/                               # Gradle Wrapper files
│     └── wrapper/
│            ├── gradle-wrapper.jar
│            └── gradle-wrapper.properties
│
├── src/
│    ├── main/
│    │     ├── java/                         # Our application code
│    │     └── resources/                    # Application resources (configs, images, etc.)
│    │
│    └── test/
│          ├── java/                         # Test code (JUnit, etc.)
│          └── resources/                    # Test resources
│
├── build/                                   # Generated files (compiled classes, JARs, reports)
└── libs/                                    # Optional: manually added libraries
```

The key directories in this layout include:
- `src/main/java`: this is where your main application code lives, the part that actually runs in production;
- `src/main/resources`: stores supporting files like configuration, images, or any other resources that our app needs;
- `src/test/java`: contains our test code (JUnit, etc.), kept separate from the main code for clarity and proper compilation;
- `gradle/wrapper` and `gradlew`: to make sure that everyone uses the same Gradle version (the "wrapper" around the project), so builds stay consistent and version conflicts are avoided;
- `build/`: is a folder that Gradle generates automatically for compiled classes, JARs, reports, and other build artifacts;
- `libs/` contains libraries that we can add manually, but for bigger projects it’s better to use repositories like Maven Central to resolve and manage dependencies automatically.
___

### Understanding the key directories

####  Our Main Application Code

`src/main/java` gradle compiles the Java files (`.java`) in this directory into `.class` files, which are later packaged into JARs, WARs, or other distributions depending on our project type. By keeping the main code separate from tests and resources, Gradle can clearly understand what should be included in production builds.

For example, in a chat application (like the one we will be workin on soon!), all classes responsible for handling messages, connections, or data models belong here. It’s important not to mix test code here and void temporary or experimental code.

#### Our Test Code

`src/test/java` all unit tests and integration tests go in this folder. Gradle treats this folder differently from main code, it compiles tests separately, and it runs them automatically when we execute:

```bash
./gradlew test
```

The tests are kept separate to ensure that they do not interfere with the production code and allows for cleaner builds. This folder can include JUnit or TestNG tests, and even experimental implementations or test utilities. By structuring our tests correctly, we make it easier for other developers to understand what is tested and how.
___

### Application resources
`src/main/resources` folder is where we put all the extra files our application needs at runtime, such as configuration files, templates, icons, or any other non-Java files. Gradle will automatically add everything in this folder to the application’s classpath, meaning our program can load these files without any special setup.

> A classpath is the list of locations (folders or JAR files) that Java uses to find the classes and libraries needed to compile or run a program.

`src/test/resources` folder works in the same way, but it contains only resources for testing, like mock data, sample inputs or any files our tests rely on. This clear distinction ensures that testing artifacts don’t leak into production code, keeping the project clean and organized.
___
### Generated files and Build Outputs

`build/` folder is fully managed by Gradle, is Gradle's own workspace. It stores compiled `.class` files, packaged JARs, test reports, and other outputs. Developers typically don’t edit this folder manually (that's the job for Gradle tasks!).

Gradle creates it, fills it, cleans it, and recreates it whenever needed, ensuring that every build starts fresh, using the latest code and resources. This avoids problems caused by leftover files from previous builds and keeps the build process predictable and reproducible.

___
### Optional Libraries

`libs/` folder contains external JARs added manually if our project needs it. This approach can be useful for small projects or libraries that aren’t available in public repositories like Maven Central.

However, for larger projects, Gradle’s built-in dependency system is a much better system, which automatically downloads the right libraries, keeps versions consistent across all developers, and makes updates far easier.

___
### Gradle Wrapper

The Gradle Wrapper is a small script and set of supporting files included in a project that allows anyone to build the project with a specific version of Gradle without having to install Gradle manually on their machine. It consists of a few files included in the project that automatically download and run the correct version when executing tasks.

it consists of:

- gradlew / gradlew.bat : scripts for Unix/Linux/macOS and Windows, respectively, that invoke Gradle;
- gradle/wrapper/gradle-wrapper.jar — the executable wrapper JAR;
- gradle/wrapper/gradle-wrapper.properties — configuration file specifying the Gradle version to use.

This makes it easy to share projects with developers who don’t have Gradle installed, ensures reproducible builds, and helps teams avoid version conflicts, guaranteeing that everyone builds and runs the project consistently.

To sum it up, the key benefits of Gradle are **consistency**, **convenience** and **portability**. And because of this, using the wrapper is the recommended way to run Gradle builds reliably across machines and environments.

---

### Plugins

Gradle plugins are extensions that add functionality to our build. They let us automate tasks, configure projects, and apply standard conventions without writing everything from scratch. Plugins can do things like add new tasks, modify existing ones, or set up standard conventions for different types of projects, like Java, Kotlin, or Android, so we don’t have to configure everything manually.

Gradle plugins can be built-in, like java or application; third-party, which are downloaded from repositories; or custom, which we create ourselves.

The main benefit of using plugins is that they save time and simplify the build process. Instead of writing tasks and configurations, we can use existing solutions. Plugins also make our build scripts cleaner, more consistent, and easier to maintain.

There are two main ways to add plugins in Gradle. The recommended approach is using the plugins block. For example, if we want to add Java support to our project (which is a core Gradle plugin that ships with Gradle itself), we simply write:
```groovy
plugins {
    id 'java'
}
```
This adds all the standard Java tasks, like compiling code, running tests, and packaging.

We can also include third-party plugins in the same way, specifying the version we want to use:
```groovy
plugins {
    id 'org.springframework.boot' version '3.2.0'
}
```

---

### Dependencies

Unlike plugins that extend gradle itself, dependencies extends our projects. Gradle dependencies are external libraries or modules our project needs to compile, run, or test. The main benefit of using dependencies is that they simplify development and reduce the amount of code we need to maintain. Instead of manually downloading and linking libraries, Gradle handles downloading, versioning, and including them in the correct classpaths.

For example, if we want to add support for JUnit testing, we can write:

```groovy
dependencies {
    testImplementation 'junit:junit:4.13.2'
}
```
This ensures the JUnit library is available for writing and running tests.

All third-party dependencies are added in the same way, specifying the library coordinates (group, name, version):
```groovy
dependencies {
    implementation 'org.springframework.boot:spring-boot-starter-web:3.2.0'
}
```

<hr style="height:2px; background-color:navajowhite;">

### Main Gradle Tasks

Gradle provides a rich set of tasks that can be executed as part of the build lifecycle. Many of these tasks come from applying plugins, such as the Java plugin, Application plugin, or Distribution plugin, or simply by creating our very own custom tasks. 

Gradle has a rich plugin environment, so if you need a task to perform a certain action... it was probably already implement in a plugin by someone else!

Below there's a list of commonplace tasks, provided internally by Gradle (via its core code or by the `base`plugin), the `java` plugin or the `application` plugin:

#### Core Gradle Tasks (core Gradle and base plugin)
- `gradle tasks` lists all available tasks in the project;
- `gradle tasks --all` lists all tasks, including the ones Gradle uses internally;
- `gradle help` shows general Gradle help information and documentation references;
- `gradle wrapper` creates or updates the Gradle Wrapper files;
- `./gradlew <task>` executes any task using the Gradle Wrapper.
___
#### Build lifecycle & Cleaning (base, java and application plugins)
- `gradle build` compiles source code, runs tests, and packages the application into a deliverable file (ex: Jar file);
- `gradle assemble` creates the application’s build artifacts without running tests (useful for quick builds);
- `gradle clean` removes the entire build/ directory, ensuring that no old artifacts interfere with the next build; 
- `gradle clean build` performs a full cleanup and then rebuilds everything from scratch.
___
#### Compilation Tasks (java plugin)
- `gradle compileJava` compiles all Java source files into `.class` files;
- `gradle processResources` processes and copies all resource files (ex: `.properties`, `.txt) into the output directory;
- `gradle classes` generates all compiled classes and processed resources in one step.
___
#### Testing & Verification (java plugin)
- `gradle test` runs all unit tests in the project and generates test reports;
- `gradle test --info` runs tests with more detailed output (useful for understanding failures or debugging);
- `gradle test --tests <testName>` runs a specific test class or test method.

---
#### Application Execution & Custom Tasks (application plugin and custom tasks)
- `gradle run` runs the application’s main class (if using the Application plugin);
- `gradle <taskName>` executes any custom task defined in `build.gradle`.
___
#### Debugging, Logging & Diagnostics (core Gradle)
- `gradle build --info` shows intermediate-level logs that provide insight into the build process (logs that are more detailed than the default output);
- `gradle build --debug` prints very detailed logs (useful for debugging complex builds);
- `gradle build --scan` generates a complete build scan with diagnostics, performance data, and warnings.
___
#### Dependency Management & Inspection (core Gradle)
- `gradle dependencies` displays the full dependency tree of the project, including transitive dependencies;
- `gradle dependencyInsight --dependency <name>` shows detailed information about a specific dependency, including conflicts.

___
#### Toolchain & Environment Information (core Gradle)
- `gradle javaToolchain` displays the Java toolchains detected or configured for the project, showing which JDK is being used for builds;
- `gradle --version` shows the installed Gradle version and the environment it is running on;
- `gradle properties` lists all project properties, including paths, plugins, and build configuration details.

<hr style="height:2px; background-color:navajowhite;">

## Implementing new functionalities on a Gradle build
Now that we have a basic understanding of Gradle and how it can be used to automate builds, let's put that knowledge into practice with a simple example.

For this case study, the assignment will be developed in two parts, both should be developed **using branches**.
___
#### Initial Setup

Before starting, we need to download the sample application from https://github.com/lmpnogueira/gradle_basic_demo, create a folder for Part 1 of CA2 in our repository, move the project files into that folder, and commit them.

Also, before moving the project into our working folder, we need to make sure **to delete the .git folder present in the downloaded directory**. This ensures that no Git configuration from the sample project interferes with our own repository.

This initial commit will serve as the base for all further modifications, and we will need to tag it as the initial version.

On the terminal, we could run:
```bash
1. cd ./devops2526-1251995-1252009
2. mkdir -p ./CA2/CA2-part1
3. mv ~/Downloads/gradle_basic_demo-main ./CA2/CA2-part1
4. rm -rf ./CA2/CA2-part1/gradle_basic_demo-main/.git
5. git add .
6. git commit -m "Added the required files for CA2-part1"
7. git push
8. git tag ca2-1.1.0
9. git push --tags
```
___
#### Explanation of the build.gradle file 

The sample application already includes a working Gradle setup. It handles everything from a basic Java project, compiles the code, pulls in the required libraries, runs the main program, and provides a custom task for starting the chat client.

It also uses the Application Plugin, sets Java 17 through the toolchain, adds Log4J for logging, and builds a fat JAR so the whole app can be run from a single file.

In this explanation we will focus mostly on the intent of the code, and during the implementation we will dive into the code:

```groovy
plugins {
    // Apply the application plugin to add support for building a Java application
    id 'application'
}

// Configure Java toolchain
java {
    toolchain {
        languageVersion = JavaLanguageVersion.of(17) 
    }
}

application{
    mainClass = 'basic_demo.App'
}

description = "A trivial Gradle build"
version = "0.1.0"

repositories {
    mavenCentral()
}

dependencies {
    // Use Apache Log4J for logging
    implementation group: 'org.apache.logging.log4j', name: 'log4j-api', version: '2.11.2'
    implementation group: 'org.apache.logging.log4j', name: 'log4j-core', version: '2.11.2'
}
 
jar {
    duplicatesStrategy = DuplicatesStrategy.INCLUDE // allow duplicates

    manifest {
        attributes "Main-Class": "basic_demo.App"
    }

   from {
        configurations.runtimeClasspath.collect { it.isDirectory() ? it : zipTree(it) }
    }
}


task runClient(type:JavaExec, dependsOn: classes){
    group = "DevOps"
    description = "Launches a chat client that connects to a server on localhost:59001 "
  
    classpath = sourceSets.main.runtimeClasspath

    mainClass = 'basic_demo.ChatClientApp'

    args 'localhost', '59001'
}
```
So, let's begin:

This build.gradle file starts by applying the application plugin:
```groovy
plugins {
    id 'application'
}
```
- This tells Gradle that the project is a Java application and should be able to run using tasks like gradle run.

Defines Java toolchain:
```groovy
java {
    toolchain {
        languageVersion = JavaLanguageVersion.of(17)
    }
}
```
- This ensures that the project always uses Java 17, even if you have a different Java version installed on your machine. It's important to know that this affects Gradle tasks, not your system Java.

Then it specifies which class Gradle executes first:
```groovy
application {
    mainClass = 'basic_demo.App'
}
```
- This tells Gradle where the main() method is so it knows what to run.

A small description and version definition:
```groovy
description = "A trivial Gradle build"
version = "0.1.0"
```
- Nothing complicated, this is just project information.

Maven Central is used to fetch dependencies:
```groovy
repositories {
    mavenCentral()
}
```
And these are the project dependencies:
```groovy
dependencies {
    implementation 'org.apache.logging.log4j:log4j-api:2.11.2'
    implementation 'org.apache.logging.log4j:log4j-core:2.11.2'
}
```
- This part tells Gradle which external libraries the project needs in order to work. In this case, the project uses Log4J, a logging framework that lets the application write log messages.

This part configures how the JAR file is built:
```groovy
jar {
    duplicatesStrategy = DuplicatesStrategy.INCLUDE

    manifest {
        attributes "Main-Class": "basic_demo.App"
    }

    from {
        configurations.runtimeClasspath.collect { it.isDirectory() ? it : zipTree(it) }
    }
}
``` 
- A "fat JAR" is created: it bundles all the project’s code and all its dependencies together into one single runnable file `.jar`.

Lastly, a task for running the chat client:
```groovy
task runClient(type: JavaExec, dependsOn: classes) {
    group = "DevOps"
    description = "Launches a chat client that connects to a server on localhost:59001"

    classpath = sourceSets.main.runtimeClasspath
    mainClass = 'basic_demo.ChatClientApp'
    args 'localhost', '59001'
}
```
- This task launches the chat client using gradle. It automatically compiles the code and then runs the ChatClientApp class.

Now that we understand what the project already gives us, we have a good foundation to build on. With this in place, we can start adding the new tasks and features required for CA2.

___

#### Analysis of the problem
For this assignment, the task is to enhance a basic multithreaded chat server application by developing several Gradle-based features:
- RunServer Gradle task to execute the server.
- Add a unit test and update the Gradle build script to execute it.
- Task of type Copy to make a backup of the sources of the application.
- Task of type Zip to make an archive of the backup of the application.

These changes should be made in the `build.gradle` file, which is the main configuration file for Gradle, and it defines how the application is built, tested, and run. It's where dependencies and tasks are configured, ensuring that the server, backups, and zip files work in an integrated and consistent way for all developers.
___

#### Design of the solution

Lets breakdown the requested task and our workflow into smaller parts, focusing on branches, implementation, and merging processes.

For this part of the assignment, we will use branches to organize our work efficiently:

- `master` will store a stable version of the application at all times.
- `CA2-part1` will be the branch where both members will apply changes to the build.gradle file and implement new Gradle tasks.
- `CA2-README`will be the branch where both members will work on the README.md file, keeping the master branch free of multiple minor commits updating documentation.

For ease of implementation, we decided to divide the development of this assignment into several steps. We used GitHub's issues tool to create tasks and allocate them between the collaborators.

For this section of the assignment, the issues included:

1. Develop new functionalities on a Gradle build:
   1. Create local branches and push them to remote;
   2. Add a new runServer Gradle task to execute the server;
   3. Add a unit test and update the gradle build script to execute it;
   4. Add a new task of type Copy to backup the sources of the app;
   5. Add a new task of type Zip to make an archive of the backup of the app;
   6. Update README.md.

___

#### Implementation

##### #Step 1: _Create local branches and push them to remote_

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

To make it easier to start the chat server during development, we can add a custom Gradle task called `runServer`, to launch the chat server directly from Gradle. This lets us start the server quickly without typing Java commands manually.

```groovy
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
- the `classpath` is the list of all files (directories and JARs) that the JVM needs to run our program;
- It belongs to the DevOps group to keep tasks organized (visible with`gradle tasks`);
- The argument `59001` sets the port where the server will listen for client connections.

We can execute the task with:
```
./gradlew runServer
```

The output should look like this:
```bash
./gradlew runServer
> Task :compileJava UP-TO-DATE
> Task :processResources UP-TO-DATE
> Task :classes UP-TO-DATE

> Task :runServer
The chat server is running...
```

If the task fails, first check for typos. Before running it again, we can perform a clean build to avoid issues caused by old files or previous builds:
```bash
./gradlew clean build
./gradlew runServer
```

Lastly, we can send the changes to the repository:
```bash
git add build.gradle
git commit -m "Added custom task runServer"
git push
```
___

##### #Step 3: *Add a unit test and update the gradle build script to execute it*

*This issue was allocated to Marcelo Rocha*

To introduce automated testing into the project, we added support for JUnit 5 and created a simple test to make sure everything is working correctly. Gradle does not run JUnit tests by default, so the first step was to update the `build.gradle` file to include the JUnit dependency and configure Gradle to use the JUnit Platform:

```groovy
implementation group: 'org.junit.jupiter', name: 'junit-jupiter', version: '5.10.0'
}
test {
    useJUnitPlatform()
}
```
- The first line (implementation...) adds JUnit 5 as a dependency, letting Gradle download the library and include it on the classpath.

- The second part `test {useJUnitPlatform()}` tells Gradle test task to use the JUnit Platform, which is required to run JUnit 5 tests. Without this, Gradle wouldn’t detect `@Test` annotations from JUnit Jupiter. Gradle will automatically compile tests in `src/test/java` and execute them.

After configuring the `build.gradle` script, we can create a new test file named `AppTest.java` inside the test directory:
```
src/test/java/basic_demo/AppTest.java
```

Inside we add a test. The test itself is simple, serving mainly to confirm that the setup of JUnit works within the project:

```java
package basic_demo;
import org.junit.jupiter.api.Test;
import static org.junit.jupiter.api.Assertions.*;

class AppTest() {

    @Test
    void testSoma{

        int a = 2;
        int b = 2;
        int c = a+b;

        assertEquals (c,4);
    }
}
```
key parts:
- `package basic_demo` declares that this class belongs to the basic_demo package. Packages help organize your code and avoid name conflicts with other classes;
- `import org.junit.jupiter.api.Test` allows using @Test to mark test methods;
- `import static org.junit.jupiter.api.Assertions.*` gives access to assertion methods like `assertEquals` to verify results.


This test performs a small calculation and verifies the expected result. While simple, it confirms that the testing setup is functioning correctly and establishes a clear foundation for adding more meaningful tests later. It also shows how JUnit assertions work and how test methods are structured.

As we said before we should always clean the project and then execute. We can run the test with:
```bash
./gradlew clean build
./gradlew test
```
If the test succeeds, the output should be something similar to:
```bash
BUILD SUCCESSFUL
1 test executed, 1 test passed, 0 failed.
```

If anything goes wrong check for typos before testing again, it can also help to clean the project first:
```bash
./gradlew clean test
```
Lastly we can send the changes to the repository:
```bash
git add build.gradle src/test/java/basic_demo/AppTest.java
git commit -m "Ran a simple unit test"
git push
```
___

##### #Step 4: *Add a new task of type Copy to backup the sources of the app*

*This issue was allocated to Vítor Hugo Barros*

Now, let’s create a task to copy the project’s source files and save them in a backup folder. For this we added a new Gradle task called `backupSrc`, which uses Gradle’s built-in `Copy` type, which makes copying folders or files to another location simple.

For that, we coded:
```groovy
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
Explanation:
- `type: Copy`: it's a task type used to copy files and folders;
- `group & description`: categorized under DevOps with a short explanation;
- `doFirst`: prints "Backing up src" before copying starts;
- `from / into`: copies everything from `src/` into a new `backup/` folder (created automatically);
- `doLast`: prints "Backup complete! :)" after copying.

When we run the `backupSrc` task, Gradle automatically creates the `backup/` folder (if it doesn’t already exist). Then, it copies all the files from the `src/` folder into it. This gives us a quick snapshot of the current source code, making it easy to restore or reference previous versions without manual copying.

We can execute the task with:
```bash
./gradlew clean build
./gradlew backupSrc
```

The output should be similar to this:
```bash
> Task :backupSrc
Backing up src
Backup complete! :)

BUILD SUCCESSFUL in 393ms
1 actionable task: 1 executed
```

The folder structure after running `backupSrc`:
```
my-gradle-project/
├─ src/
│    ├─ main/
│    └─ test/
└─ backup/
     ├─ main/
     └─ test/
```
We can see that all the main and test code from `src/` is duplicated inside `backup/`.

Finally, after testing the task, we can commit and push it to the repository:
```bash
git add backup/. build.gradle 
git commit -m "Added a new task of type Copy to backup the sources of the app"
git push
```
___

##### #Step 5: *Add a new task of type Zip to make an archive of the backup of the app*

*This issue was allocated to Marcelo Rocha*

For this last implementation, we need to create a compressed archive of our backup folder. For this, we added a Gradle task called `archive`, which uses Gradle’s built in `Zip` type. This task will allow us to easily bundle all backup files into a single `.zip` file, to store, share, or restore a previous project version. So:

```groovy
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
Explanation:
- `type: Zip`: tells Gradle this task will create a ZIP archive.
- `group & description`: categorize under DevOps and provide a short explanation.
- `dependsOn backupSrc`: ensures the backupSrc task runs first, so the archive contains the latest source files.
- `from backup`: tells Gradle which folder to include in the ZIP. 
- `archiveFileName`: sets the name of the ZIP file (backup.zip).
- `destinationDirectory`: specifies where the ZIP file will be saved (build/archives). 
- `doFirst and doLast`: print messages before and after archiving.

The output should be similar to this when we run:
```bash
./gradlew archive  
> Task :backupSrc UP-TO-DATE

> Task :archive
Archiving...
Archiving completed! :p

BUILD SUCCESSFUL in 398ms
2 actionable tasks: 1 executed, 1 up-to-date
```
___
**Optional: We decided to add a timestamp to create unique archives**

Instead of overwriting existing ZIP files,we added an option to generate a new archive each time by including a timestamp in the filename:
```groovy
// Adds a time variable
def timestamp = new Date().format("yyyyMMdd_HHmmss")

archiveFileName = "backup_${timestamp}.zip"
```
This creates a timestamp by formatting a new Date object using the pattern yyyyMMdd_HHmmss. We then add the timestamp variable to the archivefile name.

After executing it, we'll find the archive in:
```bash
my-gradle-project/
└─ build/
     └─ archives/
            └─ backup.zip (or backup_<timestamp>.zip)
```
___
We can now commit, add a tag and push it to the repository:
```bash
git add build.gradle
git commit -m "Added a new archive task"
git tag -a v1.1 -m "Tagged ca2-part1"
git push origin main --tags
```
The `.zip` file will not be sent to the repository because our `.gitignore` is configured to ignore this type of file.

<hr style="height:2px; background-color:navajowhite;">

### Last considerations

#### Complete build
After all the extra new tasks, our final build.gradle file will take this form:
```groovy
plugins {
    // Apply the application plugin to add support for building a Java application
    id 'application'
}

// Configure Java toolchain
java {
    toolchain {
        languageVersion = JavaLanguageVersion.of(17) 
    }
}

application{
    mainClass = 'basic_demo.App'
}

description = "A trivial Gradle build"
version = "0.1.0"

repositories {
    mavenCentral()
}

dependencies {
    // Use Apache Log4J for logging
    implementation group: 'org.apache.logging.log4j', name: 'log4j-api', version: '2.11.2'
    implementation group: 'org.apache.logging.log4j', name: 'log4j-core', version: '2.11.2'
    implementation group: 'org.junit.jupiter', name: 'junit-jupiter', version: '5.10.0'
}

test {
    useJUnitPlatform()
}
 
jar {
    duplicatesStrategy = DuplicatesStrategy.INCLUDE // allow duplicates

    manifest {
        attributes "Main-Class": "basic_demo.App"
    }

   from {
        configurations.runtimeClasspath.collect { it.isDirectory() ? it : zipTree(it) }
    }
}


task runClient(type:JavaExec, dependsOn: classes){
    group = "DevOps"
    description = "Launches a chat client that connects to a server on localhost:59001 "
  
    classpath = sourceSets.main.runtimeClasspath

    mainClass = 'basic_demo.ChatClientApp'

    args 'localhost', '59001'
}

task runServer(type:JavaExec, dependsOn: classes){
    group = "DevOps"
    description = "Launches a chat server on port 59001"

    classpath = sourceSets.main.runtimeClasspath

    mainClass = 'basic_demo.ChatServerApp'

    args '59001'
}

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

task archive(type:Zip) {
    group = "DevOps"
    description = "Backups archive to a Zip file"

    dependsOn backupSrc

    from 'backup'

    doFirst{
        println("Archiving...")
    }

    // Add a time variable
    def timestamp = new Date().format("yyyyMMdd_HHmmss")

    archiveFileName = "backup_${timestamp}.zip"
    destinationDirectory = file "$buildDir/archives"

    doLast{
        println("Archiving completed! :p")
    }
}
```
___
#### Task cycle

This diagram shows the complete Gradle build cycle, including compilation, running the app, and backup tasks.
```
                ┌───────────────────┐
                │   Compile Project │
                └─────────┬─────────┘
                          │
        ┌─────────────────┴─────────────────┐
        │                                   │
┌───────────────┐                     ┌───────────────┐
│   runServer   │                     │   runClient   │
│  (Chat Server)│                     │  (Chat Client)│
└───────┬───────┘                     └───────┬───────┘
        │                                     │
        ▼                                     ▼
┌───────────────┐                     ┌───────────────┐
│ Server Running│                     │ Client Running│
└───────────────┘                     └───────────────┘

-------------- Custom Tasks & Backup Flow --------------
                                                        
              ┌───────────────────────────┐                    
              │    Copies src → backup/   │                    
              └─────────────┬─────────────┘                    
                            │                                  
                            v                                  
              ┌───────────────────────────┐                    
              │          archive          │                    
              │   backup_<timestamp>.zip  │                    
              │    depends on backupSrc   │  
              └─────────────┬─────────────┘
                            │                                  
                            v                                                         
              ┌───────────────────────────┐
              │      build/archives/      │                    
              │   backup_<timestamp>.zip  │                    
              └───────────────────────────┘                    

```
___
#### How the Gradle Wrapper and JDK Toolchain Ensure Correct Versions Automatically

The Gradle Wrapper and the JDK Toolchain work together to guarantee that every build uses the correct Gradle and Java versions, no matter who runs the project or where it runs. This eliminates one of the most common development problems: “_It works on my machine, but not on yours._”

Firstly, we recommend brushing up on the [Gradle Wrapper](#gradle-wrapper) concept that we covered earlier.

But let's explore the process. When we run `./gradlew build` Gradle reads the wrapper configuration in gradle/wrapper/gradle-wrapper.properties, downloads the correct version if it’s missing, and uses it to execute the build with it. This ensures that everyone (developers, CI servers, or teammates) runs the project the same way, without requiring anyone to install Gradle manually.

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

By combining the Gradle Wrapper and the JDK Toolchain, the project becomes self-contained, predictable, and easier to maintain. This removes a lot of the usual headaches in team development and ensures that the project works consistently for everyone.

<hr style="height:2px; background-color:navajowhite;">

### Summary of part 1 of CA2 - Gradle

All done! With this Implementing new functionalities on a Gradle build tutorial we:
- Learned what build tools are and how they automate compilation, testing, packaging, and workflow tasks;
- Understood what Gradle is and how it uses tasks, dependencies, and a DSL (Groovy/Kotlin) to automate builds;
- Explored the standard Gradle project structure, including src/main, src/test, build/, and the Gradle Wrapper;
- Learned how the Gradle Wrapper and JDK Toolchain guarantee consistent Gradle and Java versions across different machines.

We are now ready for part 2!
<hr style="height:2px; background-color:navajowhite;">

## Converting a Spring Boot application from Maven to Gradle

Now let's explore a scenario where we are required to *translate* one build tool configuration into another. This is extremely useful when integrating legacy code or incorporating parts of an application that rely on a different build system. As we will see in [Chapter 2](#chapter-2---an-overview-of-alternative-build-tools), Gradle is often a better-suited build tool in many situations. Converting a project to Gradle can therefore be a strategic decision that brings long-term benefits to the development of a software system.

We will be converting a [Spring Boot](https://en.wikipedia.org/wiki/Spring_Boot) application that implements a simple payroll service for managing a company's employees. The application stores employee data in an H2 in-memory database and accesses it using JPA. On top of that, it exposes a REST API through a Spring MVC layer, allowing the service to be accessed over the internet.

___

### Initial Setup

In a similar fashion to part 1's setup, we need to first download the sample application (Building REST services with Spring) from https://github.com/spring-guides/tut-rest and create a separate Git branch with an appropriate folder structure.

This time we won't need to worry about deleting the downloaded project's .git folder, as we will be only moving part of the application into a freshly created Gradle build.

___

### Analysis of the Problem

This part of the assignment focuses on migrating an existing Spring Boot application from Maven to Gradle, while also exploring Gradle’s extensibility through custom task creation. To successfully complete the required steps, we must understand how the Spring Boot REST service in the provided project is structured and executed.

In summary, this part of the assignment requires us to:

- Recreate the Maven-based build of **Building REST services with Spring** using Gradle;
- Ensure functional equivalence between the Maven and Gradle builds;
- Extend the Gradle build by implementing the requested custom tasks.

By the end of the implementation we should have:

- A fully functional and equivalent Gradle build to the original Maven build;
- New functionalities:
  - A deployToDev task that moves the main app artifact, external dependencies and .properties files into a new directory;
  - A runFromDistribution task that executes the app based on the operating system using the appropriate generated distribution scripts;
  - A ZipJavadoc task that generates and packages the project's documentation.

Before advancing to the design of the solution, let's briefly try to understand what is Spring Boot and REST.

#### Spring Boot

Spring Boot is a framework that simplifies the creation and execution of Java applications by providing automatic configuration, embedded servers, and pre-packaged dependencies. 

In the context of our project, Spring Boot is used to build a small REST service that manages employee data. It provides an embedded web server, configures JPA (Java Persistence API - this will be related with the H2 database) for database access, and exposes the application’s functionality through HTTP endpoints without requiring complex setup.

#### REST service

REST (Representational State Transfer) is an architectural style for designing networked applications that use standard HTTP methods to perform operations on resources. 

In the context of our project, REST is used to expose the payroll service’s functionality over the web. The Spring Boot application provides REST endpoints, such as `GET /employees`, `POST /employees` or `DELETE /employees` allowing clients to retrieve employee data in a structured format (e.g., JSON) without interacting directly with the database.

___

Now that we have a better grasp of what our problem is, let's design the solution!

___

### Design of the solution

Let’s break down the requested task and our workflow into smaller parts, focusing on how to initialize, translate, configure and expand the functionalities of our newly created Gradle project.

> At this point we will assume that every new part of this class assignment will be managed in Git with its own branch, and we won't cover extended information about Git management.

Before everything we need to understand how the application runs. So, by working only with the original Maven project we should:

- Download the app and execute it via the `links` folder;
- Access the employee information by entering http://localhost:8080/employees in our browser of choice.

This will provide us with some understanding of how the app works and what to expect after we are done with the initialization and *translation* of Maven's build configurations into Gradle.

For ease of implementation, we decided to divide the development of this assignment into several steps. We used GitHub's issues tool to create tasks and allocate them between the collaborators.

For this section of the assignment, the issues will include:

2. Converting a Spring Boot application from Maven to Gradle and extend functionality:
   1. Create a local branch named CA2-part2 and push it to the repo;
   2. Convert Maven project to Gradle, verify its dependencies and validate the application;
      1. Test the Maven application;
      2. Run `gradle init` to generate a basic Gradle structure;
      3. Replace the generated src folder with the content of the src folder from the downloaded app;
      4. Configure build.gradle and apply the necessary plugins, dependencies and java version;
      5. Run and validade the application by executing `./gradlew bootRun`, `./gradlew run` and `./gradlew clean build`;
      6. Test the REST endpoint in a browser (http://localhost:8080/employees)
   3. Implement custom Gradle Tasks:
      1. `deployToDev`
         1. Implement a `Delete` task to clear the target deployment directory;
         2. Implement a `Copy` task to copy the compiled app artifact to the deployment/dev/;
         3. Implement a `Copy` task toCopy only the runtime dependencies to deployment/dev/lib
         4. Generate a configuration file (application.properties) to alter the persistence of the database;
         5. Alter the code in the `LoadDatabase` class to avoid duplicate values with the reboot of the database;
         6. Implement a `Copy` task to copy the configuration files (*.properties) to the deployment folder, using a ReplaceTokens filter to inject properties like the current build timestamp or project version;
         7. Test the success of the deployToDev task.
      2. `runFromDistribution`
         1. Implement a `runFromDistribution` task that depends on the `installDist` task and that determines the OS and runs the generated distribution script (bin/app for Linux/macOS or bin/app.bat for Windows).
      3. `ZipJavadoc`
         1. Implement a `ZipJavadoc` task that depends on the `javadoc` task and that generates the application documentation and packages it into a ZIP file to deployment.

The majority of the changes should be made in the `build.gradle` file, which is the main configuration file for Gradle. It will define how the application is built, tested, and ran. It's also where dependencies and tasks are configured, and it's functionality expanded.

Okay, we have our game plan. Time to get out and implement!

___

### Implementation

#### Step 1: _Create local branches in Git and push them to a remote repo_

*This issue was allocated to Vítor Hugo Barros*

This step is pretty self-explanatory, and it's in every way similar to what we did before (apply it to part2, of course!). We recommend you to consult the [corresponding step in the part 1 of this assignment](#step-1-_create-local-branches-and-push-them-to-remote_).

___

#### Step 2: _Understanding how the Maven application runs_

*This issue was allocated to Vítor Hugo Barros*

After downloading the Maven Spring Boot application, we just ran the command `../mvnw spring-boot:run` from inside the links folder. This command compiles the project, starts the Spring Boot embedded server (Tomcat), and loads all the necessary beans, repositories, controllers and other pieces necessary to run the application.

Now, our application should be up and running! To verify that, we only need to open our browser and test the REST endpoint in http://localhost:8080/employees.

And we verify that this list of employees is present in that URL:

```
{
  "_embedded": {
    "employees": [
      {
        "id": 1,
        "firstName": "Bilbo",
        "lastName": "Baggins",
        "role": "burglar",
        "name": "Bilbo Baggins",
        "_links": {
          "self": { "href": "http://localhost:8080/employees/1" },
          "employees": { "href": "http://localhost:8080/employees" }
        }
      },
      {
        "id": 2,
        "firstName": "Frodo",
        "lastName": "Baggins",
        "role": "thief",
        "name": "Frodo Baggins",
        "_links": {
          "self": { "href": "http://localhost:8080/employees/2" },
          "employees": { "href": "http://localhost:8080/employees" }
        }
      }
    ]
  },
  "_links": {
    "self": { "href": "http://localhost:8080/employees" }
  }
}
```

This means that our Maven Spring Boot application runs!

It seems extremely simple but, as we soon will realise, to translate this seemingly basic functionality into a Gradle build will require some sensible analysis and configurations. That being said let's move in to...

___

#### Step 3: _Convert the Maven build into a Gradle build_

*This issue was allocated to Vítor Hugo Barros*

Okay, this where the fun starts. After our initial [setup](#initial-setup-1), we have the example project downloaded in our machine, and we are ready to start translating from Maven to Gradle.

##### Gradle init and moving .java files

Before opening the pom.xml configuration files of the Maven project, let's create the required Gradle folder structure in which our new project will live in.

Thankfully, Gradle has a super handy command called `gradle init`, that takes care of most of the work for us.

If we run the `gradle init` command without any flags, we will need to answer some questions so it can create the right configuration.

We will need to first select our type of build. We chose Application:

```bash
Select type of build to generate:
  1: Application
  2: Library
  3: Gradle plugin
  4: Basic (build structure only)
Enter selection (default: Application) [1..4] 
```
Afterwards, it will ask us the implementation language, for which we chose Java:

```bash
Select implementation language:
  1: Java
  2: Kotlin
  3: Groovy
  4: Scala
  5: C++
  6: Swift
Enter selection (default: Java) [1..6] 
```

Then, it will prompt us to select the target Java version of this application.

```bash
Enter target Java version (min: 7, default: 21): 
```

Well, this part gets a little bit trickier. Sometimes the Java version is specified explicitly in the pom.xml file of a Maven project, but many times it is not. Maven itself doesn’t “run” the project with a specific JDK, but we can define the target Java version for compilation.

But, if we take a sneak peek inside the tut-rest/pom.xml build file, we will find this block:

```xml
<properties>
    <project.build.sourceEncoding>UTF-8</project.build.sourceEncoding>
    <java.version>17</java.version>
</properties>
```

Which tell us the default encoding (UTF-8) and the Java version (17). This Java version will be important for the version of Spring Boot that we are using.

If we hadn't found any specific Java version setup in the pom.xml files, we can still search it in a different way. The `mvn help:effective-pom` command will show us the effective pom of the project, showing all the inherited and default values. With that, we can do a `grep` search with this command to zoom in on the information we need, which in this case is about the maven compiler. 

For that we can run this command inside the original Maven project on a separate terminal window:

```bash
mvn help:effective-pom | grep "maven.compiler.*"  
```

and we get the following result:

```bash
<maven-compiler-plugin.version>3.11.0</maven-compiler-plugin.version>
<maven.compiler.release>17</maven.compiler.release>
    <artifactId>maven-compiler-plugin</artifactId>
<maven-compiler-plugin.version>3.11.0</maven-compiler-plugin.version>
<maven.compiler.release>17</maven.compiler.release>
    <artifactId>maven-compiler-plugin</artifactId>
  <artifactId>maven-compiler-plugin</artifactId>
<maven-compiler-plugin.version>3.11.0</maven-compiler-plugin.version>
<maven.compiler.release>17</maven.compiler.release>
    <artifactId>maven-compiler-plugin</artifactId>
  <artifactId>maven-compiler-plugin</artifactId>
<maven-compiler-plugin.version>3.11.0</maven-compiler-plugin.version>
<maven.compiler.release>17</maven.compiler.release>
    <artifactId>maven-compiler-plugin</artifactId>
  <artifactId>maven-compiler-plugin</artifactId>
<maven-compiler-plugin.version>3.11.0</maven-compiler-plugin.version>
<maven.compiler.release>17</maven.compiler.release>
    <artifactId>maven-compiler-plugin</artifactId>
  <artifactId>maven-compiler-plugin</artifactId>
```

Hmmmm, we are seeing a lot of `<maven.compiler.release>17</maven.compiler.release>`! 

This gives us the absolute certainty that we need to choose **JDK 17** as the appropriate target Java version for our project.

The next prompt of `gradle init` is about the project name:

```bash
Project name (default: CA2-part2): 
```

We just hit enter, as we decided to roll with the directory's default name.

Okay, now we need to pick the application structure:

```bash
Select application structure:
  1: Single application project
  2: Application and library project
Enter selection (default: Single application project) [1..2] 
```

And we picked number 1: Single application project

Afterwards, we need to select our build script DSL:

```bash
Select build script DSL:
  1: Kotlin
  2: Groovy
Enter selection (default: Kotlin) [1..2] 
```

We have a choice between Kotlin and Groovy, and we selected Groovy.

Now, the command will prompt us to select the test framework:

```bash
Select test framework:
  1: JUnit 4
  2: TestNG
  3: Spock
  4: JUnit Jupiter
Enter selection (default: JUnit Jupiter) [1..4] 
```

Even though we won't be running tests on this part of the assignment, we selected JUnit Jupiter, which is the latest installment of the JUnit test framework.

We will now be prompted about API behaviour:

```bash
Generate build using new APIs and behavior (some features may change in the next minor release)? (default: no) [yes, no] 
```

Where we just pressed enter to select the default `no answer.

After `gradle init` collected all the necessary info, it will generate us the optimal configuration:

```bash
> Task :init
Learn more about Gradle by exploring our Samples at https://docs.gradle.org/9.2.1/samples/sample_building_java_applications.html

BUILD SUCCESSFUL in 23m 56s
1 actionable task: 1 executed
```

Voilá, we are the proud owners of a brand-new Gradle project!

This command generated us a lot of useful directories and default configurations. Because we chose Java as the implementation language, we also got the gradle wrapper inside our project, ensuring the project can be built consistently on any machine, regardless of the locally installed JDK or Gradle version. Additionally, it includes a small “Hello World” example application, consisting of a default App.java class and a corresponding AppTest.java test file.

The directory tree of the files we generated with `gradle init` command looks like this:

```
CA2-part2/
├── build.gradle
├── settings.gradle
├── gradlew
├── gradlew.bat
├── gradle/
│   └── wrapper/
│       ├── gradle-wrapper.jar
│       └── gradle-wrapper.properties
└── src/
    ├── main/
    │   ├── java/
    │   │   └── App.java
    │   └── resources/
    └── test/
        ├── java/
        │   └── AppTest.java
        └── resources/
```

All right! Now we can replace our freshly generated src folder with the content of the src folder from the downloaded Maven app!

We just need to remove the App.java and AppTest.java example files, and place all the classes from the links directory of the Maven app. The project tree will now look like this:

```
CA2-part2/
├── build.gradle
├── settings.gradle
├── gradlew
├── gradlew.bat
├── gradle/
│   └── wrapper/
│       ├── gradle-wrapper.jar
│       └── gradle-wrapper.properties
└── src/
    ├── main/
    │   └── java/
    │       └── payroll/
    │           ├── Employee.java
    │           ├── EmployeeController.java
    │           ├── EmployeeModelAssembler.java
    │           ├── EmployeeNotFoundAdvice.java
    │           ├── EmployeeNotFoundException.java
    │           ├── EmployeeRepository.java
    │           ├── LoadDatabase.java
    │           ├── Order.java
    │           ├── OrderController.java
    │           ├── OrderModelAssembler.java
    │           ├── OrderNotFoundException.java
    │           ├── OrderRepository.java
    │           ├── PayrollApplication.java
    │           ├── RootController.java
    │           └── Status.java
    └── test/
        └── java/
            └── (your tests go here)
```

Great! Now that we have the project files set up, it's time to start looking to Maven's pom.xml files and translate the configurations to our Gradle project.

##### pom.xml files Analysis

Actually, the **Building REST services with Spring** Maven application has several pom.xml files, because it is a multi-module project. The two pom.xml files that we need to look into is the one located in the root of the project (which will define the overall shared configurations and dependencies) and the one located inside the links directory (which will define the actual Spring Boot application with the dependencies and plugins to run the module).

Since we are only rebuilding the **links** part of the main project, let's start analysing that pom.xml first and then move to the root folder one.

###### pom.xml file in the links directory (links/pom-xml)

So, let's start interpreting, block by block and determine which information we will need to extract in order to inform our build.gradle configuration file:

```xml
<?xml version="1.0" encoding="UTF-8"?>
<project xmlns="http://maven.apache.org/POM/4.0.0"
		 xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
		 xsi:schemaLocation="http://maven.apache.org/POM/4.0.0 https://maven.apache.org/xsd/maven-4.0.0.xsd">
	<modelVersion>4.0.0</modelVersion>
```

This block defines that this file is a Maven POM using the 4.0.0 POM model, which is the standard for modern Maven projects. 

This block won't inform our Maven build since it is a configuration of Maven itself.

___

```xml
<parent>
    <groupId>org.springframework.guides</groupId>
    <artifactId>tut-rest</artifactId>
    <version>0.0.1-SNAPSHOT</version>
</parent>
```

The parent declaration tells us that this project inherits from the parent POM **tut-rest** (which is the root directory of our project).

The parent provides information about dependency versions, plugins versions, build configurations, repository configuration and any other shared property.

This does not give us any direct information to apply in our build.gradle file, but it is a clear indication that we will need to visit the pom.xml file in the tut-rest root directory of the project to extract relevant information.

___

```xml
	<artifactId>links</artifactId>
<version>0.0.1-SNAPSHOT</version>
```

This block defines the unique identity of this child module inside the Maven multi module project, by defining an artifact ID (the name of the module and the JAR it will produce) amd the module's version. The groupId is, in this case, inherited from the parent POM.

This block does not provide any relevant information for our Gradle build, since it is an inside configuration for the **Building REST services with Spring** project.

___

```xml
<dependencies>

    <dependency>
        <groupId>org.springframework.boot</groupId>
        <artifactId>spring-boot-starter-web</artifactId>
    </dependency>

    <dependency>
        <groupId>org.springframework.boot</groupId>
        <artifactId>spring-boot-starter-data-jpa</artifactId>
    </dependency>

    <dependency>
        <groupId>org.springframework.boot</groupId>
        <artifactId>spring-boot-starter-hateoas</artifactId>
    </dependency>

    <dependency>
        <groupId>com.h2database</groupId>
        <artifactId>h2</artifactId>
        <scope>runtime</scope>
    </dependency>

</dependencies>
```
Dependencies! Now we're talking.

This section is declaring the libraries the application needs in order to compile and run, which in this case are Spring Web (spring-boot-starter-web), Spring Data JPA (spring-boot-starter-data-jpa), Spring HATEOAS (spring-boot-starter-hateoas) and the  H2 Database (runtime only).

This provides essential information for our new Gradle build. We need to integrate the same dependencies as the ones that were used in Maven or otherwise our project won't compile and by consequence, won't run.

___

And the last block of the links pom.xml file:

```xml
<build>
    <plugins>
        <plugin>
            <groupId>org.springframework.boot</groupId>
            <artifactId>spring-boot-maven-plugin</artifactId>
        </plugin>
    </plugins>
</build>
```

This section configures the Maven plugins that were used during the build, and we can conclude that we used Spring Boot Maven Plugin for the Maven project.

This plugin enables packaging the app as a fat JAR with all its dependencies, automatically detects the main class and repackages for production deployment. 

It also allows us to run the app with the `mvn spring-boot:run` command, which is exactly what we did in [Step 2](#step-2-understanding-how-the-maven-application-runs) to verify and understand the execution of the Maven Spring Boot application.

###### pom.xml file in the root directory (tut-rest/pom.xml)

Let's now analyse the pom.xml in the root file and determine what relevant info to extract.

```xml
<?xml version="1.0" encoding="UTF-8"?>
<project xmlns="http://maven.apache.org/POM/4.0.0" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
		 xsi:schemaLocation="http://maven.apache.org/POM/4.0.0 https://maven.apache.org/xsd/maven-4.0.0.xsd">
	<modelVersion>4.0.0</modelVersion>
```

Like what is present in the [previous section](#pomxml-file-in-the-links-directory-linkspom-xml), this is the standard Maven project header using the 4.0.0 POM model, so nothing new here.

___

```xml
<parent>
    <groupId>org.springframework.boot</groupId>
    <artifactId>spring-boot-starter-parent</artifactId>
    <version>3.2.5</version>
</parent>
```

This is the parent declaration and this makes Spring Boot the parent of the entire project. So the project will inherit all the default dependencies modules, plugin management, compiler settings and other Spring Boot defaults.

___

```xml
<groupId>org.springframework.guides</groupId>
<artifactId>tut-rest</artifactId>
<version>0.0.1-SNAPSHOT</version>
<packaging>pom</packaging>
```

In similar fashion to the previous section, this block defines the project coordinates, with it's unique groupId, artifactID and version. 

One interesting thing to note is that the packaging type is set to "pom", which means that this project is **not** a runnable application (and therefore, cannot produce a JAR), but instead it only groups modules together. The sole role of this POM is to orchestrate builds of its submodules.

Again, we will not extract relevant information of our build from this section.

___

```xml
<properties>
    <project.build.sourceEncoding>UTF-8</project.build.sourceEncoding>
    <java.version>17</java.version>
</properties>
```

As already mentioned in the [Gradle init](#git-init-and-moving-java-files) section, this block defines the default encoding and the used JDK of the project. The default JDK was already defined for the project when running the `gradle init` command, but it's still important to note it, because this will also influence the selected version of Spring Boot for the new Gradle build.

___

```xml
<modules>
    <module>nonrest</module>
    <module>rest</module>
    <module>evolution</module>
    <module>links</module>
</modules>
```

This section declares that the project consists of four modules. So, we can consider it the command central of this multi-module project. Each one of these folders will have their own pom.xml files. When we package the project (`mvn package`), it will build the parent, build each module in order and it will automatically resolve dependencies between them.

Since our new fresh Gradle build is a single module project, we can disregard this block, as it will not provide us any relevant info.

___

```xml
<dependencies>
    <dependency>
        <groupId>org.springframework.boot</groupId>
        <artifactId>spring-boot-starter-test</artifactId>
        <scope>test</scope>
    </dependency>
</dependencies>
```

This block adds testing dependencies to the entire project, and it's available only for tests. This dependency will not affect our production code.

Since we don't have any unit or integration tests inside our links directory, this dependency is not really needed for the setup of our new Gradle project. Obviously, if we wanted to add tests later on, this dependency would come in handy, since it integrates a lot of different testing libraries.

But, since Spring Boot does not run any self-tests at build or runtime, and it also does not require this dependency for the production code, we took the decision of purposedly leaving this dependency out.

In summary, this block is **not** informing our new Gradle build.

___

###### Key information

Uff, this was hard work! 

We analysed both of these pom.xml files and extracted some very relevant info for our Gradle build:

|Category   | Values    |
|-----------|-----------|
|Java Version | 17|
| Spring Boot version | 3.2.5 |
| Dependencies (Main) | - spring-boot-starter-web - spring-boot-starter-data-jpa - spring-boot-starter-hateoas - com.h2database:h2 (runtime) |
| Plugin | Spring Boot plugin (org.springframework.boot plugin in Gradle) |

Notice that we didn't add any extra dependency management because the Spring Boot plugin will automatically pull Spring Boots dependency management from under the hood.

We have everything that we needed, that means it's time to build(.gradle)!

___

##### build.gradle

This is the build.xml file that was generated by the `gradle init` command, using the groovy DSL:

```groovy
/*
 * This file was generated by the Gradle 'init' task.
 *
 * This generated file contains a sample Java application project to get you started.
 * For more details on building Java & JVM projects, please refer to https://docs.gradle.org/9.2.1/userguide/building_java_projects.html in the Gradle documentation.
 */

plugins {
    // Apply the application plugin to add support for building a CLI application in Java.
    id 'application'
}

repositories {
    // Use Maven Central for resolving dependencies.
    mavenCentral()
}

dependencies {
    // Use JUnit Jupiter for testing.
    testImplementation libs.junit.jupiter

    testRuntimeOnly 'org.junit.platform:junit-platform-launcher'

    // This dependency is used by the application.
    implementation libs.guava
}

// Apply a specific Java toolchain to ease working on different environments.
java {
    toolchain {
        languageVersion = JavaLanguageVersion.of(17)
    }
}

application {
    // Define the main class for the application.
    mainClass = 'org.example.App'
}

tasks.named('test') {
    // Use JUnit Platform for unit tests.
    useJUnitPlatform()
}
```

Let's go block by block and analyse what we need to change or/and add to our build.gradle file to ensure the compilation and execution of our Spring Boot application.

___
###### Plugins

Plugins *expand* the functionality of our **build tool** by adding tasks.

This is what resulted from the `gradle init` command:

```groovy
plugins {
    // Apply the application plugin to add support for building a CLI application in Java.
    id 'application'
}
```

And now let's run the command `./gradlew tasks`, to show us what are all the available tasks at the moment:

```bash
Calculating task graph as no cached configuration is available for tasks: tasks

> Task :app:tasks

------------------------------------------------------------
Tasks runnable from project ':app'
------------------------------------------------------------

Application tasks
-----------------
run - Runs this project as a JVM application

Build tasks
-----------
assemble - Assembles the outputs of this project.
build - Assembles and tests this project.
buildDependents - Assembles and tests this project and all projects that depend on it.
buildNeeded - Assembles and tests this project and all projects it depends on.
classes - Assembles main classes.
clean - Deletes the build directory.
jar - Assembles a jar archive containing the classes of the 'main' feature.
testClasses - Assembles test classes.

Distribution tasks
------------------
assembleDist - Assembles the main distributions
distTar - Bundles the project as a distribution.
distZip - Bundles the project as a distribution.
installDist - Installs the project as a distribution as-is.

Documentation tasks
-------------------
javadoc - Generates Javadoc API documentation for the 'main' feature.

Help tasks
----------
artifactTransforms - Displays the Artifact Transforms that can be executed in project ':app'.
buildEnvironment - Displays all buildscript dependencies declared in project ':app'.
dependencies - Displays all dependencies declared in project ':app'.
dependencyInsight - Displays the insight into a specific dependency in project ':app'.
help - Displays a help message.
javaToolchains - Displays the detected java toolchains.
outgoingVariants - Displays the outgoing variants of project ':app'.
projects - Displays the sub-projects of project ':app'.
properties - Displays the properties of project ':app'.
resolvableConfigurations - Displays the configurations that can be resolved in project ':app'.
tasks - Displays the tasks runnable from project ':app'.

Verification tasks
------------------
check - Runs all checks.
test - Runs the test suite.

Rules
-----
Pattern: clean<TaskName>: Cleans the output files of a task.
Pattern: build<ConfigurationName>: Assembles the artifacts of a configuration.

To see all tasks and more detail, run gradlew tasks --all

To see more detail about a task, run gradlew help --task <task>

BUILD SUCCESSFUL in 780ms
1 actionable task: 1 executed
Configuration cache entry stored.
```

`application` is a standard Gradle plugin for building Java apps. This plugin adds functionality, such as the `run`task (to run this project as a JVM application) and the distribution tasks (`assembleDist`,`distTar`,`distZip`,`installDist`). 

But the `application` plugin didn't add all the available tasks. So, where did all these extra functionalities come from?

All the `help` tasks are Gradle core tasks, and are not plugin-specific. This makes sense. 

But, we still have a lot more functionality where we don't know where it came from, because we didn't specify any extra plugins in the code block!

All the remaining tasks (build, documentation and verification tasks) , come from the `java` plugin. And the only way we can get off the hook without specifying the id `java` plugin, is because the `application` plugin **depends on** the `java` plugin. It will automatically apply the `java` plugin to our build if it wasn't already applied. 

So even though we don’t see id `java` explicitly in our build.gradle file, we can rest assured that it’s applied under the hood by the `application` plugin.

___

Okay, since we have this cleared out, let's add what we need! Going back to our [key information](#key-information), we know that we need to add the Spring Boot plugin with the appropriate version.

So, our plugin section will look like this:

```groovy
plugins {
    // Apply the application plugin to add support for building a CLI application in Java.
    id 'application'
    id 'org.springframework.boot' version '3.2.5'
}
```

Awesome! let's move on to our...

###### Repositories

This block analyses where Gradle should look for dependencies: 

```groovy
repositories {
    // Use Maven Central for resolving dependencies.
    mavenCentral()
}
```

And it's pointing to the Maven Central, which is the default repository for Java libraries. This is important to fetch the libraries that we need for our project.

Nothing to change here!

###### Dependencies

Dependencies *expand* our code's functionalities, bringing in external libraries, frameworks or modules that our code can use.

This block declares the project's dependencies:

```groovy
dependencies {
    // Use JUnit Jupiter for testing.
    testImplementation libs.junit.jupiter

    testRuntimeOnly 'org.junit.platform:junit-platform-launcher'

    // This dependency is used by the application.
    implementation libs.guava
}
```

These three dependencies came with the `gradle init` command. 

Remember that we defined JUnit Jupiter as our test dependency in out project in the [Gradle init](#gradle-init-and-moving-java-files) section? Well, here they are!

We also got Guava, which is a library designed to fill in the gaps in the Java standard lirary.

We can leave these dependencies untouched, but let's add the ones we [need](#key-information) for out Spring Boot application:

```groovy
dependencies {
    // Use JUnit Jupiter for testing.
    testImplementation libs.junit.jupiter

    testRuntimeOnly 'org.junit.platform:junit-platform-launcher'

    // This dependency is used by the application.
    implementation libs.guava

    // Dependencies required for the application
    implementation 'org.springframework.boot:spring-boot-starter-web:3.2.5'
    implementation 'org.springframework.boot:spring-boot-starter-data-jpa:3.2.5'
    implementation 'org.springframework.boot:spring-boot-starter-hateoas:3.2.5'
    runtimeOnly 'com.h2database:h2:latest.release'
}
```
We used the `group`:`artifact`:`version` notation for the definition of our dependencies. 

We selected the 3.2.5 version to our dependencies to match our plugin version. Even though they don't necessary need to match them, it's good practice to do so, since the plugin is managing a set of compatible dependency versions in this case.

For instance, since the pom.xml did not specify the H2 plugin version, and since it does not have any relation with Spring Boot, we decided to go with the latest version, by typing `latest.release` in the version section. What it did specify though, is that it is a runtime only dependency, for which we appropriately defined it as such.

###### Java version

This block is pretty self-explanatory. It defines the JDK of the project:

```groovy
java {
    toolchain {
        languageVersion = JavaLanguageVersion.of(17)
    }
}
```

We found out in the [gradle init](#gradle-init-and-moving-java-files) section that the correct version of Java for this project was the 17, and we appropriately set it up in the `gradle init` command. Well, here we have it!

Nothing to fix here, let's move on!

###### Application

This block will point us to the main class of our application, which is required by the `application` plugin.

```groovy
application {
    // Define the main class for the application.
    mainClass = 'org.example.App'
}
```

Our Maven pom.xml files did not define specifically define which was the main class of the application, since Spring Boot auto-detects it if any class has a @SpringBootApplication annotation.

By taking a look inside the code of our classes, we found out that the @SpringBootApplication was located in the PayrollApplication class. So, we can define it for our Gradle project like so:

```groovy
application {
    // Define the main class for the application.
    mainClass = 'payroll.PayrollApplication'
}
```

This will specify the entry point of our program (payroll.PayrollApplication), and it's used by the `run` task and when we need to package the application as a distribution.

###### Test task configuration

This block customizes the test task:

```groovy
tasks.named('test') {
    // Use JUnit Platform for unit tests.
    useJUnitPlatform()
}
```

which basically ensures that all JUnit 5 tests are discovered and executed. We don't even have tests set up in this project, so in theory we don't really need this configuration. But, as it was one of the default `gradle init` generations, let's leave it as it is.

###### Version

This block does not exist in the `gradle init` default configuration, but we decided to add because, not only is good practice, but because we will also need this attribute later on in our class assignment.

```groovy
allprojects {
    version = '1.0.0'
}
```

So, by adding this code block we are defining, that all the modules in this Gradle build will have version 1.0.0.

###### Updated build.gradle

After all these changes, our updated build.gradle file will look like this:

```groovy
/*
 * This file was generated by the Gradle 'init' task.
 *
 * This generated file contains a sample Java application project to get you started.
 * For more details on building Java & JVM projects, please refer to https://docs.gradle.org/9.2.1/userguide/building_java_projects.html in the Gradle documentation.
 */

plugins {
    // Apply the application plugin to add support for building a CLI application in Java.
    id 'application'
    id 'org.springframework.boot' version '3.2.5'
}

repositories {
    // Use Maven Central for resolving dependencies.
    mavenCentral()
}

dependencies {
    // Use JUnit Jupiter for testing.
    testImplementation libs.junit.jupiter

    testRuntimeOnly 'org.junit.platform:junit-platform-launcher'

    // This dependency is used by the application.
    implementation libs.guava

    // Dependencies required for the application
    implementation 'org.springframework.boot:spring-boot-starter-web:3.2.5'
    implementation 'org.springframework.boot:spring-boot-starter-data-jpa:3.2.5'
    implementation 'org.springframework.boot:spring-boot-starter-hateoas:3.2.5'
    runtimeOnly 'com.h2database:h2:latest.release'
}

// Apply a specific Java toolchain to ease working on different environments.
java {
    toolchain {
        languageVersion = JavaLanguageVersion.of(17)
    }
}

application {
    // Define the main class for the application.
    mainClass = 'payroll.PayrollApplication'
}

tasks.named('test') {
    // Use JUnit Platform for unit tests.
    useJUnitPlatform()
}

allprojects {
    version = '1.0.0'
}
```

Looks neat! But we know that looks is not all that matters. It needs to execute what is set up to. Time to test!

Let's try to run the application by using the Spring Boot plugin task `./gradlew bootRun`. It started the server, and now we can access employee information in http://localhost:8080/employees!

Let's do the same thing with by running the application plugin task (without the Spring Boot framework) `./gradlew run`. It also ran!

Everything seems in order until this point. But... let's do one final check.

Let's run the `./gradlew clean build` command, so we get a completely fresh compilation, test and package of our project:

```bash
Calculating task graph as configuration cache cannot be reused because file 'app/build.gradle' has changed.
> Task :app:bootJar FAILED

FAILURE: Build failed with an exception.

* What went wrong:
Execution failed for task ':app:bootJar'.
> 'java.lang.Integer org.gradle.api.file.CopyProcessingSpec.getDirMode()'

* Try:
> Run with --stacktrace option to get the stack trace.
> Run with --info or --debug option to get more log output.
> Run with --scan to generate a Build Scan (powered by Develocity).
> Get more help at https://help.gradle.org.

BUILD FAILED in 2s
9 actionable tasks: 9 executed
Configuration cache entry stored
```

Aaaaand... it failed. The drama!

But worry not, this is exactly one of the many challenges related with *translating* a project from one build tool to another. Since the way these tools work  are different from each other, many times we will face compatibility issues. Let's analyse the error message and determine if that was the case:

```bash
* What went wrong:
Execution failed for task ':app:bootJar'.
> 'java.lang.Integer org.gradle.api.file.CopyProcessingSpec.getDirMode()'
```

So, we have a task named :app:bootJar, which is a Spring Boot task that packages our application into an executable Jar. The tasks `run` and `bootRun` do not build JAR files, whereas the task `build` does. And that's exactly the stage where we are having problems.

During this task, Gradle tries to call a getDirMode() method in a CopyProcessingSpec.

So, either getDirMode() does not exist in the version of Gradle we are running, or it has a different return type. The Spring Boot Gradle plugin is expecting a different Gradle API than the one that is currently being used.

Let's check our Gradle wrapper version, by running `./gradlew --version`

```bash
------------------------------------------------------------
Gradle 9.2.1
------------------------------------------------------------

Build time:    2025-11-17 13:40:48 UTC
Revision:      30ecdc708db275e8f8769ea0620f6dd919a58f76

Kotlin:        2.2.20
Groovy:        4.0.28
Ant:           Apache Ant(TM) version 1.10.15 compiled on August 25 2024
Launcher JVM:  21.0.9 (Homebrew 21.0.9)
Daemon JVM:    /opt/homebrew/Cellar/openjdk@21/21.0.9/libexec/openjdk.jdk/Contents/Home (no JDK specified, using current Java home)
OS:            Mac OS X 15.6.1 aarch64
```

Now we know that we are running version 9.2.1 of Gradle wrapper.

Spring Boot 3.x requires Gradle 7.6+, ideally 8.x. We also know, by researching, that Gradle 9 introduced some API changes, which removed some internal methods, and that could justify our build failure.

We can safely assume that this is a compatibility issue in the build tool, and not a code issue.

The best way to fix this is by downgrading our Gradle wrapper version. The downgrade will be project-specific, and this way we don't need to change any configuration of Gradle in our machine as a whole. 

Alternatively, we could just update the version of our Spring Boot plugin in the build, but since the application was programmed in a specific version of the plugin, it's safer to work on Gradle's side rather than on the application's side.

To downgrade our Gradle wrapper version we can run the following command in our project's root:

```bash
./gradlew wrapper --gradle-version 8.3 --distribution-type all
```

The flag `--gradle-version 8.3` tells the command to set the version we want to downgrade to and `--distribution-type all` will include the documentation and sources (this part is optional, but recommended for IDE integration).

Then, we can verify our gradle wrapper version again by running `./gradlew --version`. The first time after configuring, it will download our specified version and apply it:

```bash
Downloading https://services.gradle.org/distributions/gradle-8.3-all.zip
...................10%...................20%...................30%...................40%...................50%...................60%...................70%...................80%...................90%...................100%

Welcome to Gradle 8.3!

Here are the highlights of this release:
 - Faster Java compilation
 - Reduced memory usage
 - Support for running on Java 20

For more details see https://docs.gradle.org/8.3/release-notes.html


------------------------------------------------------------
Gradle 8.3
------------------------------------------------------------

Build time:   2023-08-17 07:06:47 UTC
Revision:     8afbf24b469158b714b36e84c6f4d4976c86fcd5

Kotlin:       1.9.0
Groovy:       3.0.17
Ant:          Apache Ant(TM) version 1.10.13 compiled on January 4 2023
JVM:          21.0.9 (Homebrew 21.0.9)
OS:           Mac OS X 15.6.1 aarch64
```

Ok, now we should have a Gradle wrapper version that plays ball with our Spring Boot plugin. Let's test it by trying a `./gradlew clean build`:

```bash                                       
Starting a Gradle Daemon (subsequent builds will be faster)
Calculating task graph as no configuration cache is available for tasks: clean build

BUILD SUCCESSFUL in 25s
12 actionable tasks: 12 executed
Configuration cache entry stored.
```

It worked! The configuration of our build.gradle file, along with the alignment of our Sping Boot plugin version and Gradle wrapper version allowed for a successful configuration of our project!

We guaranteed that both the `./gradlew bootRun` and `./gradlew run` commands initialize and HTTP service in port 8080, and successfully tested the REST endpoint in a browser (http://localhost:8080/employees) and also guaranteed that the `build` task could run smoothly on our build.

Since we have our affairs in order, let's expand our functionalities!

___

#### Step 4: _Creating a custom task named deployToDev_

*This issue was allocated to Marcelo Rocha*


All right, we are ready to move on to the next part of this assignment and start to expand the functionalities of our Gradle build. We need to create a custom task named deployToDev that will perform several different tasks in a predetermined sequence (We will need to apply some `mustRunAfter` and `dependsOn` commands).

The objective is to create a new deployment directory that will collect all the necessary artifacts, dependencies and configuration files needed to execute this application on another machine.

We can check the [design of the solution section](#design-of-the-solution-1), to quickly refresh the necessary steps needed to implement this custom task.

##### Implement a cleanDeployment task

Our first requested task, is a `Delete` task type that will clean out a specific version controlled deployment directory. For that, we implemented this task:

```groovy
task cleanDeployment (type: Delete) {
    group= 'DEVOPS'
    description = 'Deletes the previous deployment/'

    delete ("build/deployment/dev")

    doLast {
        println("Previous deployment cleaned!")
    }

}
```

It's a pretty simple task, after defining our task group and description, we simply deleted the build/deployment/dev directory and delivered a "Previous deployment cleaned!" message.

This task ensures a fresh, empty deployment directory (build/deployment/dev), before copying new artifacts. 

Let's move on to...

##### Implement a copyMainApp task

For our second requested task, we need a `Copy` task type that will move the main application artifact into the deployment directory.

```groovy
task copyMainApp (type: Copy) {
    group= 'DEVOPS'
    description = 'Copies the main artifact (Fat Jar) "app-version.jar"'

    dependsOn build
    mustRunAfter cleanDeployment

    from ("$buildDir/libs")
    include("app-${version}.jar")
    into("build/deployment/dev")

    doLast {
        println("app.jar copied!")
    }

}
```

After defining the group and the description of the task, we declared that this task depends on the `build` task (good thing that we [checked that it works!](#final-buildgradle)). This will ensure that the fat jar is created and ready to be copied to the deployment directory.

We also declared that this task must run after the `cleanDeployment` task. This will ensure a clean deployment folder with no duplicates.

Because we set up a version number in the build.gradle file, the resulting jar will be named like `app-${version}.jar`, so that's exacly the file that we need to include in our copy to the deployment folder.

To top it off, we added a "app.jar copied!" message once the procedure is done.

##### Implement a copyRuntimeDependencies task

This next tasks prompt us to copy a subset of external dependencies (only the JARs that are required at runtime), into a subfolder of the deployment directory. That subfolder will be called `libs/`:

```groovy
task copyRuntimeDependencies (type: Copy) {
    group= 'DEVOPS'
    description = 'Copies runtime dependencies (Fat jar) into a lib folder inside deployment/'

    mustRunAfter copyMainApp

    from(configurations.runtimeClasspath)
    include("*.jar")
    into("build/deployment/dev/lib")

    doLast {
        println("Runtime dependencies were copied!")
    }

}
```

We keep with the standard by defining the group and description of the task and ensured that this tasks needs to run after the copyMainApp task (this guarantees that we are dealing with the same runtime dependencies).

Afterwards it's a pretty standard Copy type task with a `from`, `include` and `into`. The special part of this task is the content of `from`, where we are invoking `configurations.runtimeClasspath`. This includes every jar required at runtime (third-party libraries and other runtime components), excluding the main jar we already copied.

In similar fashion to the previous tasks, we finish off with a confirmation message "Runtime dependencies were copied!".

##### Generate a application.properties file for database persistence

So, before moving on to the copyConfigurations task, we actually need some *.properties files to copy from!

Since this application is dealing with an HTTP service and a database, we decided to create a configuration file that would alter the current database behaviour.

As of now, we can interact with our REST endpoint by adding and deleting employee entries with `curl -X POST` or `curl -X DELETE` commands to update our json file, but everytime we restart the HTTP service we lose all the modifications of the json file. The database has no persistence, and we would like to change this behaviour from in-memory (or file-based) storage to a persistent database.

###### Configuring application.properties

So, This is where a *.properties file comes in. It can hold much more info than just database properties, it's a central place for configuration of our application!

 Let's begin then: in the Gradle structure, we need to add a new folder (src/main/resources/) and generate an empty application.properties file. Spring Boot automatically loads properties files from this folder. 

To configure what we need, we can run these commands in the app folder of our project:

```bash
mkdir -p src/main/resources
touch application.properties
```

We have a file, let's now add all that what we want:

```properties
#This is a property file to persistently save data to the disk.
app.name=Payroll App
app.environment=dev
app.version=@VERSION@
app.buildTime=@BUILD_TIME@

# Use H2 file-based database
spring.datasource.url=jdbc:h2:file:./data/payrolldb
spring.datasource.username=sa
spring.datasource.password=
spring.datasource.driver-class-name=org.h2.Driver

# Let Hibernate update the schema automatically
spring.jpa.hibernate.ddl-auto=update

# Optional: enable H2 console for browsing data
spring.h2.console.enabled=true
spring.h2.console.path=/h2-console
```
___

Let's break it down by sections:

```properties
#This is a property file to persistently save data to the disk.
app.name=Payroll App
app.environment=dev
app.version=@VERSION@
app.buildTime=@BUILD_TIME@
```

This first section configures the application metadata with the name of the application (Payroll App), environment the app is running in (dev for development), the app version with a placeholder for the version of our app (@VERSION@) and a build timestamp, also with a placeholder (@BUILD_TIME@). These tokens will be replaced by appropriate values on the [copyConfigurations](#implement-a-copyconfigurations-task) task.

___

```properties
# Use H2 file-based database
spring.datasource.url=jdbc:h2:file:./data/payrolldb
spring.datasource.username=sa
spring.datasource.password=
spring.datasource.driver-class-name=org.h2.Driver
```
This is the section that configures a lightweight embedded database, suitable for our objective of demonstrating persistence:

- `spring.datasource.url=jdbc:h2:file:./data/payrolldb` this informs Spring Boot where the database is (in this case, inside our project directory in ./data/payrolldb) and how to connect it, using the H2 JDBC driver. 
- `spring.datasource.username=sa` this sets up the database username, "sa" is H2's default admin user.
- `spring.datasource.password=` this is to set a password for the database user, this was purposely left empty.
- `spring.datasource.driver-class-name=org.h2.Driver` this tells Spring which Java class to use to connect to the database, in this case the H2 JDBC driver.

___

```properties
# Let Hibernate update the schema automatically
spring.jpa.hibernate.ddl-auto=update
```
This section **directly affects** the persistence of our database: it controls whether our database is automatically created or updated based on our JPA entities (in our case, `Employee` and `Order). Without this configuration, Hibernate will not modify the schema (i.e. the structure of our database) automatically.

___

```properties
# Optional: enable H2 console for browsing data
spring.h2.console.enabled=true
spring.h2.console.path=/h2-console
```

And lastly, as a purely optional (but rather cool!) step, we can configure a web interface to browse our H2 database. We can still use `curl` commands to interact with the database, but having a web interface to perform all these tasks is way handier!

After starting the Spring Boot app, it will be possible to access this interface in our browser through the URL http://localhost:8080/h2-console.

###### Correct LoadDatabase class for expected database behaviour

Before testing the correctedness of our database behaviour, we need to slightly alter our code in the LoadDatabase class to welcome these changes.

The class LoadDatabase is annotated with @Configuration, which means Spring Boot treats it as a configuration class. It defines a bean of type CommandLineRunner, which Spring Boot runs once at startup, and it's purpose is to preload some sample data into the database. It will save two employees and two orders unconditionally everytime the app starts, which means that if we start the app multiple times, duplicate entries will be added to the database.

This would be fine for an in-memory database (like jdbc:h2:mem:), but for a persistent database (jdbc:h2:file:), it will create repeated entries on disk.

The fix:

```java
CommandLineRunner initDatabase(EmployeeRepository employeeRepository, OrderRepository orderRepository) {
    return args -> {
        if (employeeRepository.count() == 0) { // Only insert if empty
            employeeRepository.save(new Employee("Bilbo", "Baggins", "burglar"));
            employeeRepository.save(new Employee("Frodo", "Baggins", "thief"));
        }

        employeeRepository.findAll().forEach(employee -> log.info("Preloaded " + employee));

        if (orderRepository.count() == 0) { // Only insert if empty
            orderRepository.save(new Order("MacBook Pro", Status.COMPLETED));
            orderRepository.save(new Order("iPhone", Status.IN_PROGRESS));
        }

        orderRepository.findAll().forEach(order -> log.info("Preloaded " + order));
    };
}
```

Now, before saving, it checks if the table is empty and only inserts employees and orders data if no rows exist, preventing duplication.

So:

- If the rows of the table are empty, it will add Bilbo and Frodo.
- If the table has entries, it won't preload Bilbo and Frodo, and it will display the entries in the database.

The logging part remais the same. We can now restart the application multiple times without creating repeated entries!

###### Testing application.properties

Time to test! Let's start our server by running the command `./gradlew bootRun`.

Let's access http://localhost:8080/employees through our browser. This is the current list of employees:

```
{
  "_embedded": {
    "employeeList": [
      {
        "id": 1,
        "firstName": "Bilbo",
        "lastName": "Baggins",
        "role": "burglar",
        "name": "Bilbo Baggins",
        "_links": {
          "self": {
            "href": "http://localhost:8080/employees/1"
          },
          "employees": {
            "href": "http://localhost:8080/employees"
          }
        }
      },
      {
        "id": 2,
        "firstName": "Frodo",
        "lastName": "Baggins",
        "role": "thief",
        "name": "Frodo Baggins",
        "_links": {
          "self": {
            "href": "http://localhost:8080/employees/2"
          },
          "employees": {
            "href": "http://localhost:8080/employees"
          }
        }
      },
    ]
  },
  "_links": {
    "self": {
      "href": "http://localhost:8080/employees"
    }
  }
}
```

We have the cousin (always thought they were uncle and nephew!) duo Frodo and Bilbo Baggins. Let's add another employee.

At this point, we can either access the H2 console and add the new employee from there, or we can run a terminal command. For this test, let's go with the terminal command. We need to run a `curl -X POST` command to edit our json file. For that we can do:

```bash
curl -X POST http://localhost:8080/employees \
-H "Content-Type: application/json" \
-d '{"firstName":"Gimli","lastName":"son of Glóin","role":"Dwarf"}'
```

Okay, now let's check our current list of employees in http://localhost:8080/employees:

```
{
  "_embedded": {
    "employeeList": [
      {
        "id": 1,
        "firstName": "Bilbo",
        "lastName": "Baggins",
        "role": "burglar",
        "name": "Bilbo Baggins",
        "_links": {
          "self": {
            "href": "http://localhost:8080/employees/1"
          },
          "employees": {
            "href": "http://localhost:8080/employees"
          }
        }
      },
      {
        "id": 2,
        "firstName": "Frodo",
        "lastName": "Baggins",
        "role": "thief",
        "name": "Frodo Baggins",
        "_links": {
          "self": {
            "href": "http://localhost:8080/employees/2"
          },
          "employees": {
            "href": "http://localhost:8080/employees"
          }
        }
      },
      {
        "id": 3,
        "firstName": "Gimli",
        "lastName": "son of Glóin",
        "role": "Dwarf",
        "name": "Gimli son of Glóin",
        "_links": {
          "self": {
            "href": "http://localhost:8080/employees/3"
          },
          "employees": {
            "href": "http://localhost:8080/employees"
          }
        }
      },
    ]
  },
  "_links": {
    "self": {
      "href": "http://localhost:8080/employees"
    }
  }
}
```

Nice! It added Gimli.

Let's test the persistence. Let's turn off the application (a ctrl+c key command will do). 

Now, let's restart the app by running `./gradlew bootRun` and go to http://localhost:8080/employees to check our list of employees:

```
{
  "_embedded": {
    "employeeList": [
      {
        "id": 1,
        "firstName": "Bilbo",
        "lastName": "Baggins",
        "role": "burglar",
        "name": "Bilbo Baggins",
        "_links": {
          "self": {
            "href": "http://localhost:8080/employees/1"
          },
          "employees": {
            "href": "http://localhost:8080/employees"
          }
        }
      },
      {
        "id": 2,
        "firstName": "Frodo",
        "lastName": "Baggins",
        "role": "thief",
        "name": "Frodo Baggins",
        "_links": {
          "self": {
            "href": "http://localhost:8080/employees/2"
          },
          "employees": {
            "href": "http://localhost:8080/employees"
          }
        }
      },
      {
        "id": 3,
        "firstName": "Gimli",
        "lastName": "son of Glóin",
        "role": "Dwarf",
        "name": "Gimli son of Glóin",
        "_links": {
          "self": {
            "href": "http://localhost:8080/employees/3"
          },
          "employees": {
            "href": "http://localhost:8080/employees"
          }
        }
      },
    ]
  },
  "_links": {
    "self": {
      "href": "http://localhost:8080/employees"
    }
  }
}
```

We did it! Gimli remained in our employees list. This means that the persistence of the database was configured correctly.

>We completely understand that this was an extra step in the development of this assignment, but in the process we could get a better grasp on how *.properties files and databases actually work.

We are ready to move on to...

##### Implement a copyConfigurations task

Our fourth requested task is of the `Copy` type, and it prompts us to move the configuration files from src/main/resources into the deployment directory. It also asks us to inject properties such as the current build timestamp or project version.

This is the resulting code of our task:

```groovy
import java.text.SimpleDateFormat
import org.apache.tools.ant.filters.ReplaceTokens

task copyConfigurations(type: Copy) {
    group = 'DEVOPS'
    description = 'Copies config files with token replacement'

    mustRunAfter copyRuntimeDependencies

    from("src/main/resources") {
        include("*.properties")

        // Use ReplaceTokens filter for token replacement
        filter(ReplaceTokens, tokens: [
                BUILD_TIME: new Date().format("yyyy-MM-dd_HH:mm:ss"),
                VERSION   : project.version
        ])
    }

    into("build/deployment")

    doLast {
        println("Configuration files copied!")
    }
}
```

It's pretty much a standard `Copy` type task, where we defined the group and description of the task, that it must run after the `copyRuntimeDependencies` task, the origin and target folders, the type of files we want to copy from the origin folder (.properties files) and a last message confirming the success of the operation ("Configuration files copied!").

The only difference is that we needed to define a `ReplaceTokens` filter, to inject some properties into the .properties files before reaching the destination folder. For that, we used Ant's ReplaceTokens class:

```groovy
// Use ReplaceTokens filter for token replacement
filter(ReplaceTokens, tokens: [
        BUILD_TIME: new Date().format("yyyy-MM-dd_HH:mm:ss"),
        VERSION   : project.version
])
```

So, inside the .properties files, any occurrence of `@BUILD_TIME@` and `@VERSION@` will be replaced with the current timestamp `BUILD_TIME: new Date().format("yyyy-MM-dd_HH:mm:ss")` and the project version `VERSION   : project.version` respectively.

If you remember, we did add some replacement tokens [defined in the application.properties file](#configuring-applicationproperties)!

But, in order for this code to work, we need to apply some import statements to our build.gradle file, so we can have access to the usage of timestamps and the ReplaceTokens filter:

```groovy
import java.text.SimpleDateFormat //This is a standard Java Class
import org.apache.tools.ant.filters.ReplaceTokens //This is an Ant Filter class
```

This task is now ready to execute!

##### Implement a deployToDev task

This is our last, and to be fair, the simpler task to implement.

This is and "orchestrator" task, in the sense that it doesn't perform any actions by itself, but that it invokes a series of tasks in a particular order to obtain its pipeline goal.

So for that, we coded:

```groovy
task deployToDev {
    group= 'DEVOPS'
    description = 'Prepares the project for deployment'

    dependsOn cleanDeployment, copyMainApp, copyRuntimeDependencies, copyConfigurations

    doLast {
        println("Deployment to dev completed!")
    }

}
```

After defining the group and description for this task, we configured all of its dependsOn. This will automatically execute the following actions, in this order:

- cleanDeployment task;
- build task(because copyMainApp depends on it);
- copyMainApp task;
- copyRuntimeDependencies task;
- copyConfigurations task;
- deployToDev's final message "Deployment to dev completed!".

Which would create a file tree similar to this one:

```
build/
└── deployment/
    ├── dev/
    │   ├── app-1.0.0.jar                  # Main fat jar (copied by copyMainApp)
    │   └── lib/                           # Runtime dependencies (copied by copyRuntimeDependencies)
    │       ├── spring-boot-starter-web-3.2.5.jar
    │       ├── spring-boot-starter-data-jpa-3.2.5.jar
    │       ├── spring-boot-starter-hateoas-3.2.5.jar
    │       ├── h2-2.2.228.jar 
    │       └── etc...            
    └── application.properties             # With token replaced provided by copyConfigurations
```

Ready for some more extra functionalities? It's time for...

___

#### Step 5: _Creating a custom task named runFromDistribution_

*This issue was allocated to Vítor Hugo Barros*

In this step, we are asked to implement a `runFromDistribution` task that depends on the `installDist` task and that determines the OS and runs the generated distribution script (bin/app for Linux/macOS or bin/app.bat for Windows).

##### Description of the functionality

Let's break this down in smaller chunks to understand what is required.

The `application` plugin `installDist` task creates a standalone directory with our application ready to run. It: 

- copies our `build` JAR (from `bootJar` or `jar`); 
- copies all the runtime dependencies; 
- generates OS-specific start scripts (.bat files for Windows and a shell script for Unix-based systems, like Linux or MacOS);
- Organizes everything in a self-contained folder (build/install/<project-name>/) so that the app can run without Gradle.

So, this is basically a distribution layout pipeline for our app.

What we want from the `runFromDistribution` task, is to detect automatically which OS we are operating in and run the application using the correct OS start script.

___

##### Implementing runFromDistribution task

To assure all the requested features, we implemented this task in our build.gradle file:

```groovy

import org.gradle.internal.os.OperatingSystem

task runFromDistribution(type: Exec) {
    group = 'DEVOPS'
    description = 'Runs the application using the generated distribution scripts'

    dependsOn installDist

    // Determine the OS
    def os = OperatingSystem.current()
    def script = os.isWindows() ? "bin/${project.name}.bat" : "bin/${project.name}"

    // Set the working directory to the installation directory
    workingDir "$buildDir/install/${project.name}"

    // Command to execute
    commandLine script

    doFirst {
        println "Running application in $os using script: $script"
    }
}
```

We have our usual suspects: group and description of the task and a dependsOn installDist (as we already uncovered before).

Now, for the interesting parts:

```groovy
// Determine the OS
def os = OperatingSystem.current()
def script = os.isWindows() ? "bin/${project.name}.bat" : "bin/${project.name}"
```

This block of code is doing two things. Firstly, it's declaring a variable (def) named os, where we detect the operating system by using Gradle's own OS detection.

Lastly, it's executing a ternary operator (basically a compact way of writing an if-else statement in a single line). So, if the condition os.isWindows() is true (if the current OS is Widows), it will define a variable named `script` as "bin/${project.name}.bat", else it will define the variable as "bin/${project.name}".

___

```groovy
import org.gradle.internal.os.OperatingSystem
```
In order to have access to Gradle's own OS detection functionality from the previous block, we need to add an import statement to our build.gradle file, or otherwise we won't be able to define the os variable.

___

```groovy
// Set the working directory to the installation directory
workingDir "$buildDir/install/${project.name}"

// Command to execute
commandLine script
```

After the variable `script` is defined, the task sets the working directory to the installation directory "$buildDir/install/${project.name}" (in our case, it will something like build/install/app)

Afterwards, and since we are in the correct working directory, it will simply execute the value of the script variable (either bin/${project.name}.bat or bin/${project.name}).

In the end we get a "Running application in $os using script: $script" message, that informs us of our current OS and the appropriate script that was chosen for execution.

___

##### Summary

So, by running the command `./gradlew runFromDistribution` we:

- build our application distribution (via installDist);
- detect the current OS;
- pick the correct startup script;
- ensure the environment is correct (working directory);
- run the app using that script.

Another functionality successfully implemented!

___

#### Step 6: _Creating a custom task named zipJavadoc_

*This issue was allocated to Vítor Hugo Barros*

For the last task requested for the part 2 of this assigment, we need to implement a `zipJavadoc` task, that depends on the `javadoc` task, and that generates the application documentation and packages it into a Zip file to the deployment directory.

##### Description of the functionality

Ok, let's analyse the functionalities need of the two main players in this task: the `java` plugin `javadoc` task and our own custom task.

The `javadoc` task generates HTML documentation for our Java source code by running the JDK’s javadoc tool. It stores all the info in build/docs/javadoc/ by default, and it includes documentation about classes, methods, constructors, fields, parameter documentation, among other relevant project information.

Our own `zipJavadoc` task is expected to package all the generated files from the `javadoc` task into a Zip file. We decided to put the generated ZIP file in the build/deployment/dev directory.

##### Implementing ZipJavadoc task

To ensure all the requested functionalities, we implemented the following task in our build.gradle file:

```groovy
task zipJavadoc (type: Zip) {
    group = 'DEVOPS'
    description = 'Generates the Javadoc of the project and packages the output into a zip file to deployment/'

    dependsOn javadoc

    from("$buildDir/docs")
    archiveFileName = "${project.name}-${version}-javadoc.zip"
    destinationDirectory = file("$buildDir/deployment")

    doFirst {
        println "Packaging Javadoc into $archiveFileName..."
    }

    doLast {
        println "Javadoc packaged successfully at $destinationDirectory/$archiveFileName"
    }

}
```

This is a task of the Zip type, which is a task that knows how to collect files, compress them and output a .zip archive.

Before the Zip begins, we have a doFirst block that prints a "Packaging Javadoc into $archiveFileName..." message.

Then, we continue with the normal house cleaning of group and description of the task and stated that the zipJavadoc depends on the javadoc task (there is nothing to compress if javadoc is not ran before!).

Then, we selected our source files to include, which in this case is everything inside the `javadoc` task generated $buildDir/docs (in our project, build/docs).

Afterwards we name the output Zip (${project.name}-${version}-javadoc.zip), which will produce an output with the project name and current version (something like app-1.0.0.-javadoc.zip).

Then we define where to place the Zip file. As we mentioned before we want our destination directory to be $buildDir/deployment, which in our case is build/deployment.

In the end, we have a doLast block that outputs a "Javadoc packaged successfully at $destinationDirectory/$archiveFileName" message, showing the exact path of the created archive.

___

##### Summary

By running the command `./gradlew zipJavadoc` we:

- run the Javadoc generator (javadoc task);
- collect the generated documentation from build/docs/;
- package it into a Zip file with the project name and current version;
- save the Zip in build/deployment/
- print status messages before and after the task.

And this was the last requested functionality for the part 2 of this assignment!

___

### Last Considerations

#### Updated build.gradle

After all the extra new tasks, our final build.gradle file will take this form:

```groovy
import java.text.SimpleDateFormat
import org.gradle.internal.os.OperatingSystem
import org.apache.tools.ant.filters.ReplaceTokens


/*
 * This file was generated by the Gradle 'init' task.
 *
 * This generated file contains a sample Java application project to get you started.
 * For more details on building Java & JVM projects, please refer to https://docs.gradle.org/9.2.1/userguide/building_java_projects.html in the Gradle documentation.
 */

plugins {
    // Apply the application plugin to add support for building a CLI application in Java.
    id 'application'
    id 'org.springframework.boot' version '3.2.5'
}

repositories {
    // Use Maven Central for resolving dependencies.
    mavenCentral()
}

dependencies {
    // Use JUnit Jupiter for testing.
    testImplementation libs.junit.jupiter

    testRuntimeOnly 'org.junit.platform:junit-platform-launcher'

    // This dependency is used by the application.
    implementation libs.guava

    // Dependencies required for the application
    implementation 'org.springframework.boot:spring-boot-starter-web:3.2.5'
    implementation 'org.springframework.boot:spring-boot-starter-data-jpa:3.2.5'
    implementation 'org.springframework.boot:spring-boot-starter-hateoas:3.2.5'
    runtimeOnly 'com.h2database:h2:latest.release'


}

// Apply a specific Java toolchain to ease working on different environments.
java {
    toolchain {
        languageVersion = JavaLanguageVersion.of(17)
    }
}

application {
    // Define the main class for the application.
    mainClass = 'payroll.PayrollApplication'
}

tasks.named('test') {
    // Use JUnit Platform for unit tests.
    useJUnitPlatform()
}

allprojects {
    version = '1.0.0'
}

task cleanDeployment (type: Delete) {
    group= 'DEVOPS'
    description = 'Deletes the previous deployment/'

    delete ("build/deployment/dev")

    doLast {
        println("Previous deployment cleaned!")
    }

}

task copyMainApp (type: Copy) {
    group= 'DEVOPS'
    description = 'Copies the main artifact (Fat Jar) "app-version.jar"'

    dependsOn build
    mustRunAfter cleanDeployment

    from ("$buildDir/libs")
    include("app-${version}.jar")
    into("build/deployment/dev")

    doLast {
        println("app.jar copied!")
    }

}

task copyRuntimeDependencies (type: Copy) {
    group= 'DEVOPS'
    description = 'Copies runtime dependencies (Fat jar) into a lib folder inside deployment/'

    mustRunAfter copyMainApp

    from(configurations.runtimeClasspath)
    include("*.jar")
    into("build/deployment/dev/lib")

    doLast {
        println("Runtime dependencies were copied!")
    }

}

task copyConfigurations(type: Copy) {
    group = 'DEVOPS'
    description = 'Copies config files with token replacement'

    mustRunAfter copyRuntimeDependencies

    from("src/main/resources") {
        include("*.properties")

        // Use ReplaceTokens filter for token replacement
        filter(ReplaceTokens, tokens: [
                BUILD_TIME: new Date().format("yyyy-MM-dd_HH:mm:ss"),
                VERSION   : project.version
        ])
    }

    into("build/deployment")

    doLast {
        println("Configuration files copied!")
    }
}

task deployToDev {
    group= 'DEVOPS'
    description = 'Prepares the project for deployment'

    dependsOn cleanDeployment, copyMainApp, copyRuntimeDependencies, copyConfigurations

    doLast {
        println("Deployment to dev completed!")
    }

}

task runFromDistribution(type: Exec) {
    group = 'DEVOPS'
    description = 'Runs the application using the generated distribution scripts'

    dependsOn installDist

    // Determine the OS
    def os = OperatingSystem.current()
    def script = os.isWindows() ? "bin/${project.name}.bat" : "bin/${project.name}"

    // Set the working directory to the installation directory
    workingDir "$buildDir/install/${project.name}"

    // Command to execute
    commandLine script

    doFirst {
        println "Running application in $os using script: $script"
    }
}


task zipJavadoc (type: Zip) {
    group = 'DEVOPS'
    description = 'Generates the Javadoc of the project and packages the output into a zip file to deployment/'

    dependsOn javadoc

    from("$buildDir/docs")
    archiveFileName = "${project.name}-${version}-javadoc.zip"
    destinationDirectory = file("$buildDir/deployment")

    doFirst {
        println "Packaging Javadoc into $archiveFileName..."
    }

    doLast {
        println "Javadoc packaged successfully at $destinationDirectory/$archiveFileName"
    }

}
```
___

### Summary of part 2 of CA2 - Gradle

This was hard work! But with this Maven to Gradle conversion tutorial we learned:

- The general functioning of a Spring Boot application and REST;
- How to analyse `pom.xml` files and extract relevant information to a `build.gradle` file;
- How to configure a .properties file with replaceable metadata tokens and to alter the persistence of a database;
- How to perform a `deployToDev` task with multiple sub-tasks in the pipeline;
- How to use a `ReplaceTokens` filter to inject properties on a given file;
- How to generate distribution scripts and create a custom task that auto-detects the OS and runs the appropriate script;
- How to create a `zipJavadoc` task that generates the application documentation and packages it into a Zip file for deployment.

<hr style="height:2px; background-color:navajowhite;">

# Chapter 2 - An overview of alternative build tools

In Chapter 1 we understood [what is a build tool]() and what is it good for by using [Gradle]() for the case study of the Class Assignment.

Now, it's time to take a look into other popular Java (and JVM ecosystem) build tools and how they compare to Gradle regarding:

- its build automation features;
- how they can be extended with new functionality (new plugins and tasks);
- how some of the alternative tools could be used to achieve the same goals presented in the class assignment.

___

## Alternative build tools compared to Gradle

Build tools were originally developed because software projects became bigger, more complex, more interconnected and needed more automation that what older tools could reliably provide. 

Over the years, new Java build tools were developed to address Java specific issues that other, older build tools couldn't resolve so easily.

Gradle was introduced in 2008 as a successor to earlier Java-oriented build tools, addressing many of their limitations. It also preceded a new generation of build systems created to solve problems that existing tools couldn’t handle effectively.

___

### Pre Gradle build tools

Before gradle, there was already a lot of development in what comes to Java specific build tools that covered a lot of ground.

#### GNU Make (1976)

Make was the default (and only practical) build automation tool for decades, and it was designed for C and other compiled languages. Early Java projects reused Make because it already existed and worked.

It uses a `Makefile` and rules based in file timestamps.

##### Build automation features

Make uses rules and dependencies. But, it does **not**: 

- understand Java projects;
- know about dependencies;
- resolve JARs;
- compile sources automatically;
- detect the classpath;
- run tests;
- manage plugins;
- generate artifacts;

All automation must be written manually using shell commands.

So, to run some simple build tasks, we would need to explicitly tell Make (in the Makefile configuration file) the commands to run in our terminal:

```bash
javac *.java # to compile a java file
jar cf output.jar classes/ # to create a jar file called output.jar from the .class files present in classes/
cp -r src backup/ # to copy the src directory to the backup directory (to backup our project)
zip -r backup.zip backup/ # to create a zip file from our backup directory
```

Make can run anything we can type in a terminal, but it does not have Java-aware scripting or build logic capabilities like Gradle has. Make knows nothing about Java unless we specifically teach it, usually by writing shell commands inside Make rules.

##### Extend new functionality

Make is general-purpose and not Java-aware: everything must be scripted manually. Unlike Gradle, it lacks built-in dependency handling, project conventions, and Java-specific tasks.

---

##### vs Gradle

Make was used mostly for C projects, and it did not fit Java's needs directly (classpath handling, dependency JARs, source/test separation, cross-platform JVM invocation). Also, it did not map cleanly to Make's assumptions.

Make pretty much lacks everything that we would expect from a Java specific build tool out of the box! 

It is very manual compared to Gradle, and it does not understand the requirements of a Java project.

This need of creating a build tool specific to Java leads us to...

___

#### Apache Ant (2000)

Ant (Another Neat Tool) was the first major Java oriented build tool. It replaced Make’s shell commands with Java tasks and uses XML for its configuration file (build.xml), giving reproducible Java builds.

##### Build automation features

Unlike Gradle (that it implies a default directory tree for Java projects), in Ant we need to specify *where* our respective directories are and *how* to do things. And that's the main difference between these two build tools: Ant uses an Imperative paradigm and Gradle uses a Declarative one (Configuration vs Convention). 

Because of this, Ant requires more configuration for common Java projects, which can be seen as a minus from one side, but becomes more configurable and adaptable to the programmer's needs, which can be seen as a plus.

Ant has strong built in support for Java compilation, copying, zipping, cleaning, etc. (All the things you would expect from a dedicated Java build tool);

However, it does not have built in dependency management (we must manually download JARs), although that was later fixed when [Ivy](#apache-ivy-2004) was introduced.

##### Extend new functionality

Ant has lots of built-in tasks, and is highly extensible with custom tasks written in Java.

For Ant, everything is a *task*. And we can create a custom tasks written in Java and then set them up in our XML configuration file.

Ant does not have plugins *per se*, and instead we would need to use either **custom tasks** (everything is a task in Ant), or/and resort to **Antlibs** (which is the closest equivalent to a "plugin system" in Ant).

We would typically need to download JAR files with custom tasks, load them in the build.xml file by using <taskdef> or <typedef> (for antlibs) and afterwards we can invoke the tasks to use in our XML configuration file just like we would with the built-in ones.

Ant ships with many task libraries, but we can always add more, although in a more manual way compared to Gradle or even Maven.

---

##### Apache Ivy (2004)

Apache Ivy is **not a build tool**, but a dependency management system that was created to complement Ant. It provides Maven-style dependency resolution for Ant projects or other build tools that prefer to not use Maven's conventions (which, like Gradle, are Declarative rather than Imperative). 

Ivy does not perform build automation (programmable tasks) by itself, that's Ant's job.

However, Ivy integrates seamlessly into Ant through tasks and configurations, turning Ant into a fully capable dependency-aware build system.

> Plugins are extensions to our build tools, whereas dependencies are extensions to our application code.

We can declare our dependencies in an ivy.xml file and run Ivy tasks inside Ant. This will automatically download JARs from Maven repositories (like Maven Central) and then put them into a local lib directory or an Ant path.

So, even though Ivy greatly improves Ant’s dependency management capabilities, it still does not allow Ant to outperform Gradle in other areas, such as ease of defining custom tasks, automation features, performance, or incremental builds.

___

##### vs Gradle

Ant is imperative and XML-based, requiring explicit directory and task definitions. Compared to Gradle, it is more verbose and less DSL-friendly, but highly configurable for non-standard workflows.

Ivy adds dependency management to Ant, but it does not provide build automation. Gradle integrates both seamlessly, with richer resolution and caching features.

___

#### Apache Maven (2004)

Maven was introduced as a successor to Ant, with the goal of bringing a standard structure, convention and dependency management into Java project builds.

It replaced the Imperative paradigm of Ant to a Declarative, convention-over-configuration, one (much like Gradle), reducing significantly boilerplate code for common Java project layouts.

Like Ant, Maven uses XML for its configuration file (pom.xml - project object model). Unlike Ant, where we needed to describe *how* the project is built, in Maven we can just define *what* the project is, since the build process is driven by conventions, default lifecycle phases and standardized plugins.

Maven follows a standardized file strucutre:

| Folder                  | Meaning                                 |
|-------------------------|-----------------------------------------|
| target                  | **Default work directory**               |
| src                     | **All project source files go in this directory** |
| src/main                | **All sources that go into primary artifact** |
| src/test                | **All sources contributing to testing project** |
| src/main/java           | **All Java source files**                |
| src/main/webapp         | **All web source files**                 |
| src/main/resources      | **All non compiled source files**        |
| src/test/java           | **All Java test source files**           |
| src/test/resources      | **All non compiled test source files**   |


##### Build automation features

Maven enforces a **standard directory structure**. As long as a project follows Maven's conventions, very little configuration is needed.

For most Java projects, Maven’s conventions eliminate the need for custom scripting. Tasks such as compilation, testing, packaging, site generation, and installation are already part of the predefined lifecycle and automatically bound to the respective directories.

Maven has dependency management built-in through its <dependencies> section and its integration with repositories such as Maven Central. This was one of the major improvements over Ant, which originally lacked dependency resolution until Ivy appeared.

However, Maven’s strict lifecycle and XML-based configuration can become restrictive for more complex, unconventional builds—an area where Gradle’s flexible DSL typically performs better. Also, even though Maven and Gradle share the Declarative paradigm, Gradle allows us to configure non-standard projects more easily than Maven. So, we can say that Gradle is Declarative by default, but Imperative when needed.

##### Extend new functionality

Maven is highly extensible through its plugin system, which is fundamental to how Maven operates. Nearly every aspect of Maven—compiling code, running tests, packaging artifacts, generating reports—is handled by plugins.

A Maven build is essentially:
- a project model (pom.xml);
- a lifecycle;
- a set of plugins bound to lifecycle phases.

> A default Maven lifecycle can look like this sequence of phases: `validate → compile → test → package → verify → install → deploy`

To extend Maven, developers can:
- use existing plugins by adding them to the POM;
- write custom plugins in Java;
- use plugin parameters to customize behavior;
- bind plugins to different lifecycle phases;
- override default plugin executions.

Maven downloads plugins automatically from repositories, making the plugin ecosystem far easier to use than Ant’s manual JAR management. However, Maven plugins are themselves highly structured and follow Maven’s conventions. Creating or modifying them is often more rigid and verbose than writing custom Gradle tasks.

___

Maven was the first Java build tool with built-in dependency management, making it a major step forward.

Dependencies are declared declaratively, with Maven handling:
- downloading JARs;
- resolving transitive dependencies;
- managing version conflicts;
- caching artifacts locally;
- retrieving plugins.

This makes dependency management far easier than Ant+Ivy, and more structured than most custom solutions.

Gradle provides the same capabilities but with:
- more flexible resolution rules;
- richer dependency configurations;
- better performance (e.g., incremental resolution, build caching);
- shorter and more expressive syntax.

So while Maven’s dependency model is powerful and standardized, Gradle extends the concept further.

___

##### vs Gradle

Maven standardizes builds with XML conventions and a plugin-based lifecycle. Compared to Gradle, it is more rigid, less performant for large or non-standard projects, and less expressive for custom logic.

___

#### Apache Buildr (2007)

Apache Buildr is a build system for Java (and other JVM languages) written in Ruby.
It was designed to provide a simple, declarative, and convention-based way to build projects, while remaining highly extensible. Buildr integrates dependency management, project packaging, and common build tasks out of the box.

In a very crude and oversimplified way, we can say that Buildr is pretty much Maven with Ruby DSLs instead of XML configuration(buildfile vs pom.xml).

This allows more concise and expressive build scripts compared to Ant or Maven, while still leveraging conventions similar to Maven. Like Gradle, Buildr allows us to break from the convention when necessary.


##### Build automation features

Like Maven, Buildr follows a Declarative, convention-over-configuration approach, similar to Gradle and Maven. By default, Buildr expects standard project structures as seen [before](#apache-maven-2004).

Buildr handles compilation, packaging (JAR/WAR), running tests, and generating documentation automatically.

It also includes built-in support for:
- dependency resolution (Maven repositories);
- project packaging;
- testing integration (JUnit, TestNG);
- artifact installation and deployment.

Compared to Gradle, Buildr is less flexible for complex customizations, but it provides a very straightforward approach for standard Java projects. Its Ruby DSL makes scripting and custom tasks concise, though the Ruby dependency can be a barrier in environments strictly tied to Java.

##### Extend new functionality

Buildr is extensible using custom tasks written in Ruby, which can manipulate projects, files, or integrate external tools.

- Everything in Buildr is essentially a task.
- You can define your own tasks and attach them to standard build phases, much like Gradle tasks.
- Ruby’s full programming capabilities allow advanced logic directly in the build file, unlike Maven’s or Ant’s XML.

Buildr also supports plugins, although the ecosystem is smaller than Gradle’s. 

We can extend Buildr by requiring external Ruby libraries or creating reusable tasks that act like plugins. Unlike Maven or Ant, the Buildr DSL allows us to integrate logic seamlessly without writing compiled Java classes.

___

Buildr has built-in dependency management via Maven repositories. We can declare dependencies in the Buildfile.

Like Maven, Buildr will automatically download the required JARs, handle transitive dependencies and cache artifacts locally.

This makes dependency management as easy as Gradle, and more integrated than Ant+Ivy, though Gradle offers more flexible dependency resolution rules, conflict resolution, and caching mechanisms.

##### vs Gradle

Buildr uses a Ruby DSL for declarative builds and dependency management. Unlike Gradle, its ecosystem is smaller, incremental builds are less advanced, and JVM focus is stronger.

___

#### sbt (simple build tool) (2008)

sbt (Simple Build Tool) is a build tool primarily used for Scala projects, though it also supports Java. Scala is a programming language that runs on the JVM, and it can interoperate fully with Java.

Although it's not a 100% Java focused build tool, we still decided to include it in our analysis.

sbt replaced XML-based configuration with a DSL in Scala (build.sbt), allowing more programming control over builds while still supporting a Declarative style configuration.

##### Build automation features

Unlike Gradle, which has a convention-over-configuration approach with a default Java project structure, sbt assumes less about your project layout but still provides defaults for common Scala/Java directories (src/main/scala, src/test/scala, etc.). sbt is both Declarative and Imperative: you can declare tasks and dependencies concisely, but you can also write Scala code to define custom build logic, giving it a flexibility that, for instance, Ant lacks.

sbt has built-in support for compilation, testing, packaging, running applications, and incremental builds. Its incremental compiler only recompiles files that changed, which makes builds faster in large projects, a feature Gradle also offers but Ant lacks by default.

Dependency management is built into sbt through integration with Maven/Ivy repositories, so unlike Ant, you don’t have to manually download JARs.


##### Extend new functionality

sbt uses a plugin system, where new features can be added via community or custom plugins. Plugins can define new tasks or settings, much like Gradle plugins, but written in Scala.

Custom tasks can also be added directly in the build.sbt file as Scala code, giving full flexibility to define what the build should do.

Compared to Gradle, sbt is less about Declarative configuration syntax and more about combining Scala code and build DSL, which provides powerful extensibility but can be less approachable for simple projects.

##### vs Gradle

sbt is Scala-first, combining Declarative and programmatic configuration. Gradle is more Java-centric, with broader plugin support and multi-language flexibility.
___

### Post Gradle build tools

As software projects continued to grow in size and complexity, new build tools emerged to address challenges that older tools could no longer handle effectively.

Over the last decade, the rise of cloud computing and the trend toward distributed systems have changed how large projects are developed and built. Modern projects often need to be built across multiple machines: sometimes in CI pipelines, sometimes in remote systems, and sometimes across globally distributed teams.

This introduced new requirements for build tools: configurations must be reproducible, portable, and consistent across many different environments.

___

#### Mill (2010)

Mill is a modern Scala-based build tool designed as a simpler and faster alternative to sbt. It replaces XML or Scala DSL configuration with concise, Scala scripts, giving reproducible builds while keeping the build definition readable and maintainable (build.sc).

sbt is a feature-rich Scala build tool with a DSL and plugin ecosystem for complex builds, while Mill is simpler and faster, using programmatic Scala scripts, ideal for smaller or modular projects.

Again, like sbt, although Mill is not a 100% Java focused build tool, we still decided to include it in our analysis since it has Java support.

##### Build automation features

Unlike Gradle, which uses a declarative DSL and convention-over-configuration, Mill allows you to define modules and tasks in Scala, but it also provides sensible defaults for standard project structures (src, test, out) to simplify configuration.

Mill supports compilation, testing, packaging, and running applications for both Scala and Java projects. It also has incremental compilation, only rebuilding the parts of the code that changed, making it faster for large projects. 

Dependency management is built in via Maven/Ivy repositories, so we don’t have to manually manage JARs.

Compared to Gradle, Mill’s syntax is more minimalistic and Scala centered, while still being flexible for more advanced builds. Its simplicity is a strong point, especially for smaller projects or developers familiar with Scala.

##### Extend new functionality

Mill is designed around modules and tasks, where each module defines its sources, dependencies, and tasks. You can extend functionality by writing custom tasks in Scala, which can be easily composed with existing tasks.

Unlike Gradle, Mill does not have a large plugin ecosystem, but its programmatic nature allows developers to implement custom tasks directly in the build file or via reusable libraries.

Mill also supports cross-building for Scala versions, a feature that is more cumbersome in Gradle or sbt, making it especially suited for Scala library development.

##### vs Gradle

Mill is simple, Scala-focused, and uses programmatic scripts for tasks. Gradle supports larger, multi-language projects with a richer plugin ecosystem and convention-over-configuration approach.

___

#### Bazel (2015)

Bazel is a high-performance build tool developed by Google for building and testing large-scale, multi-language projects. It uses a declarative build language called Starlark (a Python-like DSL) and emphasizes reproducible, hermetic builds and extreme scalability.

##### Build automation features

Unlike Gradle, which assumes a default directory layout and convention-over-configuration approach, Bazel requires you to define your targets and dependencies explicitly in BUILD files, though it encourages consistent project structure for efficiency. Bazel treats everything as a target (library, binary, test, etc.) and executes builds in a sandboxed environment (running each build action or task in a controlled, isolated environment), ensuring that outputs depend only on declared inputs.

Bazel has built-in support for compilation, testing, packaging, and caching of outputs. Its remote caching and execution capabilities allow very fast incremental and parallel builds, even across massive codebases.

Dependency management is handled through external repositories and can integrate with Maven or other sources, but every dependency must be explicitly declared.

##### Extend new functionality

Bazel is extensible via Starlark, which allows you to define custom rules and macros for your build. Unlike Gradle’s large plugin ecosystem, Bazel encourages creating reusable build rules instead of plugins, making builds predictable and consistent across teams.

Because of its design, Bazel is ideal for monorepos or large projects with multiple languages, while Gradle offers a more general-purpose, convention-driven approach suitable for smaller projects or typical Java/Android builds.

##### vs Gradle

Bazel emphasizes explicit targets, sandboxed builds, and reproducibility at scale. Gradle is more flexible and easier to adopt for typical Java/Android projects but less tailored for massive monorepos.

___

#### Pants v2 (2020)

Pants v2 is a modern, extensible build system designed for large polyglot codebases, especially monorepos. It uses a declarative configuration approach with pants.toml and lightweight BUILD files, and focuses on incremental, cache-heavy, parallel builds with strong Python, JVM, and Go support.

##### Build automation features

Unlike Gradle, which relies on a declarative DSL and assumes a default directory layout, Pants requires developers to define targets explicitly in BUILD files but automates much of the structure and dependency inference. Pants v2’s major feature is its dependency inference, reducing boilerplate by detecting imports automatically, something Gradle typically requires plugins or manual configuration for.

Pants has built-in support for compiling, testing, packaging, codegen, linting, and formatting across multiple languages. Its engine is designed for fine-grained caching, meaning it only rebuilds what is strictly necessary. Pants also supports remote caching and remote execution, enabling very fast incremental builds in large-scale or distributed environments.

Dependency management uses the native tools of each ecosystem (e.g., pip for Python, Maven repos for JVM), coordinated through Pants’ own targets.

##### Extend new functionality

Pants is extended through “goals” and custom rules written in Python. Instead of conventional plugins like in Gradle, Pants encourages rule-based extensions that operate within its dependency graph engine, providing reproducible and hermetic builds.

Pants is particularly strong in monorepositories, where it can manage thousands of targets efficiently. Compared to Gradle, Pants focuses more on automatic dependency inference, hermetic execution, and cross-language consistency, while Gradle excels at DSL flexibility and ecosystem size.

##### vs Gradle

Pants focuses on large polyglot codebases with automatic dependency inference and fine-grained caching. Gradle excels in flexibility and DSL expressiveness, whereas Pants prioritizes hermetic, incremental builds at scale.

___

#### Buck2 (2023)

Buck2 is Facebook/Meta’s next-generation build system, a redesign of the original Buck, emphasizing performance, parallelization, remote execution, and hermetic builds. It uses a Starlark-based configuration language, similar to Bazel, aiming for reproducible builds at massive scale.

##### Build automation features

While Gradle follows a convention-based, declarative DSL, Buck2 requires explicit definition of rules and targets inside BUCK files, giving developers tight control over dependencies and build actions. Buck2 executes builds through an aggressively parallel, sandboxed, dependency-aware engine, which ensures that only changed inputs trigger rebuilds.

Buck2 supports compilation, testing, packaging, code generation, and more across multiple languages (Java, Kotlin, C++, Rust, Python, etc.). Its architecture centers on fine-grained actions, deep caching, and remote execution, making it extremely effective on large, multi-language codebases.

Dependency management in Buck2 is typically done via external rule sets (e.g., Maven integration rules), and dependencies must be explicitly defined, similar to Bazel.

##### Extend new functionality

Buck2 is extended with Starlark rules, allowing developers to define custom build behavior in a reproducible, sandboxed manner. Rather than a plugin system like Gradle’s, Buck2 emphasizes reusable rule sets and deterministic build steps.

Buck2 excels in huge monorepos where speed, reproducibility, and incremental performance are critical. In contrast, Gradle offers more flexibility, wider ecosystem support, and easier adoption for typical Java/Android or general-purpose builds.

##### vs Gradle

Buck2 targets massive, multi-language monorepos with explicit rules, sandboxed execution, and aggressive parallelism. Gradle offers broader ecosystem support and ease of use for conventional projects, while Buck2 maximizes performance and reproducibility in huge codebases.

___

## Situations where build tools might be used

| Build Tool (Year)         | Type                                            | Project Size         | Key Features / Strengths                                                                 | Best Use Cases / Notes                                                      |
|---------------------------|--------------------------------------------------|----------------------|------------------------------------------------------------------------------------------|-----------------------------------------------------------------------------|
| **GNU Make (1976)**       | Imperative, general-purpose                      | Small                | Runs arbitrary shell commands; very lightweight                                          | Not Java-aware; fully manual scripting; good only for tiny/legacy workflows |
| **Apache Ant (2000)**     | Imperative, XML-based                            | Small to Medium      | Strong Java tasks; highly customizable; flexible directory layout                       | Verbose; lacks built-in dependency management unless paired with Ivy        |
| **Apache Ivy (2004)**     | Dependency manager (for Ant)                     | Small to Medium      | Adds Maven-like dependency resolution to Ant                                            | **Not a build tool!**; only handles dependencies                            |
| **Apache Maven (2004)**   | Declarative, XML, convention-over-configuration  | Small to Large       | Standard layout; predictable lifecycle; rich plugin ecosystem; built-in deps            | Excellent for standard Java projects; rigid for unconventional builds       |
| **Apache Buildr (2007)**  | Declarative with Ruby DSL                        | Small to Medium      | Concise Ruby syntax; Maven-style conventions; integrated dependency mgmt                | Good for Ruby-friendly teams; small ecosystem                               |
| **Gradle (2008)**         | Hybrid (Declarative + Imperative), Groovy/Kotlin | Small to Enterprise  | Flexible DSL; incremental builds; build caching; large ecosystem; fast                  | Best all-around JVM tool; great for Android and complex automation          |
| **sbt (2008)**            | Scala DSL (Declarative + Imperative)             | Medium to Large      | Incremental compiler; strong Scala support; plugin system                               | Ideal for Scala or mixed Scala/Java projects                                |
| **Mill (2010)**           | Scala-based, programmatic                        | Small to Medium      | Very fast; minimal syntax; modular structure                                             | Lightweight alternative to sbt                                              |
| **Bazel (2015)**          | Declarative, Starlark, hermetic                  | Medium to Enterprise | Sandboxed builds; remote caching; reproducible; multi-language                          | Perfect for large polyglot monorepos                                        |
| **Pants v2 (2020)**       | Declarative + rule engine (Python rules)         | Medium to Enterprise | Automatic dependency inference; fine-grained caching; multi-language support            | Excellent for monorepos needing strong automation                           |
| **Buck2 (2023)**          | Declarative, Starlark-based, hermetic            | Large to Enterprise  | Extreme parallelism; deterministic builds; scalable; remote execution                   | Best for huge monorepos with performance-critical pipelines                 |


___

## Design of solutions with alternative tools

In this section we will very succinctly explore three different very high level workflows, each representing a different type of build tool, to get a grasp on how they could handle this class assignment:

### GNU Make

GNU Make is a general-purpose build tool that predates Java-specific build systems. It relies entirely on manually written rules and shell commands, making it flexible but requiring explicit handling of compilation, dependencies, and project structure. **Dependency management is manual: all JARs must be downloaded and referenced explicitly.**

**Build file:** `Makefile`  
**Extra config needed:** none (manual scripts only)

- Part 1:
  - **Compile / runServer:** targets invoking `javac` and `java` with manually specified classpaths.
  - **Tests:** a `test` target manually running JUnit, downloading JARs as needed.
  - **Backup & Zip:** `backup:` copies `src/` (`cp -r src backup/`) and `zip:` archives it (`zip -r backup.zip backup/`).
  - **Toolchains:** relies on system `JAVA_HOME` and installed JDK.
- Part 2
  - - Analysed original pom.xml files and converted them to a `Makefile`; 
  - **Spring Boot:** classpath assembled manually; external JARs copied to a `lib/` directory.

---

### Apache Buildr

Apache Buildr is a Ruby-based build system designed for JVM projects. It provides convention-over-configuration features similar to Maven, but with a more concise Ruby DSL, making it easier to define tasks, dependencies, and packaging. **Dependency management is built-in via Maven repositories, automatically downloading and caching required JARs.**

**Build file:** `buildfile` (Ruby DSL)  
**Extra config:** optional `Gemfile` to pin Buildr version

- Part 1:
  - **runServer:** defined as a Ruby task in `buildfile` calling `sh "java -cp …"`.
  - **Tests:** `test.using :junit`; dependencies declared with `compile.with`.
  - **Backup & Zip:** implemented via custom Ruby tasks (`cp_r`, `zip`).
  - **Toolchains:** managed via RubyGems + `JAVA_HOME`.
- Part 2:
  - Analysed original pom.xml files and converted them to a `buildfile`;
  - **Spring Boot:** tasks and dependencies added in `buildfile`; JAR packaging handled automatically by Buildr.

---

### Pants V2

Pants V2 is a modern, extensible build system optimized for large-scale, polyglot codebases. It emphasizes reproducible, hermetic builds and dependency inference, reducing boilerplate while supporting incremental and parallel builds. **Dependency management is integrated, using `jvm_artifact` targets to automatically resolve and cache JARs from Maven or other repositories.**

**Build files:** `BUILD` / `BUILD.py` (per directory), plus `pants.toml` for global settings  
**Extra config:** optional Python plugin folder (`pants-plugins/`) for custom tasks

- Part 1:
  - **runServer:** define a `jvm_binary` target; execute with `pants run :app`.
  - **Tests:** `java_tests` targets; run via `pants test`.
  - **Backup & Zip:** implemented with a custom Python rule in `pants-plugins/` to copy and archive sources.
  - **Toolchains:** pinned in `pants.toml` under `[jvm]`; fully hermetic.
- Part 2:
  - Analysed original pom.xml files and converted them to a `BUILD` / `BUILD.py`;
  - **Spring Boot:** dependencies defined with `jvm_artifact`; Pants handles runtime JARs and classpaths automatically.

___

This section provided us with a comprehensive overview of the historical and current available build tools for the Java programming language.

In the next chapter, we will select one of our analysed build tools and implement it in our class assignment.

<hr style="height:2px; background-color:navajowhite;">

# Chapter 3 - Ant + Ivy

Let’s now explore our alternative solutions! For this class assignment, we opted for a _vintage_ approach by using Ant (enhanced with Ivy) as our alternative build tool.

For the [first part](#implementing-new-functionalities-on-an-ant-build-without-ivy), we decided to implement a solution by using just Ant, and on the [second part](#converting-a-spring-boot-application-from-maven-to-ant-with-ivy) we opted for a solution with Ant and Ivy (Ant's dependency management system).

___

## What is Ant and Ivy?

So, what is Ant and what is Ivy?

Well, we are in luck, because they were already described in [Chapter 2](#apache-ant-2000). 

Before proceeding, we invite you to revisit that section to get a general introduction to these tools and what they can do, compared to Gradle!

___

## The build.xml configuration file

Now that we are properly introduced with the alternative tools that we will be using in this chapter, let's start describing and analysing the way they operate.

### XML

The build.xml file is the heart of an Ant project. It's the direct equivalent to Maven's pom.xml and Gradle's build.gradle files.

It's written in XML (eXtensible Markup Language), a text format that uses tags, attributes and hierarchy to organize information. Unlike Gradle's DSLs (Kotlin and Groovy), there is no logic involved in the creation of the build.xml, only structured data. XML is similar to the more popular HTML (Hyper Text Markup Language). While HTML describes how things *look*, XML describe what things *are*.

It's also important to understand that XML does not execute anything by itself, it only organizes information so that computers can read it consistently.

Knowing that Ant is an Imperative (rather than Declarative) build tool, we can already infer that our build file will be a lot more verbose than Maven or Gradle's equivalents.

### build.xml

Ant projects are composed of targets, and each target contains tasks. Tasks do the actual work. Targets define build steps and dependencies between them.

Ant comes with a lot of built-in tasks that will help us define the build logic. These are some of the most commonly used ones:

| Task         | Description                                       |
|--------------|---------------------------------------------------|
| `<copy>`     | Copies files or directories                       |
| `<delete>`   | Deletes files or directories                       |
| `<mkdir>`    | Creates a directory                                |
| `<move>`     | Moves or renames files                             |
| `<chmod>`    | Changes file permissions                           |
| `<touch>`    | Updates file timestamp or creates an empty file    |
| `<javac>`    | Compiles Java source files                         |
| `<java>`     | Runs a Java class                                  |
| `<javadoc>`  | Generates Java documentation                       |
| `<jar>`      | Creates a JAR archive                              |
| `<exec>`     | Runs an external program (OS command)              |
| `<zip>`      | Creates a ZIP archive                              |
| `<unzip>`    | Extracts a ZIP archive                             |
| `<tar>`      | Creates a TAR archive                              |
| `<untar>`    | Extracts a TAR archive                             |
| `<gzip>`     | Compresses files with GZIP                         |
| `<property>` | Declares or loads a variable                       |
| `<echo>`     | Prints a message to the console                    |
| `<loadfile>` | Loads a file’s contents into a property            |
| `<condition>`| Creates conditional logic                          |
| `<target>`   | Defines a build step                               |
| `depends`    | Specifies target dependencies                      |
| `<antcall>`  | Calls another target                               |
| `<fail>`     | Stops the build with an error                      |
| `<path>`     | Defines a classpath                                |
| `<pathelement>` | Adds an entry to a classpath                    |
| `<fileset>`  | Defines a group of files using patterns            |
| `<filterset>`| Replaces placeholders in files                     |
| `<input>`    | Prompts the user for input                         |
| `<uptodate>` | Checks whether files are up to date                |

So, as an example, to define where a build directory is, we would need to use the <property> task. This property can be expanded later in other parts of the document. We can write something like this:

```xml
<property name="build.dir" value="build"/>
```

And to create a simple cleaning task of the build directory that we just defined, we would need to define a <target>, with a <delete> task inside. It would look something like this:

```xml
<target name="clean">
    <delete dir="${build.dir}"/>
</target>
```

A target is not really a task in itself. Targets group tasks together, and can be seen as _containers_ of tasks.

A target can also require another target before running (depends="some task"). This is exactly the same behaviour as Groovy's dependsOn.

So, in summary, besides Ant's built in basic tasks(like <javac>,<copy> or <jar>), all the other build related tasks from a common project lifecycle (such as compile, package, deploy, clear and others) must be defined manually by us into build steps!

Again, since Ant is **not** convention based, we are responsible for describing **exactly** what our build tasks mean. Also, there's not really a plugin system like in Gradle that can provide use with a lot of handy tasks from the get go. Everything is up to us!

### Dependency management

Ant is just a build tool and NOT a dependency tool.

So, if we need a library for our production code we need to:

- Download all the needed JARs manually from somewhere (like Maven Central);
- Put them into a lib/ folder;
- Add them to our classpath manually in build.xml.

A classpath is a list of places where Java looks for .class and .jar files when running or compiling a program.

___

So, if we manually downloaded some dependencies and added them to a lib/ directory, we would need to configure the build.xml file so that Java's compiler knows where to look for dependencies, like so:

```xml
<path id="classpath">
    <fileset dir="lib">
        <include name="*.jar"/>
    </fileset>
</path>

<javac srcdir="src" destdir="build/classes" classpathref="classpath"/>
```

Now, what to do if you are programming with massive frameworks that require a ton of dependencies?

We have two options: either face the herculean task of downloading manually an endless list of dependencies from one or several different places and put them in our lib folder, OR we can use Ivy, that was developed specifically to do that for us.

___

## The ivy.xml and ivysettings.xml configuration files (dependency management)

So, [Ivy](#apache-ivy-2004) appeared as Ant's long awaited dependency management system.

Ivy gives Ant the ability to download dependencies automatically, manage versions, manage transitive dependencies (dependencies of dependencies) and use Maven repositories. This is something that Gradle has as a built-in feature.

In order for Ivy to work with Ant, we need to create and configure two files: ivy.xml and ivysettings.xml

### ivysettings.xml

Let's start with ivysettings.xml. This file defines from **where** to download the dependencies we want. We can set up the file like so:

```xml
<ivysettings>
    <resolvers>
        <ibiblio name="central" m2compatible="true"/>
    </resolvers>
</ivysettings>
```

And in this case, we defined that Ivy will fetch its dependencies from the usual suspect, Maven Central (<ibiblio name="central" m2compatible="true"/>).

### ivy.xml

This file defines **which** dependencies we want in our project. We can define them in ivy.xml, like so:

```xml
<dependencies>
    <dependency org="org.springframework.boot"
                name="spring-boot-starter-web"
                rev="latest.release"/>
</dependencies>
```

In this case, this would add the latest release of the Spring Boot Starter Web dependency to our project.

### Configuring Ivy in the build.xml

The last thing to do, is to invoke Ivy inside Ant. For that we would need to load Ivy like so:

```xml
<!-- Load Ivy -->
<taskdef name="ivy" classname="org.apache.ivy.ant.IvyAntSettings" classpath="lib/ivy-2.5.1.jar"/>
<taskdef name="ivy:resolve" classname="org.apache.ivy.ant.IvyResolve" classpath="lib/ivy-2.5.1.jar"/>
<taskdef name="ivy:retrieve" classname="org.apache.ivy.ant.IvyRetrieve" classpath="lib/ivy-2.5.1.jar"/>
```

With <taskdef> we can use Ivy tasks, such as <ivy:resolve> and <ivy:retrive>. The following Ant task would be handy to resolve the dependencies we defined in ivy.xml:

```xml
<!-- ==== Resolve dependencies ==== -->
<target name="resolve">
    <ivy-configure file="ivysettings.xml"/>
    <ivy-resolve/>
    <ivy-retrieve pattern="lib/[artifact]-[revision](-[type]).[ext]" />
</target>
```

Now, by running `Ant resolve`, it will, in this order, load our ivysettings.xml configuration file (where to download dependencies), download them (ivy-resolve), and then copy them to the lib/ folder with a naming pattern defined by us.

Great! let's now look to...

___

## A typical Ant + Ivy project layout

The difference between Ant and Maven/Gradle is that Ant does not have a default directory structure for files, and instead we need to define **every** folder inside the build.xml. 

If we so wish, we could define a project structure similar to Maven/Gradle's in our build.xml and then configure our ivy.xml and ivysettings.xml files for dependency management. The file tree of that resulting project would look similar to this:

```
my-project/
├── build.xml                  # Main Ant build file
├── ivy.xml                    # Ivy module descriptor (declares dependencies)
├── ivysettings.xml            # Ivy settings (resolvers, cache, etc.)
├── src/
│   ├── main/
│   │   └── java/              # Java source code
│   └── test/
│       └── java/              # Test source code
├── lib/                       # Manually added libraries (optional, if ivy is not set up)
├── build/                     # Output directory for compiled classes, jars, etc.
│   ├── classes/               # Compiled classes
│   ├── test-classes/          # Compiled test classes
│   └── jars/                  # Generated jars
└── reports/                   # Reports (test reports, coverage, etc.)
```

___

## Generated files and key outputs

So, in an Ant project, most files are manually created (like build.xml) or are part of your source (src/). Ant itself does not generate a lot of files automatically, but it does produce certain outputs when we run build targets.

The only "automatic" file output would be for dependencies, but just in case we configured Ivy in our project.

___

## Main Ant tasks

As stated previously, Ant itself doesn’t come with “commands” (built-in or plugin tasks) like Gradle or Maven. Everything in Ant is based on tasks and targets that we define in our build.xml.

The only help we will have here is that Ant has a set of built-in tasks that we can use inside our targets. Otherwise, every other lifecycle related task will need to be manually configured by ourselves.

___

## Implementing new functionalities on an Ant build (without Ivy)

Now that we understand what Ivy can do (and most importantly, *cannot* do), let's apply the same requirements from the part 1 of this class assignment, but in Ant (without ivy).

But for that, we will need to perform one extra step that will be similar to what we did on the part 2 of this assignment. In order to create the required tasks for an Ant project, we will need to translate our Gradle build into an Ant build.

### Setup

We already have access to our Chat application that was needed to implement the part 1 of this assignment.

What we don't have, is Ant installed in our system yet! So, let's do it with the command in the terminal:

```bash
brew install ant
```

After installation, we can confirm the success of the operation with `ant -version`. We should get a result similar to this:

```
Apache Ant(TM) version 1.10.15 compiled on August 25 2024
```

Great, we are good to go!

### Analysis of the problem

Similarly to part 1 with Gradle, the task is to enhance a basic multithreaded chat server application that is built with Gradle.

So, before everything, we will need to create an Ant project that will correspond in functionality to the Gradle one.

In summary, this part of the assignment requires us to:

- Recreate the Gradle-based build of **Chat application** using Ant;
- Ensure functional equivalence between the Gradle and Ant builds;
- Extend the Ant build by implementing the requested custom tasks.

These changes should be made in the `build.xml` file, which is the main configuration file for Ant. It defines how the application is built, tested, and ran. It's where tasks are configured, ensuring that the server, backups, and zip files work in an integrated and consistent way for all developers.

By the end of the implementation we should have:

- A fully functional and equivalent Ant build to the original Gradle build;
- New functionalities:
    - Add a RunServer Ant task to execute the server;
    - Add a unit test and update the Ant build script (and dependencies) to execute it;
    - Add a Task of type Copy to make a backup of the sources of the application;
    - Add a Task of type Zip to make an archive of the backup of the application.

### Design of the solution

Let’s break down the requested task and our workflow into smaller parts, focusing on how to initialize, translate, configure and expand the functionalities of our newly created Ant project.

> At this point we will assume that every new part of this class assignment will be managed in Git with its own branch, and we won't cover extended information about Git management.

Before everything we need to understand how the application runs. So, by working only with the original Gradle-based chat server project we should:

- Download the app and execute it via the provided scripts or Gradle tasks;
- Test the multithreaded chat server by connecting multiple clients and verifying message exchange.

This will provide us with some understanding of how the app works and what to expect after we are done with the initialization and *translation* of Gradle's build configurations into Ant. We already tested the chat application in Chapter 1.

For ease of implementation, we decided to divide the development of this assignment into several steps. We used GitHub's issues tool to create issues and allocate them between the collaborators.

For this section of the assignment, the issues will include:

1. Initializing the Ant project:
    1. Create a local branch named `CA2-part1-alt` and push it to the repo;
    2. Create the `build.xml` file in the root of the project;
    3. Configure standard properties in `build.xml`, such as `src.dir`, `build.dir`, `lib.dir` and `dist.dir`.
    4. Reproduce the project folder structure as used in the Gradle project (`src/main/java`, `src/test/java`, `lib`, `build`, etc.);
    5. Create a custom `init` task that mimics `gradle init` directory creation part and creates a Gradle-like folder structure.
2. Translating Gradle build to Ant build:
    1. Define targets in `build.xml` corresponding to Gradle tasks:
        1. `clean`: delete compiled classes and build outputs;
        2. `test`: execute unit tests;
        2. `build`: compiles .class src and test files, runs tests and creates the main .jar artifact; 
        3. `runServer`: execute the chat server;
    2. Configure the classpath to include required dependencies from `lib` folder or external repositories;
    3. Manually download from Maven Central the required dependencies;
    4. Verify compilation and runtime of the server using the Ant targets, ensuring equivalence with Gradle's behavior.
3. Implementing custom Ant tasks:
    1. `runServer` task:
        1. Create a target `runServer` that starts the chat server in a separate process;
        2. Ensure the server runs on the expected port and accepts multiple client connections; 
    2. Unit test task:
        1. Add a simple test class in `src/test/java`;
        2. Configure a target `test` that compiles and runs unit tests;
    3. Backup task:
        1. Implement a `backupSrc` target using the `<copy>` task to copy all sources into a `backup/` folder;
    4. Zip task:
        1. Implement a `archive` target that compresses the backup folder using the `<zip>` task;
        2. Ensure the ZIP archive is placed in the `dist/` folder for easy distribution.
4. Testing and validation:
    1. Run all Ant targets in sequence (`clean`, `compile`, `test`, `build`, `runServer`, `backupSrc`, `archive`) to ensure correct functionality;
    2. Compare the behavior of the Ant build with the original Gradle build to confirm equivalence;
    3. Verify that backups and zip files are generated correctly;
    4. Test multiple client connections to validate the multithreaded chat server.

Okay, we have our plan. Time to implement!

### Implementation

In this implementation we are assuming that we already have a good grasp on how the chat application works because of our Gradle implementation in [Chapter 1](#implementing-new-functionalities-on-a-gradle-build).

#### Step 1: _Create local branches in Git and push them to a remote repo_

This step is pretty self-explanatory, and it's in every way similar to what we did before (apply it to part2, of course!). We recommend you to consult the [corresponding step in the part 1 of this assignment](#step-1-_create-local-branches-and-push-them-to-remote_).

#### Step 2: _Convert the Gradle build into an Ant build_

##### Translating the build.gradle into a build.xml file

Since we did an extensive pom.xml analysis in [Chapter 2](#converting-a-spring-boot-application-from-maven-to-gradle), the current task will be in every way similar, with the exception that we will need to translate a build.gradle file.

Thus, we won't enter in extensive analysis details of the build.gradle file like we did before, and instead we will just gather all the key features that we need to implement in our new Ant build:

| Category                              | Values                                                                                        |
|---------------------------------------|-----------------------------------------------------------------------------------------------|
| Java Version                          | 17                                                                                            |
| Main Class                            | `basic_demo.App`                                                                              |
| Custom Task                           | `runClient`                                                                                   |
| Dependencies (To download into libs/) | - log4j-api-2.11.2.jar<br>- log4j-core-2.11.2.jar<br>- junit-jupiter-5.10.0.jar (for testing) |
| Source Directories                    | - `src/main/java`<br>- `src/test/java`                                                        |
| Output Directories                    | - `build/classes` (compiled classes)<br>- `build/jar` (jar output)                            |

Besides this, we also know that Gradle comes with very handy tasks via the `application` plugin, such as `clean`, `compile`, `test` and `build`. We will also recreate these tasks in our Ant build.

##### build.xml

Good! Let's start to populate our build.xml file, section by section.

___

###### Project definition

```xml
<project name="antIvy_basic_demo" default="build" basedir=".">
```

This section defines the project's name, default target (when we run `ant`on our terminal, it will execute the build task), and that all paths and targets are relative to the base directory.

___

###### Properties

```xml
<property name="src.main" value="src/main/java"/>
<property name="src.test" value="src/test/java"/>
<property name="lib.dir" value="lib"/>
<property name="build.dir" value="build"/>
<property name="dist.dir" value="dist"/>
<property name="jar.name" value="antIvy_basic_demo.jar"/>
```

This section defines reusable constants (like variables) for our directories and jar file name. So we know that, for instance, ${src.main} will expand to src/main/java.

___

###### init Task

```xml
<target name="init">
    <mkdir dir="${src.main}"/>
    <mkdir dir="${src.test}"/>
    <mkdir dir="${lib.dir}"/>
    <mkdir dir="${build.dir}"/>
    <mkdir dir="${dist.dir}"/>
    <echo message="Project directories created!"/>
</target>
```

This is a task mimicking the folder creation section of the `gradle init` task and it's conventional fil structure. It creates the folder structure required by the project.

It will also ensure, though depending tasks, that src, lib, build, and dist directories exist before compilation.

___

###### clean Task

```xml
<target name="clean">
    <delete dir="${build.dir}"/>
    <delete dir="${dist.dir}"/>
    <echo message="Cleaned build and dist directories"/>
    <mkdir dir="${build.dir}"/>
    <mkdir dir="${dist.dir}"/>
</target>
```

this task deletes previous build artifacts (build/ and dist/) to ensure a fresh build and then recreates the directories for a clean environment, preventing leftover files from previous builds.

___

###### compile Task

```xml
<target name="compile" depends="init">
    <javac srcdir="${src.main}" destdir="${build.dir}" includeantruntime="true">
        <classpath>
            <fileset dir="${lib.dir}" includes="**/*.jar"/>
        </classpath>
    </javac>
    <echo message="Main compilation finished"/>
</target>
```

This task depends on init, to ensure that every needed directory exists before compiling. Then it compiles the .java source files from src/main/java to build/.

It also has a classpath task that includes all the jars in lib/ for dependencies.

___

###### compileTest and test Tasks

```xml
<target name="compileTest" depends="compile">
    <mkdir dir="${build.dir}/test"/>
    <javac srcdir="${src.test}" destdir="${build.dir}/test" includeantruntime="false">
        <classpath>
            <pathelement path="${build.dir}"/>
            <fileset dir="${lib.dir}" includes="**/*.jar"/>
        </classpath>
    </javac>
    <echo message="Test compilation finished"/>
</target>

<target name="test" depends="compileTest">
    <java classname="org.junit.platform.console.ConsoleLauncher" fork="true">
        <classpath>
            <pathelement path="${build.dir}"/>
            <pathelement path="${build.dir}/test"/>
            <fileset dir="${lib.dir}" includes="**/*.jar"/>
        </classpath>
        <arg value="--scan-classpath"/>
        <arg value="${build.dir}/test"/>
        <arg value="--details=tree"/>
    </java>
</target>
```

The test task, that depends on the compileTest task, will depend on the main compilation and then compile test sources from src/test/java into build/test, including compiled main classes and jars in the classpath.

Afterwards, it will run JUnit 5 tests using the ConsoleLauncher, scan build/test for test classes and produce test outputs.

___

###### jar Task

```xml
<target name="jar" depends="test">
    <mkdir dir="${dist.dir}"/>
    <jar destfile="${dist.dir}/${jar.name}" basedir="${build.dir}">
        <manifest>
            <attribute name="Main-Class" value="basic_demo.App"/>
        </manifest>
    </jar>
    <echo message="Jar created at ${dist.dir}/${jar.name}"/>
</target>
```

This task, that depends on the test class (and by consequence, to a lot of other tasks), packages the compiled classes into a .jar and sets the main class so it can be executed via `java -jar`.

___

###### build Task

```xml
<target name="build" depends="jar">
    <echo message="Full build completed."/>
</target>
```

This is an "orchestrator" task, in the sense that it does not perform any action in itself but, by depending on all the others, will execute the full build in the order that we established.

___

###### runClient Task

```xml
<target name="runClient" depends="compile">
    <java classname="basic_demo.ChatClientApp" fork="true">
        <classpath>
            <pathelement path="${build.dir}"/>
            <fileset dir="${lib.dir}" includes="**/*.jar"/>
        </classpath>
        <arg value="127.0.0.1"/>
        <arg value="59001"/>
    </java>
</target>
```

This is one of the custom tasks that was present on our Gradle build. It runs a compiled Java client app (so it depends on the `compile` task to start a chat client), connecting to localhost on port 59001.

___

##### Managing dependencies

To ensure our build works, we need to make have all the dependencies available in our project!

All the classpaths were previously defined, so now we need to do is to go to Maven Central and download our needed dependencies.

For that, we need to source the [junit-platform-console-standalone-1.10.0.jar](https://mvnrepository.com/artifact/org.junit.platform/junit-platform-console-standalone/1.10.0), [log4j-api-2.20.0.jar](https://mvnrepository.com/artifact/org.apache.logging.log4j/log4j-api/2.20.0) and [log4j-core-2.20.0.jar](https://mvnrepository.com/artifact/org.apache.logging.log4j/log4j-core/2.20.0) and then put them in our project's libs/ directory.

##### Testing build.xml and set up files

This is our build.xml file at this point:

```xml
<project name="antIvy_basic_demo" default="build" basedir=".">

    <!-- ==== Properties ==== -->
    <property name="src.main" value="src/main/java"/>
    <property name="src.test" value="src/test/java"/>
    <property name="lib.dir" value="lib"/>
    <property name="build.dir" value="build"/>
    <property name="dist.dir" value="dist"/>
    <property name="jar.name" value="antIvy_basic_demo.jar"/>

    <!-- ==== Initialize project directories ==== -->
    <target name="init">
        <mkdir dir="${src.main}"/>
        <mkdir dir="${src.test}"/>
        <mkdir dir="${lib.dir}"/>
        <mkdir dir="${build.dir}"/>
        <mkdir dir="${dist.dir}"/>
        <echo message="Project directories created!"/>
    </target>

    <!-- ==== Clean build and dist directories ==== -->
    <target name="clean">
        <delete dir="${build.dir}"/>
        <delete dir="${dist.dir}"/>
        <echo message="Cleaned build and dist directories"/>
        <mkdir dir="${build.dir}"/>
        <mkdir dir="${dist.dir}"/>
       </target>

    <!-- ==== Compile main sources ==== -->
    <target name="compile" depends="init">
        <javac srcdir="${src.main}" destdir="${build.dir}" includeantruntime="true">
            <classpath>
                <fileset dir="${lib.dir}" includes="**/*.jar"/>
            </classpath>
        </javac>
        <echo message="Main compilation finished"/>
    </target>

    <!-- ==== Compile tests ==== -->
    <target name="compileTest" depends="compile">
        <mkdir dir="${build.dir}/test"/>
        <javac srcdir="${src.test}" destdir="${build.dir}/test" includeantruntime="false">
            <classpath>
                <pathelement path="${build.dir}"/>
                <fileset dir="${lib.dir}" includes="**/*.jar"/>
            </classpath>
        </javac>
        <echo message="Test compilation finished"/>
    </target>

    <!-- ==== Runs JUnit 5 tests ==== -->
    <target name="test" depends="compileTest">
        <echo message="Running JUnit 5 tests..." />

        <java classname="org.junit.platform.console.ConsoleLauncher" fork="true">
            <classpath>
                <pathelement path="${build.dir}"/>
                <pathelement path="${build.dir}/test"/>
                <fileset dir="${lib.dir}" includes="**/*.jar"/>
            </classpath>

            <!-- Tells ConsoleLauncher to search for tests -->
            <arg value="--scan-classpath"/>
            <arg value="${build.dir}/test"/>

            <!-- Nicer output -->
            <arg value="--details=tree"/>
        </java>
    </target>

    <!-- ==== Create jar ==== -->
    <target name="jar" depends="test">
        <mkdir dir="${dist.dir}"/>
        <jar destfile="${dist.dir}/${jar.name}" basedir="${build.dir}">
            <manifest>
                <!-- Choice of main class -->
                <attribute name="Main-Class" value="basic_demo.App"/>
            </manifest>
        </jar>
        <echo message="Jar created at ${dist.dir}/${jar.name}"/>
    </target>

    <!-- ==== Full Build ==== -->
    <target name="build" depends="jar">
        <echo message="Full build completed."/>
    </target>

    <!-- ==== Run Chat Client (fixed localhost:59001) ==== -->
    <target name="runClient" depends="compile">
        <java classname="basic_demo.ChatClientApp" fork="true">
            <classpath>
                <!-- compiled classes root -->
                <pathelement path="${build.dir}"/>
                <!-- all jars in lib/ -->
                <fileset dir="${lib.dir}" includes="**/*.jar"/>
            </classpath>
            <!-- fixed arguments -->
            <arg value="127.0.0.1"/>
            <arg value="59001"/>
        </java>
    </target>
    
</project>
```

Now, let's do the following to finish our set up:

- execute `ant init`. Now, we have our folder structure generated;
- add the .java files from the original Gradle project to our src/main/java folder;
- add the downloaded dependencies to our libs/ folder.

Okay, our project *should* work by now, but, as always, the proof is in the pudding. Let's test!

Let's first try a full build! for that we can run `ant build`, or simply `ant`(since we defined `build` as our standard task):

```
vitorbarros@Mac antivy_basic_demo % ant build
Buildfile: /Users/vitorbarros/switchdev/devopsCA/devops2526-1251995-1252009/CA2/CA2-part1/antivy_basic_demo/build.xml

init:
     [echo] Project directories created!

compile:
    [javac] Compiling 5 source files to /Users/vitorbarros/switchdev/devopsCA/devops2526-1251995-1252009/CA2/CA2-part1/antivy_basic_demo/build
    [javac] Note: Annotation processing is enabled because one or more processors were found
    [javac]   on the class path. A future release of javac may disable annotation processing
    [javac]   unless at least one processor is specified by name (-processor), or a search
    [javac]   path is specified (--processor-path, --processor-module-path), or annotation
    [javac]   processing is enabled explicitly (-proc:only, -proc:full).
    [javac]   Use -Xlint:-options to suppress this message.
    [javac]   Use -proc:none to disable annotation processing.
     [echo] Main compilation finished

compileTest:
    [mkdir] Created dir: /Users/vitorbarros/switchdev/devopsCA/devops2526-1251995-1252009/CA2/CA2-part1/antivy_basic_demo/build/test
    [javac] Compiling 0 source files to /Users/vitorbarros/switchdev/devopsCA/devops2526-1251995-1252009/CA2/CA2-part1/antivy_basic_demo/build/test
     [echo] Test compilation finished

test:
     [echo] Running JUnit 5 tests...
     [java] 
     [java] Thanks for using JUnit! Support its development at https://junit.org/sponsoring
     [java] 
     [java] ╷
     [java] ├─ JUnit Jupiter ✔
     [java] ├─ JUnit Vintage ✔
     [java] └─ JUnit Platform Suite ✔
     [java] 
     [java] Test run finished after 10 ms
     [java] [         0 containers found      ]
     [java] [         0 containers skipped    ]
     [java] [         0 containers started    ]
     [java] [         0 containers aborted    ]
     [java] [         0 containers successful ]
     [java] [         0 containers failed     ]
     [java] [         0 tests found           ]
     [java] [         0 tests skipped         ]
     [java] [         0 tests started         ]
     [java] [         0 tests aborted         ]
     [java] [         0 tests successful      ]
     [java] [         0 tests failed          ]
     [java] 
     [java] WARNING: Delegated to the 'execute' command.
     [java]          This behaviour has been deprecated and will be removed in a future release.
     [java]          Please use the 'execute' command directly.

jar:
      [jar] Building jar: /Users/vitorbarros/switchdev/devopsCA/devops2526-1251995-1252009/CA2/CA2-part1/antivy_basic_demo/dist/antIvy_basic_demo.jar
     [echo] Jar created at dist/antIvy_basic_demo.jar

build:
     [echo] Full build completed.

BUILD SUCCESSFUL
Total time: 0 seconds
```

Great! Our build task works! The src and test files are compiled, and a .jar artifact is created!

Now, let's test the `runClient` task:

```
vitorbarros@Mac antivy_basic_demo % ant runClient
Buildfile: /Users/vitorbarros/switchdev/devopsCA/devops2526-1251995-1252009/CA2/CA2-part1/antivy_basic_demo/build.xml

init:
     [echo] Project directories created!

compile:
    [javac] Compiling 5 source files to /Users/vitorbarros/switchdev/devopsCA/devops2526-1251995-1252009/CA2/CA2-part1/antivy_basic_demo/build
    [javac] Note: Annotation processing is enabled because one or more processors were found
    [javac]   on the class path. A future release of javac may disable annotation processing
    [javac]   unless at least one processor is specified by name (-processor), or a search
    [javac]   path is specified (--processor-path, --processor-module-path), or annotation
    [javac]   processing is enabled explicitly (-proc:only, -proc:full).
    [javac]   Use -Xlint:-options to suppress this message.
    [javac]   Use -proc:none to disable annotation processing.
     [echo] Main compilation finished

runClient:
     [java] java.net.ConnectException: Connection refused
     [java]     at java.base/sun.nio.ch.Net.connect0(Native Method)
     [java]     at java.base/sun.nio.ch.Net.connect(Net.java:589)
     [java]     at java.base/sun.nio.ch.Net.connect(Net.java:578)
     [java]     at java.base/sun.nio.ch.NioSocketImpl.connect(NioSocketImpl.java:583)
     [java]     at java.base/java.net.SocksSocketImpl.connect(SocksSocketImpl.java:327)
     [java]     at java.base/java.net.Socket.connect(Socket.java:751)
     [java]     at java.base/java.net.Socket.connect(Socket.java:686)
     [java]     at java.base/java.net.Socket.<init>(Socket.java:555)
     [java]     at java.base/java.net.Socket.<init>(Socket.java:324)
     [java]     at basic_demo.ChatClient.run(Unknown Source)
     [java]     at java.base/java.lang.Thread.run(Thread.java:1583)

BUILD SUCCESSFUL
Total time: 4 seconds
```

It also works! It didn't materialize in anything because we don't have a server running, but we can attest that the build of this task was successful.

Awesome! We successfully translated this Gradle build to Ant. Let's add the other requested functionalities now!

#### Step 3: _Add a new runServer Ant task to execute the chat server_

We now need to add a task that sets up a running chat server on port 89001.

This task is in every way similar to the runClient task, but we just need to switch the class to be executed and provide only the port as an argument:

```xml
<target name="runServer" depends="compile">
<java classname="basic_demo.ChatServerApp" fork="true">
    <classpath>
        <!-- compiled classes root -->
        <pathelement path="${build.dir}"/>
        <!-- all jars in lib/ -->
        <fileset dir="${lib.dir}" includes="**/*.jar"/>
    </classpath>
    <!-- fixed arguments -->
    <arg value="59001"/>
</java>
</target>
```

This task compiles the project (if needed) and then runs the basic_demo.ChatServerApp class with the project’s classpath, starting the server on port 59001.

#### Step 4: _Add a unit test and update the Ant build_

For this step we are requested to implement a unit test and update the ant build.

In the process of recreating a full Gradle build we already implemented our JUnit 5 dependencies and a `compileTest` and `test` tasks!

So, the last thing to do is to add a unit test to one of our classes and make sure that our `test` task succeeds!

To prove that our tasks work, and in similar fashion to Chapter 1 of this assignment, we decided to create a test to our App class that always passes. So, we created a simple sum test that ensures that we always have a valid return:

```java
package basic_demo;

import org.junit.jupiter.api.Test;
import static org.junit.jupiter.api.Assertions.*;

class AppTest {

    @Test
    void testSoma() {
        int a = 20;
        int b = 20;
        int c = a + b;

        assertEquals(40, c);
    }
}
```
Looks good! Lets run the `ant test` task and see our output:

```bash
Buildfile: /Users/vitorbarros/switchdev/devopsCA/devops2526-1251995-1252009/CA2/CA2-part1/antivy_basic_demo/build.xml

init:
     [echo] Project directories created!

compile:
    [javac] Compiling 5 source files to /Users/vitorbarros/switchdev/devopsCA/devops2526-1251995-1252009/CA2/CA2-part1/antivy_basic_demo/build
    [javac] Note: Annotation processing is enabled because one or more processors were found
    [javac]   on the class path. A future release of javac may disable annotation processing
    [javac]   unless at least one processor is specified by name (-processor), or a search
    [javac]   path is specified (--processor-path, --processor-module-path), or annotation
    [javac]   processing is enabled explicitly (-proc:only, -proc:full).
    [javac]   Use -Xlint:-options to suppress this message.
    [javac]   Use -proc:none to disable annotation processing.
     [echo] Main compilation finished

compileTest:
    [mkdir] Created dir: /Users/vitorbarros/switchdev/devopsCA/devops2526-1251995-1252009/CA2/CA2-part1/antivy_basic_demo/build/test
    [javac] Compiling 1 source file to /Users/vitorbarros/switchdev/devopsCA/devops2526-1251995-1252009/CA2/CA2-part1/antivy_basic_demo/build/test
    [javac] Note: Annotation processing is enabled because one or more processors were found
    [javac]   on the class path. A future release of javac may disable annotation processing
    [javac]   unless at least one processor is specified by name (-processor), or a search
    [javac]   path is specified (--processor-path, --processor-module-path), or annotation
    [javac]   processing is enabled explicitly (-proc:only, -proc:full).
    [javac]   Use -Xlint:-options to suppress this message.
    [javac]   Use -proc:none to disable annotation processing.
     [echo] Test compilation finished

test:
     [echo] Running JUnit 5 tests...
     [java] 
     [java] Thanks for using JUnit! Support its development at https://junit.org/sponsoring
     [java] 
     [java] ╷
     [java] ├─ JUnit Jupiter ✔
     [java] │  └─ AppTest ✔
     [java] │     └─ testSoma() ✔
     [java] ├─ JUnit Vintage ✔
     [java] └─ JUnit Platform Suite ✔
     [java] 
     [java] Test run finished after 33 ms
     [java] [         4 containers found      ]
     [java] [         0 containers skipped    ]
     [java] [         4 containers started    ]
     [java] [         0 containers aborted    ]
     [java] [         4 containers successful ]
     [java] [         0 containers failed     ]
     [java] [         1 tests found           ]
     [java] [         0 tests skipped         ]
     [java] [         1 tests started         ]
     [java] [         0 tests aborted         ]
     [java] [         1 tests successful      ]
     [java] [         0 tests failed          ]
     [java] 
     [java] 
     [java] WARNING: Delegated to the 'execute' command.
     [java]          This behaviour has been deprecated and will be removed in a future release.
     [java]          Please use the 'execute' command directly.

BUILD SUCCESSFUL
Total time: 0 seconds
```
Cool! The `test` task ran the init task (to ensure the correct folder strucuture), then compiled both the src and test classes and then ran the JUnit 5 tests successfully!

#### Step 5: _Add a new task to back up the source files of the app_

Okay, let's move forward and create a task that backs up the src directory to a new folder called backup. We will need to use the <copy> task for this implementation:

```xml
<!-- ==== Backup src directory ==== -->
<target name="backupSrc" description="Copies the contents from src to a new folder">
    <!-- doFirst equivalent -->
    <echo message="Backing up src"/>

    <!-- Copy 'src' to 'backup' -->
    <copy todir="backup">
        <fileset dir="src"/>
    </copy>

    <!-- doLast equivalent -->
    <echo message="Backup complete! :)"/>
</target>
```

So, we created a `backupSrc` task that delivers a message "Backing up src" before starting the process, copies the contents from src to the backup directory and finishes by delivering a "Backup complete! :)" message.

Let's run `ant backupSrc`:

```bash
Buildfile: /Users/vitorbarros/switchdev/devopsCA/devops2526-1251995-1252009/CA2/CA2-part1/antivy_basic_demo/build.xml

backupSrc:
     [echo] Backing up src
     [copy] Copying 6 files to /Users/vitorbarros/switchdev/devopsCA/devops2526-1251995-1252009/CA2/CA2-part1/antivy_basic_demo/backup
     [echo] Backup complete! :)
     
BUILD SUCCESSFUL
Total time: 0 seconds
```

Cool, now we have a backup directory with the contents of our src directory!

Moving on to...

#### Step 6: _Add a new task to create a Zip archive of the backup of the app_

THe last task to implement is an `archive` task, that depends on the `backupSrc` task, that compresses the backup folder into a Zip archive. We will need to use a <zip> task inside our target, and we will be placing our archive on a archive/ folder. For that we implemented:

```xml
<!-- ==== Zip backup directory ==== -->
<target name="archive" description="Backups archive to a Zip file" depends="backupSrc">
    <!-- doFirst equivalent -->
    <echo message="Archiving..."/>

    <!-- Generate a timestamp -->
    <tstamp>
        <format property="timestamp" pattern="yyyyMMdd_HHmmss"/>
    </tstamp>

    <!-- Destination Directory -->
    <property name="archive.dir" value="archive"/>
    <mkdir dir="${archive.dir}" />

    <!-- Zips the archive -->
    <zip destfile="${archive.dir}/backup_${timestamp}.zip">
        <fileset dir="backup"/>
    </zip>

    <!-- doLast equivalent -->
    <echo message="Archiving completed! :)"/>
</target>
```

In summary: 

- we created an task named `archive` that depends on the task `backupSrc` (because we need something to archive!);
- afterwards we decided to spice up this task by generating a timestamp to be inserted in our generated Zip file;
- we set a property called "archive.dir" with the value "dist" and a <mkdir> task to create our destination in case it does not exist;
- We zipped the backup folder with a <zip> task;
- And we printed status messages on the beggining and end of the task.

Let's run `ant archive`:

```bash
Buildfile: /Users/vitorbarros/switchdev/devopsCA/devops2526-1251995-1252009/CA2/CA2-part1/antivy_basic_demo/build.xml

backupSrc:
     [echo] Backing up src
     [copy] Copying 6 files to /Users/vitorbarros/switchdev/devopsCA/devops2526-1251995-1252009/CA2/CA2-part1/antivy_basic_demo/backup
     [echo] Backup complete! :)

archive:
     [echo] Archiving...
      [zip] Building zip: /Users/vitorbarros/switchdev/devopsCA/devops2526-1251995-1252009/CA2/CA2-part1/antivy_basic_demo/archive/backup_20251207_214929.zip
     [echo] Archiving completed! :)

BUILD SUCCESSFUL
Total time: 0 seconds
```

Nice! it firstly executed the `backupSrc` task and then the `archive` task, creating a brand new `backup_20251207_214929.zip` inside our archive/ folder!

### Last Considerations

In contrast to Gradle's last considerations regarding the guarantee of the correct Gradle wrapper and JDK toolchain versions without requiring manual installation, Ant has nothing as automatic or standardized.

There is no "Ant wrapper", which means that each developer an CI needs to install Ant manually and manage carefully the versions they are working on.

However, it's possible to generate scripts that will download an appropriate version of Ant, but that is **not** a built-in Ant functionality.

### Summary of part 1 of CA2 - Ant

All done! With this Ant tutorial we learned:

- How to translate a Gradle-based Java project into an Ant build using `build.xml`.
- How to structure an Ant project with folders like `src/`, `build/`, `dist/`, `lib/`, and `backup/`.
- How to create core Ant tasks (targets) such as `init`, `clean`, `compile`, `test`, `runClient`, `runServer`, `backupSrc`, and `archive`.
- How to use built-in Ant tasks like `<javac>`, `<java>`, `<copy>`, `<mkdir>`, `<delete>`, and `<zip>` to automate the build, testing, running, and archiving of the app.
- That Ant does **not** provide a Wrapper or JDK Toolchain, so Java and Ant versions must be managed manually by the developer or environment.

___

## Converting a Spring Boot application from Maven to Ant (with Ivy)

In this second part of the alternative build tool, we will migrate a working Spring Boot application from Gradle to Apache Ant, but this time we will be also using Apache Ivy. Since Ant does not include built-in dependency management, it will not be able to automatically fetch the libraries the project needs. To solve this, we will integrate Ivy, which will handle dependency resolution for Ant. With Ivy managing our external libraries, Ant will be fully capable of building and running the Spring Boot application just as Gradle did.

But for that, we will need to perform one extra step that will be similar to what we did on the part 1 of this alternative build tool assignment.In order to create the required tasks for an Ant project,we will need to translate our Maven build into an Ant build.

___ 

### Analysis of the problem

Similarly to part 2 with Gradle, the task focuses on migrating an existing Spring Boot application that was built with Maven. So, before everything, we will need to create an Ant project that will correspond in functionality to the Maven one.

In summary, this part of the assignment requires us to:
- Recreate the Maven-based build of Building REST services with Spring using Ant;
- Ensure functional equivalence between the Maven and Ant builds;
- Extend the Ant build by implementing the requested custom tasks.

By the end of the implementation we should have:
- A fully functional and equivalent Ant build to the original Maven build;
- New functionalities:
- A deployToDev task that moves the main app artifact, external dependencies and .properties files into a new directory;
- A runFromDistribution task that executes the app based on the operating system using the appropriate generated distribution scripts;
- A ZipJavadoc task that generates and packages the project's documentation.

Before advancing to the design of the solution, we recommend revisit the explanation of Spring Boot and REST Service in [analysis of the problem](#analysis-of-the-problem-2) in chapter 1 part2.

___

### Design of the solution

Let’s break down the requested task and our workflow into smaller parts, focusing on how to initialize, translate, configure and expand the functionalities of our newly created Ant project.

> At this point we will assume that every new part of this class assignment will be managed in Git with its own branch, and we won't cover extended information about Git management.


For ease of implementation, we decided to divide the development of this assignment into several steps, and we will use branches to organize our work efficiently:

1. Initializing the Ant project:
   1. Create a local branch and folder named `CA2-part2-alt` and push them to the remote repo;
   2. Create the `build.xml` file in the root of the project;
   3. Configure standard properties in `build.xml`, such as `src.dir`, `build.dir`, `lib.dir` and `dist.dir`.
   4. Configure Apache Ivy, create `ivysettings.xml`, `ivy.xml`, and configure `build.xml`;
   5. Reproduce the project folder structure of the Maven project (`src/main/java`, `src/test/java`, `lib`, `build`, etc.);
   6. Create a custom `init` task that mimics `gradle init` directory creation part and creates a Gradle-like folder structure.
2. Translating Maven build to Ant build:
    1. Define targets in `build.xml` corresponding to Gradle tasks:
       1. `clean`: delete compiled classes and build outputs;
       2. `test`: execute unit tests;
       3. `build`: compiles `.class` src and test files, runs tests and creates the main `.jar` artifact;
    2. Configure the classpath for compilation, testing, and runtime to include all dependencies retrieved by Ivy.
3. Implementing custom Ant tasks:
   1. `deployToDev`
      1. Implement a `Delete` task to clear the target deployment directory; 
      2. Implement a `Copy` task to copy the compiled app artifact to the deployment/dev/; 
      3. Implement a Copy task toCopy only the runtime dependencies to deployment/dev/lib 
      4. Generate a configuration file (application.properties) to alter the persistence of the database; 
      5. Alter the code in the `LoadDatabase class to avoid duplicate values with the reboot of the database; 
      6. Implement a `Copy` task to copy the configuration files (*.properties) to the deployment folder, using a ReplaceTokens filter to inject properties like the current build timestamp or project version; 
      7. Test the success of the deployToDev task.
   2. `runFromDistribution`
      1. Implement a runFromDistribution task that depends on the installDist task and that determines the OS and runs the generated distribution script (bin/app for Linux/macOS or bin/app.bat for Windows).
   3. `ZipJavadoc`
      1. Implement a `ZipJavadoc` task that depends on the `javadoc` task and that generates the application documentation and packages it into a ZIP file to deployment.

___

### Implementation

#### Step 1: _Create local branches in Git and push them to a remote repo_
*This issue was allocated to Vítor Hugo Barros*

This step is pretty self-explanatory, and it's in every way similar to what we did before (apply it to part2, of course!). We recommend you to consult the [corresponding step in the part 1 of this assignment](#step-1-_create-local-branches-and-push-them-to-remote_).
___

#### Step 2: _Convert the Maven build into a Ant + Ivy build_

*This issue was allocated to Vítor Hugo Barros*

As mentioned, in this first part we will be focusing on setting up the build.xml file and Ivy:
- We'll create build.xml;
- Generate our directories structure;
- Configure Apache Ivy: create `ivysettings.xml`, `ivy.xml` and `build.xml`;
- Last, but really not least, test the Spring Boot app.

##### Translating the pom.xml into a build.xml file

*This issue was allocated to Vítor Hugo Barros*

Since we already carried out a detailed analysis of Ant’s `build.xml` structure in [Chapter 3](#step-2-convert-the-gradle-build-into-an-ant-build), we recommend revisiting that section.

Rather than repeating the same explanations, you can directly reuse the equivalent parts from the previous `build.xml`.
The following sections can be copied as they are:
- properties; 
- init Task; clean Task; 
- compile Task; 
- compileTest and test Tasks; 
- jar Task; 
- build Task.

Below, we will focus only on the parts that differ from the earlier build and require changes specific to this project.
###### Project definition

```xml
<project name="building_REST_services_with_spring" default="run" basedir=".">
```
This section defines the project's name, default target, and that all paths and targets are relative to the base directory.

___
###### Spring Boot Application

Although we cannot run the Spring Boot application yet, since dependency management will only work after Ivy is fully configured, we can already translate the execution logic into Ant.

By setting up the task that runs the application now, we’re essentially laying the groundwork for the rest of the build process. Once Ivy is configured and all the necessary JAR files are downloaded, this task will be ready to work straight away, with no extra changes needed.

```xml
<target name="run" depends="test">
    <echo message="Running Spring Boot application..." />
    <java classname="payroll.PayrollApplication" fork="true">
        <classpath>
            <pathelement path="${build.dir}"/>
            <fileset dir="${lib.dir}" includes="**/*.jar"/>
        </classpath>
    </java>
</target>
```
This section defines the task that launches the Spring Boot app:
- depends on `test`, meaning that the application will only run after all tests have been executed and successful;
- prints the startup message "Running Spring Boot application...";
- `<java>` runs the main Spring Boot class (payroll.PayrollApplication) in a separate JVM (fork="true").
- `<classpath>` provides everything required for the application to run: the compiled classes from `${build.dir}` and all dependency JARs located in `${lib.dir}`.

___
This is our build.xml file at the current moment:

```xml
<project name="building_REST_services_with_spring" default="run" basedir=".">

    <!-- ==== Properties ==== -->
    <property name="src.main" value="src/main/java"/>
    <property name="src.test" value="src/test/java"/>
    <property name="lib.dir" value="lib"/>
    <property name="build.dir" value="build"/>
    <property name="dist.dir" value="dist"/>
    <property name="jar.name" value="building_REST_services_with_spring.jar"/>

    <!-- ==== Initialize project directories ==== -->
    <target name="init">
        <mkdir dir="${src.main}"/>
        <mkdir dir="${src.test}"/>
        <mkdir dir="${lib.dir}"/>
        <mkdir dir="${build.dir}"/>
        <mkdir dir="${dist.dir}"/>
        <echo message="Project directories created!"/>
    </target>

    <!-- ==== Clean build and dist directories ==== -->
    <target name="clean">
        <delete dir="${build.dir}"/>
        <delete dir="${dist.dir}"/>
        <echo message="Cleaned build and dist directories"/>
        <mkdir dir="${build.dir}"/>
        <mkdir dir="${dist.dir}"/>
    </target>

    <!-- ==== Compile main sources ==== -->
    <target name="compile" depends="init">
        <javac srcdir="${src.main}" destdir="${build.dir}" includeantruntime="true">
            <classpath>
                <fileset dir="${lib.dir}" includes="**/*.jar"/>
            </classpath>
            <!-- Preserve parameter names -->
            <compilerarg value="-parameters"/>
        </javac>
        <echo message="Main compilation finished"/>
    </target>

    <!-- ==== Compile tests ==== -->
    <target name="compileTest" depends="compile">
        <mkdir dir="${build.dir}/test"/>
        <javac srcdir="${src.test}" destdir="${build.dir}/test" includeantruntime="false">
            <classpath>
                <pathelement path="${build.dir}"/>
                <fileset dir="${lib.dir}" includes="**/*.jar"/>
            </classpath>
        </javac>
        <echo message="Test compilation finished"/>
    </target>

    <!-- ==== Runs JUnit 5 tests ==== -->
    <target name="test" depends="compileTest">
        <echo message="Running JUnit 5 tests..." />

        <java classname="org.junit.platform.console.ConsoleLauncher" fork="true">
            <classpath>
                <pathelement path="${build.dir}"/>
                <pathelement path="${build.dir}/test"/>
                <fileset dir="${lib.dir}" includes="**/*.jar"/>
            </classpath>

            <!-- Tells ConsoleLauncher to search for tests -->
            <arg value="--scan-classpath"/>
            <arg value="${build.dir}/test"/>

            <!-- Nicer output -->
            <arg value="--details=tree"/>
        </java>
    </target>

    <!-- ==== Create jar ==== -->
    <target name="jar" depends="test">
        <mkdir dir="${dist.dir}"/>
        <jar destfile="${dist.dir}/${jar.name}" basedir="${build.dir}">
            <manifest>
                <!-- Choice of main class -->
                <attribute name="Main-Class" value="payroll.PayrollApplication"/>
            </manifest>
        </jar>
        <echo message="Jar created at ${dist.dir}/${jar.name}"/>
    </target>

    <!-- ==== Full Build ==== -->
    <target name="build" depends="jar">
        <echo message="Full build completed."/>
    </target>

    <!-- ==== Runs the Spring Boot Application ==== -->
    <target name="run" depends="test">
        <echo message="Running Spring Boot application..." />
        <java classname="payroll.PayrollApplication" fork="true">
            <classpath>
                <pathelement path="${build.dir}"/>
                <fileset dir="${lib.dir}" includes="**/*.jar"/>
            </classpath>
        </java>
    </target>
</project>
```

Now, to finish our `build.xml` set up, we need to do the following:
- execute ant init. Now, we have our folder structure generated;
- add the `.java` files from the original maven project to our `src/main/java folder`;

The file tree of that resulting project should look similar to this:
```
my-project/
├── build.xml                  # Main Ant build file
├── ivy.xml                    # Ivy module descriptor (declares dependencies)
├── ivysettings.xml            # Ivy settings (resolvers, cache, etc.)
├── src/
│   ├── main/
│   │   └── java/              # Java source code
│   └── test/
│       └── java/              # Test source code
├── lib/                       # Manually added libraries (optional, if ivy is not set up)
├── build/                     # Output directory for compiled classes, jars, etc.
│   ├── classes/               # Compiled classes
│   ├── test-classes/          # Compiled test classes
│   └── jars/                  # Generated jars
└── reports/                   # Reports (test reports, coverage, etc.)
```
___
##### Managing dependencies

Our application will not be running without dependencies, and there are quite a few for this particular app. Luckily we have Ivy to help us with that! Let's firstly setup our Ivy files and then proceed to load Ivy in our build.xml.

###### ivysettings.xml

Let's start with `ivysettings.xml`. It defines from where Ivy should retrieve all the dependencies needed for our project:
```xml
<ivysettings>
    <settings defaultResolver="central"/>

    <resolvers>
        <ibiblio name="central" m2compatible="true"/>
    </resolvers>
</ivysettings>
```
Here, Ivy is configured to use Maven Central as the default and only repository for resolving all project dependencies. 

###### ivy.xml:
This file lists all the dependencies required by our project. Ivy will use this file together with `ivysettings.xml` to download the correct libraries from Maven Central:
```xml
<ivy-module version="2.0">
    <info organisation="building_REST_services_with_spring" module="demo-app"/>

    <dependencies>
        <!-- Spring Boot starters -->
        <dependency org="org.springframework.boot"
                    name="spring-boot-starter-web"
                    rev="latest.release"/>

        <dependency org="org.springframework.boot"
                    name="spring-boot-starter-data-jpa"
                    rev="latest.release"/>

        <dependency org="org.springframework.boot"
                    name="spring-boot-starter-hateoas"
                    rev="latest.release"/>

        <!-- Database -->
        <dependency org="com.h2database"
                    name="h2"
                    rev="latest.release"/>

        <!-- JUnit platform standalone (test runner) -->
        <dependency org="org.junit.platform"
                    name="junit-platform-console-standalone"
                    rev="1.10.0" />

        <!-- JUnit Jupiter API + Engine -->
        <dependency org="org.junit.jupiter"
                    name="junit-jupiter-api"
                    rev="5.10.0" />

        <dependency org="org.junit.jupiter"
                    name="junit-jupiter-engine"
                    rev="5.10.0" />

    </dependencies>
</ivy-module>
```
This code identifies the project dependencies and lists every library Ivy must download, which are Spring Boot starters, the H2 database, and the full JUnit platform for testing.
Each `<dependency>` entry specifies:
- `org` the group Id;
- `name` the artifact Id;
- `rev` the version, can be the latest.release or a specific one.

We are defining that we want the spring-boot-starter-web, spring-boot-starter-data-jpa, spring-boot-starter-hateoas, h2 and JUnit5 dependencies. But, we might be getting many more because Spring Boot starters bring many **transitive dependencies** (dependencies of dependencies!).

###### Configuring Ivy in the build.xml

```xml
<taskdef name="ivy-configure" classname="org.apache.ivy.ant.IvyConfigure"
         classpath="lib/ivy-2.5.3.jar"/>
<taskdef name="ivy-resolve"   classname="org.apache.ivy.ant.IvyResolve"
         classpath="lib/ivy-2.5.3.jar"/>
<taskdef name="ivy-retrieve"  classname="org.apache.ivy.ant.IvyRetrieve"
         classpath="lib/ivy-2.5.3.jar"/>
```
Here we tell Ant how to use Ivy. These entries let us run Ivy tasks directly from the build file:
- `ivy-configure` reads the `ivysettings.xml` to know where to find dependencies;
- `ivy-resolve` downloads the libraries listed in `ivy.xml`;
- `ivy-retrieve` copies those libraries into the lib folder so the project can use them.

This loads Ivy in our Ant build, by giving us new tasks. Now Ant can use Ivy's functionalities.

###### Resolve dependencies

We will use an Ivy task, ivy:resolve, to automatically download and resolve all dependencies we defined in ivy.xml:
```xml
<target name="resolve">
    <ivy-configure file="ivysettings.xml"/>
    <ivy-resolve/>
    <ivy-retrieve pattern="lib/[artifact]-[revision](-[type]).[ext]" />
</target>
```
We can now run `ant resolve` to load our `ivysettings.xml` configuration file, download all the needed dependencies and add them to the lib/ folder.
___
With all these configuration in place, we are now in a good position to run the Spring Boot application task.

It works! The server started and could access the employee list by visiting http://localhost:8080/employees in our browser.

___
#### Step 3: _Creating a custom task named deployToDev_
*This issue was allocated to Marcelo Rocha*

With the main structure of the `build.xml` fully configured, we can now start to expand the functionalities of our Ant build.

The first requested task is a deployment sequence designed specifically for preparing the application for a development environment:
- Cleans the target deployment directory;
- Copies the packaged application artifacts into the deployment location;
- Includes only the required runtime dependencies, placing them in an appropriate subfolder;
- Copies configuration files and applies dynamic tokens injection ( build timestamp, project version).

By structuring these operations into a single automated sequence, the deployment process becomes consistent, repeatable, and seamlessly integrated into the build system.


##### Implement a cleanDeployment task

First, before preparing a new deployment, it is essential to ensure that no outdated files remain from previous builds:

```xml
<target name="cleanDeployment" description="Deletes the previous deployment">

    <!-- Delete directory -->
    <delete dir="build/deployment/dev" />

    <!-- Print message -->
    <echo>Previous deployment cleaned!</echo>

</target>
```
This task clears the `build/deployment/dev` directory to remove any files from previous deployments. 

After deleting the folder, it prints "Previous deployment cleaned!" message.

##### Implement a copyMainApp task

The next task of the sequence is copyMainApp, which handles moving the main application artifact (the packaged JAR) into the deployment directory:
```xml
<!-- ==== Task Copy ==== -->
<target name="copyMainApp"
        description="Copies the main artifact (Fat Jar)"
        depends="build,cleanDeployment">

    <!-- Copy the jar created in the dist directory -->
    <copy todir="build/deployment/dev">
        <fileset dir="${dist.dir}">
        <include name="${jar.name}" />
            </fileset>
    </copy>

    <echo>app.jar copied!</echo>
</target>
```
This task, depending on build and cleanDeployment, copies the generated JAR from dist into `build/deployment/dev` and prints “app.jar copied!” to confirm completion.

##### Implement a copyRuntimeDependencies task

The next `copy` task, will copy all runtime dependencies required by the application into the deployment folder:
```xml
<target name="copyDependencies"
        description="Copies runtime dependencies (Fat jar) into a lib folder inside deployment/"
        depends="copyMainApp">

    <!-- Make sure target folder exists -->
    <mkdir dir="build/deployment/dev/lib"/>

    <!-- Copy all JARs from lib/ (Ivy retrieved dependencies) -->
    <copy todir="build/deployment/dev/lib">
        <fileset dir="lib" includes="*.jar"/>
    </copy>

    <!-- Print confirmation -->
    <echo>Dependencies were copied!</echo>
</target>
```
This task, which depends on `copyMainApp`, first creates the `build/deployment/dev/lib` folder if it doesn’t exist. Then copies all JAR files from the lib directory into this folder and prints “Dependencies were copied!” if successful.

###### Generate an application.properties file

Before running copyConfigurations, we need an actual .properties files. Unlike in part 1 of this assignment, we chose to create a simple application.properties file containing only some metadata with tokens that can be injected later on:

```xml
#This is a property file to persistently save data to the disk.
app.name=Payroll App
app.environment=dev
app.version=@version@
app.buildTime=@buildTime@
```

This step is similar to what we did on the gradle.build. We recommend you to follow the steps that explain the creation of [application.properties](#configuring-applicationproperties) in the correct folder and configuration.

##### Implement a copyConfigurations task

This task `copy` makes sure that all `*.properties` files are copied into the deployment folder, with dynamic token replacement for properties as the build timestamp and project version.
```xml
<!-- ==== Copy configurations with token replacement ==== -->
<target name="copyConfigurations" description="Copies config files with token replacement" depends="copyDependencies">

    <!-- Define build time -->
    <tstamp>
        <format property="build.time" pattern="yyyyMMdd_HHmmss"/>
    </tstamp>

    <!-- Define project version -->
    <property name="project.version" value="1.0.0"/>

    <!-- Ensure resources folder exists -->
    <mkdir dir="src/main/resources"/>

    <!-- Ensure destination directory exists -->
    <mkdir dir="build/deployment/dev"/>

    <!-- Copy with token replacement -->
    <copy todir="build/deployment/dev" filtering="true" encoding="UTF-8">
        <fileset dir="src/main/resources" includes="*.properties"/>
        <filterset>
            <filter token="buildTime" value="${build.time}"/>
            <filter token="version" value="${project.version}"/>
        </filterset>
    </copy>

    <echo>Configuration files copied!</echo>
</target>
```
This task, depending on copyDependencies, prepares the deployment folder with up-to-date configuration files, sets a build timestamp and project version, copies all `.properties` files with buildTime and version tokens replaced, and prints “Configuration files copied!” upon completion.

Unlike gradle, in order for this code to work, we do not need to apply import statements to our `build.xml` file to be able to access to the usage of timestamps and the ReplaceTokens filter (and actually, the ReplaceTokens filter is a part of Ant's framework!).

##### Implement a deployToDev task

This is the final task in the deployment sequence. When executed, it runs all preceding deployment related tasks in order to produce a fully prepared development deployment in a single automated step:
```xml
<target name="deployToDev"
        description="Prepares the project for deployment"
        depends="cleanDeployment,copyMainApp,copyDependencies,copyConfigurations">

    <echo>Deployment to dev completed!</echo>
</target>
```
The task coordinates the complete deployment process by depending on all related tasks. Executing in this order:
- cleanDeployment
- copyMainApp
- copyDependencies
- copyConfigurations
- Finally, deployToDev's final message "Deployment to dev completed!".

___
#### Step 4: _Creating a custom task named runDist_

*This issue was allocated to Vítor Hugo Barros*

In this step, it was requested to implement a runDist task that depends on the installDist task and that determines the OS and runs the generated distribution script.

In Gradle, installDist automatically prepares a distribution folder with the application JAR, dependencies, and executable scripts. Since this project is being converted from Maven to Ant, we do not have a built-in direct equivalent task like Gradle's installDist. Therefore, we must replicate this process manually.

This is how we are creating a `runApp` task in Ant:
- Creates the bin folder inside the deployment directory:
- Generates specific OS executable scripts that reference the application JAR and runtime dependencies;
- Detects the OS and selects the appropriate script;
- Sets executable permissions for the scripts;
- Executes the selected script to start the application.

To fulfill all the requested functionalities, we implemented:
```xml
<target name="runDist" description="Runs the application using the distribution scripts" depends="deployToDev">

    <echo message="Preparing distribution scripts..."/>

    <!-- Create bin folder if not exists -->
    <mkdir dir="build/deployment/dev/bin"/>

    <!-- Unix / Mac script -->
    <echo file="build/deployment/dev/bin/app" append="false">
        #!/bin/bash
        java -cp "$(dirname "$0")/../lib/*:$(dirname "$0")/../${jar.name}" payroll.PayrollApplication "$@"
    </echo>
    <chmod file="build/deployment/dev/bin/app" perm="755"/>

    <!-- Windows bat script -->
    <echo file="build/deployment/dev/bin/app.bat" append="false">
        @echo off
        java -cp "%~dp0\..\lib\*;%~dp0\..\${jar.name}" payroll.PayrollApplication %*
    </echo>

    <!-- Detect OS -->
    <condition property="is.windows">
        <os family="windows"/>
    </condition>

    <!-- Choose correct script -->
    <property name="dist.script" value="build/deployment/dev/bin/app"/>
    <condition property="dist.script" value="build/deployment/dev/bin/app.bat">
        <isset property="is.windows"/>
    </condition>

    <echo message="Running application using script: ${dist.script}"/>

    <!-- Execute the script -->
    <exec executable="${dist.script}" failonerror="true"/>
</target>
```
Following the comments in the code, we can quickly grasp what each section does. However, after creating the scprits:

```xml
<property name="dist.script" value="build/deployment/dev/bin/app"/>
    <condition property="dist.script" value="build/deployment/dev/bin/app.bat">
        <isset property="is.windows"/>
    </condition>
```
This section is arguably the most critical part of the task. After the folder for the scripts is created, it checks whether the operating system is Windows and sets the dist.script property to the appropriate executable (app.bat for Windows or app for Unix/Mac). This ensures that the correct script is executed regardless of the OS.

In the end we get a "Running application using script: ${dist.script}" message, that informs us of our current OS and the appropriate script that was chosen for execution.

___
#### Step 5: _Creating a custom task named ZipJavadoc_

Lastly, it was requested to create a custom task that depends on Javadoc. The goal of this task is to:
- first generate Javadoc files for the project, documenting all classes, methods, and packages;
- second, package it into a ZIP archive file for consistent backups and simplifying distribution to other developers.

Similarly to the previous task, we do NOT have any native Ant task that will automatically generate Java documentation in a specific folder for us. Therefore, in Ant fashion, we need to manually create that task.

This is the resulting code:
```xml
<target name="generateJavadoc" description="Generates project Javadoc">

    <!-- Creates folder to store files -->
    <mkdir dir="build/docs/javadoc"/>

    <!--  Generate documentation for payroll packages -->
    <javadoc destdir="build/docs/javadoc"
             sourcepath="${src.main}"
             packagenames="payroll.*"
             author="true"
             version="true"
             windowtitle="Payroll Application API"
             doctitle="Payroll Application API Documentation">
        <classpath>
            <!-- Include all JARs from lib -->
            <fileset dir="${lib.dir}" includes="**/*.jar"/>
        </classpath>
    </javadoc>
</target>
```
##### generateJavadoc task explanation:
- Creates the folder build/docs/javadoc to store the generated documentation;
- Runs the Javadoc tool to create HTML documentation for the project’s code, including all classes in the payroll.* packages;
- Adds author and version information to the documentation;
- Sets the HTML title and header for the documentation for better clarity;
- Uses the JARs in `${lib.dir}` so that any code references are correctly resolved.

___

Now we are ready to implement the `zipJavadoc` task!

The `zipJavadoc` task will depend on the `generateJavadoc` task. This is how we implemented it:

```xml
<target name="zipJavadoc" description="Backups archive to a Zip file" depends="generateJavadoc">
    <!-- Print start message -->
    <echo message="Archiving..."/>

    <!-- Create destination directory if it doesn't exist -->
    <mkdir dir="build/deployment"/>

    <!-- Generate timestamp -->
    <tstamp>
        <format property="timestamp" pattern="yyyyMMdd_HHmmss"/>
    </tstamp>

    <!-- Create the zip archive -->
    <zip destfile="build/deployment/javadoc_${timestamp}.zip">
        <fileset dir="build/docs/javadoc"/>
    </zip>

    <!-- Print completion message -->
    <echo message="Archiving completed! :p"/>
</target>
```
##### zipJavadoc task explanation:

- Prints the message “Archiving…” to indicate the start of the process;
- Creates the `build/deployment` folder if it doesn’t exist;
- Generates a timestamp in the format `yyyyMMdd_HHmmss` and stores it in the timestamp property;
- Packages all files from `build/docs/javadoc` into a ZIP file named `javadoc_${timestamp}.zip` inside `build/deployment`;
- Finally, prints the message “Archiving completed! :p” to signal that the ZIP file was successfully created!

<hr style="height:2px; background-color:navajowhite;">

### Last Considerations

After all the extra new tasks, our final build.xml file will take this form:

```xml
<project name="building_REST_services_with_spring" default="run" basedir=".">

    <!-- ==== Properties ==== -->
    <property name="src.main" value="src/main/java"/>
    <property name="src.test" value="src/test/java"/>
    <property name="lib.dir" value="lib"/>
    <property name="build.dir" value="build"/>
    <property name="dist.dir" value="dist"/>
    <property name="jar.name" value="building_REST_services_with_spring.jar"/>

    <!-- ==== Initialize project directories ==== -->
    <target name="init">
        <mkdir dir="${src.main}"/>
        <mkdir dir="${src.test}"/>
        <mkdir dir="${lib.dir}"/>
        <mkdir dir="${build.dir}"/>
        <mkdir dir="${dist.dir}"/>
        <echo message="Project directories created!"/>
    </target>

    <!-- ==== Loads Ivy ==== -->
    <taskdef name="ivy-configure" classname="org.apache.ivy.ant.IvyConfigure"
             classpath="lib/ivy-2.5.3.jar"/>
    <taskdef name="ivy-resolve"   classname="org.apache.ivy.ant.IvyResolve"
             classpath="lib/ivy-2.5.3.jar"/>
    <taskdef name="ivy-retrieve"  classname="org.apache.ivy.ant.IvyRetrieve"
             classpath="lib/ivy-2.5.3.jar"/>

    <!-- ==== Resolve dependencies ==== -->
    <target name="resolve">
        <ivy-configure file="ivysettings.xml"/>
        <ivy-resolve/>
        <ivy-retrieve pattern="lib/[artifact]-[revision](-[type]).[ext]" />
    </target>

    <!-- ==== Clean build and dist directories ==== -->
    <target name="clean">
        <delete dir="${build.dir}"/>
        <delete dir="${dist.dir}"/>
        <echo message="Cleaned build and dist directories"/>
        <mkdir dir="${build.dir}"/>
        <mkdir dir="${dist.dir}"/>
    </target>

    <!-- ==== Compile main sources ==== -->
    <target name="compile" depends="init">
        <javac srcdir="${src.main}" destdir="${build.dir}" includeantruntime="true">
            <classpath>
                <fileset dir="${lib.dir}" includes="**/*.jar"/>
            </classpath>
            <compilerarg value="-parameters"/>
        </javac>
        <echo message="Main compilation finished"/>
    </target>

    <!-- ==== Compile tests ==== -->
    <target name="compileTest" depends="compile">
        <mkdir dir="${build.dir}/test"/>
        <javac srcdir="${src.test}" destdir="${build.dir}/test" includeantruntime="false">
            <classpath>
                <pathelement path="${build.dir}"/>
                <fileset dir="${lib.dir}" includes="**/*.jar"/>
            </classpath>
        </javac>
        <echo message="Test compilation finished"/>
    </target>

    <!-- ==== Runs JUnit 5 tests ==== -->
    <target name="test" depends="compileTest">
        <echo message="Running JUnit 5 tests..." />
        <java classname="org.junit.platform.console.ConsoleLauncher" fork="true">
            <classpath>
                <pathelement path="${build.dir}"/>
                <pathelement path="${build.dir}/test"/>
                <fileset dir="${lib.dir}" includes="**/*.jar"/>
            </classpath>
            <arg value="--scan-classpath"/>
            <arg value="${build.dir}/test"/>
            <arg value="--details=tree"/>
        </java>
    </target>

    <!-- ==== Create jar ==== -->
    <target name="jar" depends="test">
        <mkdir dir="${dist.dir}"/>
        <jar destfile="${dist.dir}/${jar.name}" basedir="${build.dir}">
            <manifest>
                <attribute name="Main-Class" value="payroll.PayrollApplication"/>
            </manifest>
        </jar>
        <echo message="Jar created at ${dist.dir}/${jar.name}"/>
    </target>

    <!-- ==== Full Build ==== -->
    <target name="build" depends="jar">
        <echo message="Full build completed."/>
    </target>
    
    <!-- ==== Runs the Spring Boot Application ==== -->
    <target name="run" depends="test">
        <echo message="Running Spring Boot application..." />
        <java classname="payroll.PayrollApplication" fork="true">
            <classpath>
                <pathelement path="${build.dir}"/>
                <fileset dir="${lib.dir}" includes="**/*.jar"/>
            </classpath>
        </java>
    </target>

    <!-- ==== Task Delete ==== -->
    <target name="cleanDeployment" description="Deletes the previous deployment">
        <delete dir="build/deployment/dev" />
        <echo>Previous deployment cleaned!</echo>
    </target>

    <!-- ==== Task CopyMainApp ==== -->
    <target name="copyMainApp"
            description="Copies the main artifact (Fat Jar)"
            depends="build,cleanDeployment">
        <copy todir="build/deployment/dev">
            <fileset dir="${dist.dir}">
                <include name="${jar.name}" />
            </fileset>
        </copy>
        <echo>app.jar copied!</echo>
    </target>

    <!-- ==== Task CopyDependencies ==== -->
    <target name="copyDependencies"
            description="Copies runtime dependencies (Fat jar) into a lib folder inside deployment/"
            depends="copyMainApp">
        <mkdir dir="build/deployment/dev/lib"/>
        <copy todir="build/deployment/dev/lib">
            <fileset dir="lib" includes="*.jar"/>
        </copy>
        <echo>Dependencies were copied!</echo>
    </target>

    <!-- ==== Copy configurations with token replacement ==== -->
    <target name="copyConfigurations" description="Copies config files with token replacement" depends="copyDependencies">
        <tstamp>
            <format property="build.time" pattern="yyyyMMdd_HHmmss"/>
        </tstamp>
        <property name="project.version" value="1.0.0"/>
        <mkdir dir="src/main/resources"/>
        <mkdir dir="build/deployment/dev"/>
        <copy todir="build/deployment/dev" filtering="true" encoding="UTF-8">
            <fileset dir="src/main/resources" includes="*.properties"/>
            <filterset>
                <filter token="buildTime" value="${build.time}"/>
                <filter token="version" value="${project.version}"/>
            </filterset>
        </copy>
        <echo>Configuration files copied!</echo>
    </target>

    <!-- ==== Task deployToDev ==== -->
    <target name="deployToDev"
            description="Prepares the project for deployment"
            depends="cleanDeployment,copyMainApp,copyDependencies,copyConfigurations">
        <echo>Deployment to dev completed!</echo>
    </target>

    <!-- ==== Task RunDist==== -->
    <target name="runDist" description="Runs the application using the distribution scripts" depends="deployToDev">
        <echo message="Preparing distribution scripts..."/>
        <mkdir dir="build/deployment/dev/bin"/>

        <echo file="build/deployment/dev/bin/app" append="false">
            #!/bin/bash
            java -cp "$(dirname "$0")/../lib/*:$(dirname "$0")/../${jar.name}" payroll.PayrollApplication "$@"
        </echo>
        <chmod file="build/deployment/dev/bin/app" perm="755"/>
        
        <echo file="build/deployment/dev/bin/app.bat" append="false">
            @echo off
            java -cp "%~dp0\..\lib\*;%~dp0\..\${jar.name}" payroll.PayrollApplication %*
        </echo>
        
        <condition property="is.windows">
            <os family="windows"/>
        </condition>

        <property name="dist.script" value="build/deployment/dev/bin/app"/>
        <condition property="dist.script" value="build/deployment/dev/bin/app.bat">
            <isset property="is.windows"/>
        </condition>

        <echo message="Running distribution script: ${dist.script}"/
        
        <exec executable="${dist.script}" failonerror="true"/>
    </target>

    <!-- ==== Task Generate Javadoc ==== -->
    <target name="generateJavadoc" description="Generates project Javadoc">
        <mkdir dir="build/docs/javadoc"/>

        <javadoc destdir="build/docs/javadoc"
                 sourcepath="${src.main}"
                 packagenames="payroll.*"
                 author="true"
                 version="true"
                 windowtitle="Payroll Application API"
                 doctitle="Payroll Application API Documentation">
            <classpath>
                <fileset dir="${lib.dir}" includes="**/*.jar"/>
            </classpath>
        </javadoc>
    </target>

    <!-- Archive Javadoc target -->
    <target name="zipJavadoc" description="Backups archive to a Zip file" depends="generateJavadoc">
        <echo message="Archiving..."/>

        <mkdir dir="build/deployment"/>

        <tstamp>
            <format property="timestamp" pattern="yyyyMMdd_HHmmss"/>
        </tstamp>

        <zip destfile="build/deployment/javadoc_${timestamp}.zip">
            <fileset dir="build/docs/javadoc"/>
        </zip>

        <echo message="Archiving completed! :p"/>
    </target>

</project>
```

Uff, that is LONG! It's no surprise that devs moved on to more comprehensive build tools, like Gradle!

### Summary of part 2 of CA2 - Ant + Ivy

All done! With this alternative build tool project conversion we:
- Translated the Maven build into an Ant `build.xml` with tasks: init, clean, compile, test, jar, and build;
- Configured Ivy to automatically resolve and retrieve project dependencies from Maven Central;
- Created a run task that launches the Spring Boot app in a separate JVM with all dependencies;
- Implemented a deployToDev task to clean, copy artifacts, dependencies, and configuration files with dynamic tokens;
- Implemented runFromDistribution for OS aware execution using distribution scripts;
- Generated and packaged project documentation with a ZipJavadoc task.


<hr style="height:2px; background-color:navajowhite;">

# Conclusion and self-evaluation

Given the distribution of work, each team member contributed roughly equally between writing the report and implementing the features of the app, resulting in a 50% / 50% workload split.

As part of a class assignment centered on technologies that improve software automation and team productivity, we believe we successfully learned and applied the key concepts behind modern Java build systems. We examined several build tools including Ant, Maven, and Gradle, and gained an understanding of how they shape the build lifecycle, manage dependencies and plugins, and support consistent project structure. We also implemented two of these tools in practice (Gradle and Ant), configuring and executing real build pipelines while coordinating the tasks required for integrating them into our application and producing this technical report.



