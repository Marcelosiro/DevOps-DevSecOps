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

## Implementing new functionalities on a Gradle build

___

#### Analysis of the problem


___

#### Design of the solution

Lets breakdown the requested task and our workflow into smaller parts, focusing on branches, implementation, and merging processes.


As requested, for this part of the assignment, we created and used several branches to organize our work:

- `master`: The master branch where a stable version of the application is stored;
- `CA2-part1`: A branch created to implement client-side updates and separate the development from master;
- `CA2-README`: A shared branch, where we implemented the new feature of sending the message “DevOps is cool!” multiple times.

The CA2-README branch was shared so that both of members (Marcelo Rocha and Vítor Hugo Barros) could collaborate on the same feature simultaneously. This allowed us to work in parallel while keeping changes isolated from the master branch until they were tested and ready to be merged.

So, to simulate that workflow and synchronize our work with the remote repository, we created a pull request. This allowed us to review and integrate changes in a controlled manner, ensuring that the master branch always contained a stable and fully tested version of the application.

For ease of implementation, we decided to divide the development of this assignment into several steps. We used GitHub's issues tool to create tasks and allocate them between the collaborators.

For this section of the assignment, the issues included:

1. Develop new features for the TCPEcho app using Git
   1. Create local branch CA2-part1 and push it to remote
   2. Add a new runServer Gradle task to execute the server
   3. Add a unit test and update the gradle build script to execute it
   4. Add a new task of type Copy to backup the sources of the app
   5. Add a new task of type Zip to make an archive of the backup of the app
   6. Update README.md
___

#### Implementation

##### #Step 1: *Create local branch CA2-part1/others and push it to remote*

*This issue was allocated to Vítor Hugo Barros*


___

##### #Step 2: *Add a new runServer Gradle task to execute the server*

*This issue was allocated to Vítor Hugo Barros*


___

##### #Step 3: *Add a unit test and update the gradle build script to execute it*

*This issue was allocated to Marcelo Rocha*



___

##### #Step 4: *Add a new task of type Copy to backup the sources of the app*

*This issue was allocated to Vítor Hugo Barros*



___

##### #Step 5: *Add a new task of type Zip to make an archive of the backup of the app*

*This issue was allocated to Marcelo Rocha*

```bash



```


We also experimeted and added a option to create a new zip file without replacing the present

<hr style="height:2px; background-color:navajowhite;">

### Last considerations




#### How the Gradle Wrapper and JDK Toolchain Ensure Correct Versions Automatically




<hr style="height:2px; background-color:navajowhite;">

### Summary of part 1 of CA2 


All done! With this SVN tutorial we:
- .
