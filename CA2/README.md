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
- [Before everything - What is a build tool?](#before-everything---installing-and-setting-up-git)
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