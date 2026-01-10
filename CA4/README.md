# Class Assignment 4 - Containers
#### Devops2526-1251995-1252009
Authors: Marcelo Rocha and Vítor Hugo Barros

<hr style="height:2px; background-color:navajowhite;">

# Overview

This technical report is aimed at delivering a comprehensive guide to understanding the role, functionalities and application of containers in software development.

This document is divided in three chapters:

- Chapter 1 - Docker
- Chapter 2 - An overview of alternative containerization tools
- Chapter 3 - Podman

This technical report is shaped like a tutorial. We invite the reader to only refer to the chapters and subchapters needed. If any additional info is needed to perform or understand a task, links will be provided for other parts of this document.

>Note: All the members of this group use Mac computers, so every command and action taken on this technical report are based on the assumption that the reader is on a macOS environment.

<hr style="height:2px; background-color:navajowhite;">

# Table of contents

- [Overview](#overview)
- [Table of contents](#table-of-contents)
- [Before everything - What are containers?]()
    - []()
    - []()
    - []()
- [Chapter 1 - Docker]()
    - [What is Docker?]()
    - [How does Docker work?]()
        - [Dockerfile]()
        - [Docker Vagrant commands]()
        - [Installing and setting up Docker]()
        - [A typical Docker project layout]()
    - [Using Docker to create separate images and containers]()
        - [Initial setup](#initial-setup)
        - [Analysis of the problem]()
        - [Design of the solution]()
        - [Implementation](#implementation)
            - [#Step 1: ]()
            - [#Step 2: ]()
            - [#Step 3: ]()
          - [Last considerations](#last-considerations)
        - [Summary of part 1 of CA4 - Docker Images and Containers]()
    - [Using Docker to create a containerized environment]()
        - [Initial setup]()
        - [Analysis of the problem]()
        - [Design of the solution]()
        - [Implementation](#implementation-1)
            - [#Step 1: ]()
            - [#Step 2: ]()
            - [#Step 3: ]()
            - [Last considerations](#last-considerations-1)
        - [Summary of part 2 of CA4 - Docker Containerized Environment]()
- [Chapter 2 - An overview of alternative Containerization tools]()
    - [Alternative containerization tools compared to Docker]()
        - []()
        - []()
        - []()
        - []()
        - []()
      - [Situations where containerization tools might be used]()
    - [Design of solutions with alternative containerization tools]()
        - []()
        - []()
        - []()
- [Chapter 3 - Podman]()
    - [How does Podman work?]()

- [Conclusion and self-evaluation](#)

<hr style="height:2px; background-color:navajowhite;">

# Before everything - What are containers?

Very succinctly, containers are isolated environments that package an application with everything it needs to run (its code, libraries, dependencies, and configuration) so it behaves the same regardless of where it is executed. Because each container runs in isolation, one application cannot interfere with another, which makes development, testing, and deployment much more reliable and predictable.

While containers share the host operating system kernel, they remain independent of each other, unlike virtual machines, which emulate a full OS on virtualized hardware. This means containers are far lighter and faster to start, and multiple containers can run on the same host without the overhead of running multiple full operating systems. 


**So, why is this so important in software development?**

Modern applications are rarely built as a single monolithic program anymore. Instead, they are often made up of multiple independent components, following microservices or distributed architectures. Each of these components needs to be developed, deployed, and scaled on its own, which can quickly become tricky with traditional deployment methods.

Using full virtual machines for every component works, but it has its drawbacks. VMs are heavy, slow to start, and each one needs its own operating system, consuming a lot of resources. They can also introduce dependency conflicts and inconsistencies between development, testing, and production environments. Setting everything up manually is time-consuming and prone to errors.

Containers were created to solve these problems. They provide lightweight, isolated environments that bundle an application with all the libraries and dependencies it needs. This ensures that it runs the same way anywhere, allows each component to be scaled independently, and avoids the resource cost of running full virtual machines.

The idea of containers actually goes back quite a while. Early Linux technologies like chroot, namespaces, and control groups (cgroups) allowed processes to be isolated and resources to be limited, making it possible to run multiple applications safely on the same host. These concepts eventually evolved into modern container platforms like LXC and later Docker (2013), which made it much easier to package, distribute, and run applications consistently and efficiently.









<hr style="height:2px; background-color:navajowhite;">

# Chapter 1 - Vagrant

## What is Docker?

Docker is the platform that made containers practical and widely used. It allows developers to package an application and all its dependencies into a Docker image, which can run as a container anywhere, ensuring consistent behavior across development, testing, and production.

With simple commands, Docker lets you build, run, stop, and remove containers, and images can be shared via repositories like Docker Hub, making collaboration and deployment much easier. It also handles networking, storage, and scaling, allowing multiple containers to communicate and work together efficiently.

___

## How does Docker work?

___

## Main Vagrant commands

___

## Installing and setting up Docker

___

## A typical Vagrant project layout

___

## Using Docker to create separate images and containers

___

### Initial setup

___

### Analysis of the problem

___

### Design of the solution

___

### Implementation

#### Step 1: _Version1_

___

#### Step 2: _Version2_

___

#### Step 3: _Version3_

___

### Last considerations

___

### Summary of part 1 of CA3 - Vagrant with one VM

<hr style="height:2px; background-color:navajowhite;">

## Using Docker to create a containerized environment






<hr style="height:2px; background-color:navajowhite;">

# Chapter 2 - An overview of alternative virtualization tools






<hr style="height:2px; background-color:navajowhite;">

# Chapter 3 - Podman









