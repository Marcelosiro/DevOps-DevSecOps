# Class Assignment 2 - Build Tools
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
- [Chapter 1 - Gradle](#chapter-1---git)
   - [Gradle](#creating-a-git-repository)
   - [Gradle Wrapper](#creating-a-git-repository)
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
  - [Implementing new functionalities on an Ant + Ivy build](#implementing-new-features-on-the-tcpecho-clientserver-apps)
  - [Analysis of the problem](#analysis-of-the-problem)
  - [Design of the solution](#design-of-the-solution)
  - [Implementation](#implementation)
    - [#Step 1: ???](#step-1-implementing-a-string-reversal-feature)
    - [#Step 2: ???](#step-2-implementing-a-case-reversal-feature)
    - [#Step 3: ???](#step-3-implementing-the-count-of-lower-case-characters-of-the-output-string)
  - [Last considerations](#last-considerations)
  - [Summary of part 1 of CA2](#summary-of-part-1-of-ca1)
  - [Convert a Spring Boot application from Ant + Ivy to Gradle](#implementing-new-features-on-the-tcpecho-clientserver-apps)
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



# Chapter 2 - An overview of alternative build tools

In Chapter 1 we understood [what is a build tool]() and what is it good for by using [Gradle]() for the case study of the Class Assignment.

Now, let's take a look into other popular Java (and JVM ecosystem) build tools and how they compare to Gradle regarding:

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

It uses a `Makefile` rules based in file timestamps.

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

So, to run some simple build tasks, we would need to explicitly tell Make the comamnds to run in our terminal:

```bash
javac *.java # to compile a java file
jar cf output.jar classes/ # to create a jar file called output.jar from the .class files present in classes/
cp -r src backup/ # to copy the src directory to the backup directory (to backup our project)
zip -r backup.zip backup/ # to create a zip file from our backup directory
```

Make can run anything we can type in a terminal, but it does not have Java-aware scripting or build logic capabilities like Gradle has. Make knows nothing about Java unless we specifically teach it, usually by writing shell commands inside Make rules.

##### Extend new functionality

Make does not have a native plugin system, but we can extend its functionality by programming our own rules and macros. These rules can call any shell commands (bash, Python scripts, etc.), making Make as powerful as the scripts we create.

---

Make was used mostly for C projects, and it did not fit Java's needs directly (classpath handling, dependency JARs, source/test separation, cross-platform JVM invocation). Also, it did not map cleanly to Make's assumptions.

Make pretty much lacks everything that we would expect from a Java specific build tool out of the box! 

It is very manual compared to Gradle, and it does not understand the requirements of a Java project.

This need of creating a build tool specific to Java leads us to...

___

#### Apache Ant (2000)

Ant (Another Neat Tool) was the first major Java oriented build tool. It replaced Make’s shell commands with Java tasks and uses XML for its configuration file, giving reproducible Java builds.

##### Build automation features

Unlike Gradle (that it implies a default directory tree for Java projects), in Ant we need to specify *where* our respective directories are and *how* to do things. And that's the main difference between these two build tools: Ant uses an Imperative paradigm and Gradle uses a Declarative one (Configuration vs Convention). Because of this, Ant requires more configuration for common Java projects.

Ant has strong built in support for Java compilation, copying, zipping, cleaning, etc. (All the things you would expect from a dedicated Java build tool);

However, it does not have built in dependency management (we must manually download JARs), although that was later fixed when [Ivy](#apache-ivy-2004) was introduced.

##### Extend new functionality

Ant has lots of built-in tasks, and is highly extensible with custom tasks written in Java.

Plugins exist, but their management is less centralized than Gradle.

---

##### Apache Ivy (2004)

Apache Ivy is **not a build tool**, but a dependency management system that was created to complement Ant. It provides Maven-style dependency resolution for Ant projects or other build tools that prefer to not use Maven's conventions (which, like Gradle, are Declarative rather than Imperative). 

Ivy does not perform build automation (programmable tasks) by itself, that's Ant's job.

However, Ivy integrates seamlessly into Ant through tasks and configurations, turning Ant into a fully capable dependency-aware build system.

So, even though it strongly improves Ants dependency management capabilities, it still underperforms Gradle in other ares, such as custom tasks, ease of automation or incremental builds.

___

Ant XML build files are procedural (do this, then do that), which will result in significantly more verbose configuration files when compared to Gradle.

This also means that they are harder to maintain and customize, and since we are not using any DSLs, we can't use any programming logic in the configuration file.

#### Apache Maven (2004)

#### Apache Buildr (2007)

#### sbt (simple build tool) (2008)

### Summary



### Post Gradle build tools

#### Mill (2010)

#### Bazel (2015)

#### Pants v2 (2020)

#### Buck2 (2023)



## Design of Solution With Alternative Tools