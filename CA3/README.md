# Class Assignment 3 - Virtualization
#### Devops2526-1251995-1252009
Authors: Marcelo Rocha and Vítor Hugo Barros

<hr style="height:2px; background-color:navajowhite;">

# Overview

This technical report is aimed at delivering a comprehensive guide to understanding the role, functionalities and application of virtualization in software development.

This document is divided in three chapters:

- Chapter 1 - Vagrant
- Chapter 2 - An overview of alternative virtualization tools
- Chapter 3 - LUME + UTM

This technical report is shaped like a tutorial. We invite the reader to only refer to the chapters and subchapters needed. If any additional info is needed to perform or understand a task, links will be provided for other parts of this document.

>Note: All the members of this group use Mac computers, so every command and action taken on this technical report are based on the assumption that the reader is on a macOS environment.

<hr style="height:2px; background-color:navajowhite;">

# Table of contents

- [Overview](#overview)
- [Table of contents](#table-of-contents)
- [Before everything - What is virtualization?](#before-everything---what-is-a-build-tool)
- [Chapter 1 - Vagrant](#chapter-1---gradle)
    - [Vagrant](#gradle)
        - [Before everything - Installing and Setting up Vagrant](#before-everything---installing-and-setting-up-git)
        - [Vagrantfile](#before-everything---installing-and-setting-up-git)
            - [Additional scripts](#before-everything---installing-and-setting-up-git)
        - [Main Vagrant commands](#main-gradle-tasks)
            - [](#core-gradle-tasks)
    - [Using Vagrant to set up a virtualized development environment in one VM](#implementing-new-functionalities-on-a-gradle-build)
        - [Analysis of the problem](#analysis-of-the-problem)
        - [Design of the solution](#design-of-the-solution)
        - [Implementation](#implementation)
            - [#Step 1: ](#step-1-_create-local-branches-and-push-them-to-remote_)
            - [#Step 2: ](#step-2-add-a-new-runserver-gradle-task-to-execute-the-server)
            - [#Step 3: ](#step-3-add-a-unit-test-and-update-the-gradle-build-script-to-execute-it)
            - [#Step 4: ](#step-4-add-a-new-task-of-type-copy-to-backup-the-sources-of-the-app)
            - [#Step 5: ](#step-5-add-a-new-task-of-type-zip-to-make-an-archive-of-the-backup-of-the-app)
        - [Last considerations](#last-considerations)
            - [](#complete-build)
            - [](#how-the-gradle-wrapper-and-jdk-toolchain-ensure-correct-versions-automatically)
    - [Summary of part 1 of CA3 - Vagrant with one VM](#summary-of-part-1-of-ca2---gradle)
- [Chapter 2 - An overview of alternative virtualization tools](#chapter-2---an-overview-of-alternative-build-tools)
    - [Alternative virtualization tools compared to Vagrant](#alternative-build-tools-compared-to-gradle)
        - [](#gnu-make)
        - [](#apache-buildr)
        - [](#pants-v2)
    - [Situations where virtualization tools might be used](#situations-where-build-tools-might-be-used)
    - [Design of solutions with alternative virtualization tools](#design-of-solutions-with-alternative-tools)
        - [](#gnu-make)
        - [](#apache-buildr)
        - [](#pants-v2)
- [Chapter 3 - LUME](#chapter-1---gradle)
    - [LUME](#)
        - [Before everything - Installing and Setting up LUME](#before-everything---installing-and-setting-up-git)
            - [Installing UTM](#core-gradle-tasks)
        - [Main LUME commands](#main-gradle-tasks)
            - [](#core-gradle-tasks)
    - [Using LUME to set up a virtualized development environment in one VM](#implementing-new-functionalities-on-a-gradle-build)
        - [Analysis of the problem](#analysis-of-the-problem)
        - [Design of the solution](#design-of-the-solution)
        - [Implementation](#implementation)
            - [#Step 1: ](#step-1-_create-local-branches-and-push-them-to-remote_)
            - [#Step 2: ](#step-2-add-a-new-runserver-gradle-task-to-execute-the-server)
            - [#Step 3: ](#step-3-add-a-unit-test-and-update-the-gradle-build-script-to-execute-it)
            - [#Step 4: ](#step-4-add-a-new-task-of-type-copy-to-backup-the-sources-of-the-app)
            - [#Step 5: ](#step-5-add-a-new-task-of-type-zip-to-make-an-archive-of-the-backup-of-the-app)
        - [Last considerations](#last-considerations)
            - [](#complete-build)
            - [](#how-the-gradle-wrapper-and-jdk-toolchain-ensure-correct-versions-automatically)
    - [Summary of part 1 of CA3 - LUME with one VM](#summary-of-part-1-of-ca2---gradle)
- [Conclusion and self-evaluation](#conclusion-and-self-evaluation)