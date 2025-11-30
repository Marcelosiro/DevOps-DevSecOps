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

So, to run some simple build tasks, we would need to explicitly tell Make (in the Makefile configuration file) the commands to run in our terminal:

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

We can declare our dependencies in an ivy.xml file and run ivy tasks inside Ant. This will automatically download JARs from Maven repositories (like Maven Central) and then put them into a local lib directory or an Ant path.

So, even though Ivy greatly improves Ant’s dependency management capabilities, it still does not allow Ant to outperform Gradle in other areas, such as ease of defining custom tasks, automation features, performance, or incremental builds.

___

##### vs Gradle

Ant XML build files are procedural (do this, then do that), which will result in significantly more verbose configuration files when compared to Gradle.

This also means that they are harder to maintain and customize, and since we are not using any DSLs, our use of programming logic in the configuration file is extremely limited.

On the other hand, being more customizable, it becomes more adaptable. Again, tools shine depending on their use cases.

___

#### Apache Maven (2004)

Maven was introduced as a successor to Ant, with the goal of bringing a standard structure, convention and dependency management into Java project builds.

It replaced the Imperative paradigm of Ant to a Declarative, convention-over-configuration, one (much like Gradle), reducing significantly boilerplate code for common Java project layouts.

Like Ant, Maven uses XML for its configuration file (pom.xml - project object model). Unlike Ant, where we needed to describe *how* the project is built, in Maven we can just define *what* the project is, since the build process is driven by conventions, default lifecycle phases and standardized plugins.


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

Maven's declarative XML configuration and rigid workflow created a build tool that is predictable (convention driven) faster to configure and that cuts down on a lot of boilerplate code. However, it also makes it more restrictive:

- The build lifecycle is fixed and difficult to customize;
- XML is verbose and lacks expressive logic;
- Lacks built-in scripting or DSL-like expressiveness;
- Custom build logic almost always requires writing a plugin;
- Performance is slower due to lack of incremental builds and less advanced caching.

Gradle can follow the convention, but it can also break free from its chains whenever needed, making it more flexible. It also has better performance in its builds and, because it uses DSLs, can execute complex automations better than Maven.

Maven is still widely adopted and can be a good reliable tool for many Java projects due its stability, convention and repeatability. But, if we are working in a more complex Java application, Gradle would most probably be a better build tool choise. 

Thus, like Ant, the lesson remains the same: a tool’s value depends entirely on how effectively it is applied.

___

#### Apache Buildr (2007)

##### Build automation features

##### Extend new functionality

##### vs Gradle

___

#### sbt (simple build tool) (2008)

##### Build automation features

##### Extend new functionality

##### vs Gradle

___


### Post Gradle build tools

#### Mill (2010)

##### Build automation features

##### Extend new functionality

##### vs Gradle

#### Bazel (2015)

##### Build automation features

##### Extend new functionality

##### vs Gradle

#### Pants v2 (2020)

##### Build automation features

##### Extend new functionality

##### vs Gradle

#### Buck2 (2023)

##### Build automation features

##### Extend new functionality

##### vs Gradle



## Design of Solution With Alternative Tools