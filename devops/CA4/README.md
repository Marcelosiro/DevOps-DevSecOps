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

* [Class Assignment 4 - Containers](#class-assignment-4---containers)
      * [Devops2526-1251995-1252009](#devops2526-1251995-1252009)
* [Overview](#overview)
* [Table of contents](#table-of-contents)
* [Before everything - What are containers?](#before-everything---what-are-containers)
    * [Summary of Virtual Machine vs Containers](#summary-of-virtual-machine-vs-containers)
    * [Origins of Containers](#origins-of-containers)
    * [The Core of Containers](#the-core-of-containers)
      * [Namespaces](#namespaces)
      * [Control Groups (cgroups)](#control-groups-cgroups)
    * [Container Images and Environment Consistency](#container-images-and-environment-consistency)
* [Chapter 1 - Docker](#chapter-1---docker)
  * [What is Docker?](#what-is-docker)
  * [How does Docker work?](#how-does-docker-work)
    * [Docker architecture](#docker-architecture)
      * [Docker Engine](#docker-engine)
      * [Docker Client](#docker-client)
      * [Docker Images](#docker-images)
      * [Docker Registries](#docker-registries)
    * [Docker Images](#docker-images-1)
      * [Dockerfile](#dockerfile)
        * [How a Dockerfile works](#how-a-dockerfile-works)
        * [Typical Dockerfile workflow](#typical-dockerfile-workflow)
          * [Base Image](#base-image)
          * [Environment setup](#environment-setup)
          * [Coping files](#coping-files)
          * [Setting environment variables](#setting-environment-variables)
          * [Exposing ports](#exposing-ports)
          * [Starting the application](#starting-the-application)
          * [Persisting Data](#persisting-data)
      * [Multi-stage builds](#multi-stage-builds)
    * [Containers](#containers-)
      * [Runtime Configuration](#runtime-configuration)
        * [Publishing Ports](#publishing-ports)
        * [Volumes and Bind Mounts](#volumes-and-bind-mounts)
        * [Environment variables](#environment-variables)
    * [Docker Compose](#docker-compose)
      * [Compose vs Dockerfile](#compose-vs-dockerfile)
      * [Lists and Maps](#lists-and-maps)
      * [Main Sections of a Compose File](#main-sections-of-a-compose-file)
        * [Services](#services)
        * [Networks](#networks)
        * [Volumes](#volumes)
          * [Volumes vs Bind Mounts](#volumes-vs-bind-mounts)
  * [Main Docker commands](#main-docker-commands)
    * [Image Management](#image-management)
    * [Container Management](#container-management)
      * [Lifecycle](#lifecycle-)
      * [Runtime](#runtime-)
    * [Multi-Container Orchestration (Docker Compose)](#multi-container-orchestration-docker-compose)
  * [Installing and setting up Docker](#installing-and-setting-up-docker)
    * [A typical Docker project layout](#a-typical-docker-project-layout)
      * [Single container project (one Dockerfile)](#single-container-project-one-dockerfile)
      * [Multi-container project (multiple services)](#multi-container-project-multiple-services)
  * [Using Docker to create separate images and containers](#using-docker-to-create-separate-images-and-containers)
    * [Initial setup](#initial-setup)
    * [Analysis of the problem](#analysis-of-the-problem)
    * [Design of the solution](#design-of-the-solution)
    * [Implementation](#implementation)
      * [Step 1: _Version1: Building the chat application inside the container_](#step-1-_version1-building-the-chat-application-inside-the-container_)
        * [Validation](#validation)
      * [Step 2: _Version1: Building the Spring application inside the container_](#step-2-_version1-building-the-spring-application-inside-the-container_)
        * [Validation](#validation-1)
      * [Step 3: _Version 2: chat server built on the host_](#step-3-_version-2-chat-server-built-on-the-host_)
        * [Validation](#validation-2)
      * [Step 4: _Version 2: Spring Boot built on the host_](#step-4-_version-2-spring-boot-built-on-the-host_)
        * [Validation](#validation-3)
      * [Step 5: _Version 3: Multi-stage build for Chat Server_](#step-5-_version-3-multi-stage-build-for-chat-server_)
        * [Builder stage](#builder-stage)
        * [Runtime stage](#runtime-stage)
        * [Validation](#validation-4)
      * [Step 6: _Version 3: Multi-stage build for Spring boot_](#step-6-_version-3-multi-stage-build-for-spring-boot_)
        * [Builder stage](#builder-stage-1)
        * [Runtime stage](#runtime-stage-1)
        * [Validation](#validation-5)
    * [Last considerations](#last-considerations)
      * [Observe how build choices affect image size and layer composition: Version 1 and 2](#observe-how-build-choices-affect-image-size-and-layer-composition-version-1-and-2)
        * [Version 1: Build inside the container](#version-1-build-inside-the-container)
          * [Chat server](#chat-server)
          * [Springboot application](#springboot-application)
        * [Version 2: Build on the host](#version-2-build-on-the-host)
          * [Chat server](#chat-server-1)
          * [Springboot application](#springboot-application-1)
        * [Comparison: Version 1 vs Version 2](#comparison-version-1-vs-version-2)
      * [Monitoring Container Resource Usage in real time](#monitoring-container-resource-usage-in-real-time)
        * [Running the Containers](#running-the-containers)
    * [Summary of part 1 of CA4 - Docker Images and Containers](#summary-of-part-1-of-ca4---docker-images-and-containers)
  * [Using Docker to create a two-container development environment for running Building REST Services with Spring app](#using-docker-to-create-a-two-container-development-environment-for-running-building-rest-services-with-spring-app)
    * [Initial Setup](#initial-setup-1)
    * [Analysis of the problem](#analysis-of-the-problem-1)
    * [Design of the solution](#design-of-the-solution-1)
    * [Implementation](#implementation-1)
      * [Step 1: _Docker Compose configuration_](#step-1-_docker-compose-configuration_)
        * [Configuring networks and volumes](#configuring-networks-and-volumes)
        * [Services](#services-1)
          * [db](#db)
          * [web](#web)
          * [Health checks](#health-checks)
          * [Final compose.yaml file](#final-composeyaml-file)
      * [Step 2: _Database container setup_](#step-2-_database-container-setup_)
      * [Step 3: _Application container setup_](#step-3-_application-container-setup_)
      * [Step 4: _Validation and testing_](#step-4-_validation-and-testing_)
      * [Step 5: _Image publication_](#step-5-_image-publication_)
    * [Summary of part 2 of CA4 - Using Docker to create a two-container development environment for running Building REST Services with Spring app](#summary-of-part-2-of-ca4---using-docker-to-create-a-two-container-development-environment-for-running-building-rest-services-with-spring-app)
* [Chapter 2 - An overview of alternative containerization tools](#chapter-2---an-overview-of-alternative-containerization-tools)
  * [Alternative containerization tools compared to Docker](#alternative-containerization-tools-compared-to-docker)
    * [Podman (2018)](#podman-2018)
      * [Podman features](#podman-features)
      * [Extended functionality](#extended-functionality)
      * [vs Docker](#vs-docker)
    * [containerd + nerdctl (2017)](#containerd--nerdctl-2017)
      * [containerd + nerdctl features](#containerd--nerdctl-features)
      * [Extended functionality](#extended-functionality-1)
      * [vs Docker](#vs-docker-1)
    * [CRI-O (2016)](#cri-o-2016)
      * [CRI-O features](#cri-o-features)
      * [Extended functionality](#extended-functionality-2)
      * [vs Docker](#vs-docker-2)
    * [LXD (2008)](#lxd-2008)
      * [Podman features](#podman-features-1)
      * [Extended functionality](#extended-functionality-3)
      * [vs Docker](#vs-docker-3)
    * [Singularity / Apptainer (2015/2021)](#singularity--apptainer-20152021)
      * [Apptainer features](#apptainer-features)
      * [Extended functionality](#extended-functionality-4)
      * [vs Docker](#vs-docker-4)
  * [Situations where containerization tools might be used](#situations-where-containerization-tools-might-be-used)
  * [Design of solutions with alternative virtualization tools](#design-of-solutions-with-alternative-virtualization-tools)
    * [Podman](#podman)
      * [Using Podman to create separate images and containers](#using-podman-to-create-separate-images-and-containers)
      * [Using Podman to create a containerized environment for running Building REST Services with Spring app](#using-podman-to-create-a-containerized-environment-for-running-building-rest-services-with-spring-app)
    * [containerd + nerdctl](#containerd--nerdctl)
      * [Using containerd to create separate images and containers](#using-containerd-to-create-separate-images-and-containers)
      * [Using containerd to create a containerized environment for running Building REST Services with Spring app](#using-containerd-to-create-a-containerized-environment-for-running-building-rest-services-with-spring-app)
    * [LXD](#lxd)
      * [Using LXD to create separate images and containers](#using-lxd-to-create-separate-images-and-containers)
      * [Using LXD to create a containerized environment for running Building REST Services with Spring app](#using-lxd-to-create-a-containerized-environment-for-running-building-rest-services-with-spring-app)
    * [Summary](#summary)
* [Chapter 3 - Podman](#chapter-3---podman)
  * [What is Podman?](#what-is-podman)
    * [Architecture](#architecture)
    * [Security model](#security-model)
    * [Integration, process and lifecycle management](#integration-process-and-lifecycle-management)
    * [Networking](#networking)
    * [Volumes and bind mounts](#volumes-and-bind-mounts-1)
      * [Drivers](#drivers)
      * [Named volumes](#named-volumes)
      * [Bind mounts](#bind-mounts)
    * [Systemd](#systemd)
    * [Performance differences](#performance-differences)
    * [Quick comparison: Docker vs Podman](#quick-comparison-docker-vs-podman)
  * [How does Podman Work?](#how-does-podman-work)
    * [Step 1: Image handling](#step-1-image-handling)
    * [Step 2: Container setup](#step-2-container-setup)
    * [Step 3: Runtime execution](#step-3-runtime-execution)
      * [Restart policy](#restart-policy)
  * [Main Podman Commands](#main-podman-commands)
      * [Podman machine initialization](#podman-machine-initialization)
      * [Container lifecycle](#container-lifecycle)
      * [Access and interaction](#access-and-interaction)
      * [Image management](#image-management-1)
      * [Podman Compose](#podman-compose)
      * [Pod and Kubernetes-related commands](#pod-and-kubernetes-related-commands)
      * [Resource and system management](#resource-and-system-management)
      * [Version and help](#version-and-help)
  * [Installing and setting up Podman and Podman Compose](#installing-and-setting-up-podman-and-podman-compose)
  * [A Typical Podman project layout](#a-typical-podman-project-layout)
  * [Images, build and run containers](#images-build-and-run-containers)
    * [Podman machine](#podman-machine)
  * [Using Podman to create separate images and containers](#using-podman-to-create-separate-images-and-containers-1)
    * [Initial Setup](#initial-setup-2)
    * [Analysis of the problem](#analysis-of-the-problem-2)
    * [Design of the Solution](#design-of-the-solution-2)
    * [Implementation](#implementation-2)
      * [Identifying differences between Podman and Docker](#identifying-differences-between-podman-and-docker)
        * [Identified difference #1: Build stage](#identified-difference-1-build-stage)
        * [Identified difference #2: Architecture and security](#identified-difference-2-architecture-and-security)
        * [Identified difference #3: Networking](#identified-difference-3-networking)
        * [Identified difference #4: Integration](#identified-difference-4-integration)
          * [Inside podman's VM](#inside-podmans-vm)
  * [Summary of part1-alt of CA4](#summary-of-part1-alt-of-ca4)
  * [Using Podman to create a two-container development environment for running Building REST Services with Spring app](#using-podman-to-create-a-two-container-development-environment-for-running-building-rest-services-with-spring-app)
    * [Initial setup](#initial-setup-3)
    * [Analysis of the problem](#analysis-of-the-problem-3)
    * [Design of the Solution](#design-of-the-solution-3)
    * [Implementation](#implementation-3)
      * [Identifying differences between Podman and Docker](#identifying-differences-between-podman-and-docker-1)
        * [Identified difference #4: compose](#identified-difference-4-compose)
          * [podman-compose](#podman-compose-1)
          * [podman compose](#podman-compose-2)
          * [Comparison](#comparison-)
        * [Identified difference #5: Bind mounts and volumes](#identified-difference-5-bind-mounts-and-volumes)
          * [Running containers with mounts](#running-containers-with-mounts)
          * [Inspecting mounts](#inspecting-mounts)
          * [Testing persistence](#testing-persistence)
          * [Removing containers](#removing-containers)
        * [Analysing network implementation](#analysing-network-implementation)
  * [Summary of part2-alt of CA4](#summary-of-part2-alt-of-ca4)
* [Conclusion and self-evaluation](#conclusion-and-self-evaluation)

<hr style="height:2px; background-color:navajowhite;">

# Before everything - What are containers?

Very succinctly, containers are isolated environments that package an application with everything it needs to run (code, libraries, dependencies, and configuration) so it behaves the same regardless of where it is executed. Because each container runs in isolation, one application cannot interfere with another, which makes development, testing, and deployment much more reliable and predictable.

While containers share the host operating system kernel, they remain independent of one another. Unlike virtual machines, which emulate a full operating system on virtualized hardware, containers avoid this extra layer. As a result, they are significantly lighter, start much faster, and allow many applications to run on the same host without the additional resource cost of running multiple operating systems.

**So, why is this so important in software development?**

Modern applications are rarely built as a single monolithic program anymore. Instead, they are often made up of multiple independent components, following microservices or distributed architectures. Each of these components needs to be developed, deployed, and scaled on its own, which can quickly become tricky with traditional deployment methods.

Using full virtual machines for each component is possible, but it introduces several drawbacks. Virtual machines are heavy, slow to start, and each one needs its own operating system, consuming a lot of resources. This increases resource usage and can also introduce dependency conflicts and inconsistencies between development, testing, and production environments. Setting everything up manually is time-consuming and prone to errors.

Containers were created to solve these problems. They provide lightweight, isolated environments that bundle an application with all its dependencies, ensuring consistency across environments while allowing each service to be scaled independently.

Despite their advantages, containers are not a universal solution. Because they share the host kernel, their isolation is generally weaker than that of virtual machines. Security and stability therefore depend heavily on correct configuration and host system management. For some workloads, traditional virtualization may still be more appropriate.

The diagram below visually compares the architecture of virtual machines and containers, showing how applications are isolated and how system resources are used in each approach:

```
┌───────────────┐  ┌───────────────┐  ┌───────────────┐             ┌───────────────┐  ┌───────────────┐  ┌───────────────┐  
│     App 1     │  │     App 2     │  │     App 3     │             │     App 1     │  │     App 2     │  │     App 3     │
└───────────────┘  └───────────────┘  └───────────────┘             └───────────────┘  └───────────────┘  └───────────────┘
┌───────────────┐  ┌───────────────┐  ┌───────────────┐             ┌───────────────┐  ┌───────────────┐  ┌───────────────┐
│    Bins/Lib   │  │    Bins/Lib   │  │    Bins/Lib   │             │    Bins/Lib   │  │    Bins/Lib   │  │    Bins/Lib   │
└───────────────┘  └───────────────┘  └───────────────┘             └───────────────┘  └───────────────┘  └───────────────┘
┌───────────────┐  ┌───────────────┐  ┌───────────────┐             ┌─────────────────────────────────────────────────────┐
│               │  │               │  │               │             │                  Container Engine                   │
│   Guest OS    │  │   Guest OS    │  │   Guest OS    │             └─────────────────────────────────────────────────────┘
│               │  │               │  │               │             ┌─────────────────────────────────────────────────────┐
└───────────────┘  └───────────────┘  └───────────────┘             │                   Operating System                  │
┌─────────────────────────────────────────────────────┐             └─────────────────────────────────────────────────────┘
│                      Hypervisor                     │             ┌─────────────────────────────────────────────────────┐     
└─────────────────────────────────────────────────────┘             │                    Infrastructure                   │
┌─────────────────────────────────────────────────────┐             └─────────────────────────────────────────────────────┘
│                    Infrastructure                   │                   
└─────────────────────────────────────────────────────┘                                    CONTAINERS

                    VIRTUAL MACHINES
```

___

### Summary of Virtual Machine vs Containers

To summarize, the table below compares the main benefits and characteristics of virtual machines and containers:

| Feature                     | Virtual Machines                             | Containers                                  |
|-----------------------------|----------------------------------------------|---------------------------------------------|
| **Isolation**               | Strong, full OS-level isolation              | Process-level, share host OS kernel         |
| **Operating System**        | Each VM needs its own OS                     | Uses host OS, no separate OS needed         |
| **Resource Usage**          | Heavy, consumes CPU, memory, and storage     | Lightweight, minimal overhead               |
| **Startup Time**            | Slow (minutes)                               | Fast (seconds)                              |
| **Scalability**             | Limited by resource usage                    | High; many containers per host              |
| **Environment Consistency** | Can vary between VMs                         | Same environment across dev, test, prod     |
| **Best Use Cases**          | Multiple OSes, strong isolation, legacy apps | Microservices, CI/CD, cloud-native apps     |
| **Limitations**             | Heavy, slower to deploy                      | Weaker isolation, depends on host OS/kernel |

___

### Origins of Containers

The idea behind containers has existed in Linux systems for many years. Early technologies such as **chroot** restricted which parts of the filesystem an application could access. Later, **namespaces** allowed applications to have isolated views of system resources like processes and networking, while **control groups (cgroups)** introduced limits on CPU and memory usage. Together, these features made it possible to run multiple applications safely on the same host.

These low-level mechanisms eventually evolved into container platforms such as **LXC**, and later **Docker** (2013), which simplified the process of packaging, distributing, and running applications in a consistent and efficient way.

___

### The Core of Containers

Containers are only possible because of two powerful Linux kernel technologies: **namespaces and control groups (cgroups)**. These features provide the isolation and resource management that allow containers to be lightweight, safe, and efficient.

#### Namespaces

Namespaces are a Linux kernel feature that **isolates** what a process can see and interact with on the system. They create a “sandbox” for each container, allowing processes inside to behave as if they are running on a **separate machine**, even though they **share the host’s kernel**.

There are several types of namespaces used in containers:
- **PID namespace**: Each container has its own process ID space, so processes inside only see other processes in the same container. This allows multiple containers to run processes with the same PID without conflict;
- **Mount namespace (mnt)**: Provides a private view of the file system. Each container can have its own root directory and file system layout, **independent** of the host or other containers;
- **Network namespace (net)**: Gives containers their own network interfaces, IP addresses, and routing tables, isolating network traffic from other containers and the host;
- **UTS namespace**: Isolates host identifiers like hostnames and domain names, letting each container maintain its own system identity;
- **IPC namespace**: Separates inter-process communication resources such as message queues, semaphores, and shared memory, preventing interference between containers;
- **User namespace**: Maps container users to different host users, allowing processes to run as root inside the container without having root privileges on the host, which improves security.

Namespaces are fundamental to containers because they provide **process and resource isolation**. Without them, it would be impossible for multiple applications to run safely and independently on the same host.

#### Control Groups (cgroups)

Control groups manage how much of the host’s resources each container can use. This makes it possible to run multiple containers efficiently on the same machine without one container interfering with others.

Cgroups can limit, prioritize, and monitor various resources:
- **CPU usage**: Guarantees that no single container monopolizes processing power;
- **Memory**: Prevents a container from using all available RAM and causing other containers or the host to crash;
- **Disk I/O**: Controls read and write speeds to storage, allowing fair access for all containers;
- **Network bandwidth**: Restricts network usage so one container cannot saturate the connection;
- **Process limits**: Caps the number of processes a container can create, improving stability and security.

By controlling resources in this way, cgroups provide predictable performance and prevent conflicts, which is essential for running multiple containers safely on the same host.

___

### Container Images and Environment Consistency

A container image is essentially a blueprint or template for an application, it contains the application code, libraries, dependencies, system tools, and configuration files the application needs to run. Images are immutable, meaning once built, they do not change, so every container created from it starts with the same exact environment.

When a container is started, it is a running **instance of the image**. Multiple containers can be launched from the same image, each running independently but sharing the same predefined environment. Container images can be stored in **registries** such as Docker Hub, private repositories, or cloud services, making them easy to distribute and deploy across different systems and teams.

Key advantages of container images:
- **Immutability**, the environment does not change unexpectedly;
- **Portability**, images can be run on any host with a compatible container engine;
- **Version control**, different versions of an image can be maintained, rolled back, or shared easily.

Because an image includes everything an application needs, a container behaves the same on a developer’s laptop, a testing server, or in production, reducing bugs caused by differences in operating systems, libraries, or configurations.

This consistency also makes environments **reproducible**. Developers can reliably recreate the same setup, making deployments more predictable and CI/CD pipelines smoother, while simplifying development, testing, and deployment workflows.

___

Now that are more familiar with what containers are, let's move on to our first tool!

<hr style="height:2px; background-color:navajowhite;">

# Chapter 1 - Docker

## What is Docker?

Docker (launched in 2013) brought containers into the mainstream by making them easy to **create, deploy, and manage**. Docker builds on the core ideas of Linux containerization, **namespaces, cgroups, and layered filesystems**, and adds a set of tools and standards that make containers accessible to developers and operations teams.

Docker allows developers to package an application together with all of its dependencies into a container image. This image can then be run as a container on any system that has **Docker installed**, guaranteeing environment consistency across development, testing, and production. By automating the building, distribution, and execution of containers, Docker removes much of the complexity that previously made containerization challenging.

Together, these features make Docker a powerful platform for modern application development, enabling rapid deployment, environment consistency, and scalability while reducing the friction traditionally associated with virtual machines or manual setup.

___

## How does Docker work?

Docker can be understood by focusing on three key aspects, each highlighting a crucial part of its functionality:
- **Docker Architecture** – Understanding how the client, daemon, and registries work together;
- **Docker Images** – How applications are packaged, versioned, and reused;
- **Docker Containers** – How containers are created, configured, run, and managed at runtime.

Together, these areas reveal how Docker builds, distributes, and runs applications efficiently, a foundation to explore and master!

### Docker architecture

```                                                            
 ┌────────────────────┐    ┌───────────────────────────────────────────────┐    ┌─────────────────────┐
 │  Client            │    │   Docker Host                                 │    │   Registry          │
 │                    │    │                                               │    │                     │
 │  ┌──────────────┐  │    │   ┌───────────────┐        ┌───────────────┐  │    │   ┌─────────────┐   │
 │  │  Docker run  │--│----│-->│ Docker daemon │------->│    Images     │  │    │   │ Images      │   │
 │  └──────────────┘  │    │   │               │        │               │  │    │   │             │   │
 │                    │    │   │               │        │               │  │    │   │             │   │  
 │                    │    │   │               │        │               │  │    │   │             │   │  
 │  ┌──────────────┐  │    │   │               │        │               │  │    │   │             │   │
 │  │ Docker build │--│----│-->│               │------->│               │<-│----│---│             │   │
 │  └──────────────┘  │    │   │               │        └───────────────┘  │    │   │             │   │
 │                    │    │   │               │                │          │    │   │             │   │
 │                    │    │   │               │                v          │    │   │             │   │
 │                    │    │   │               │        ┌───────────────┐  │    │   │             │   │
 │                    │    │   │               │        │  Containers   │  │    │   │             │   │
 │                    │    │   │               │        └───────────────┘  │    │   │             │   │  
 │  ┌──────────────┐  │    │   │               │                           │    │   │             │   │
 │  │ Docker pull  │--│----│-->│               │---------------------------│----│-->│             │   │
 │  └──────────────┘  │    │   └───────────────┘                           │    │   └─────────────┘   │
 │                    │    │                                               │    │   ┌─────────────┐   │                
 │                    │    │                                               │    │   │  Extensions │   │                
 │                    │    │                                               │    │   └─────────────┘   │                
 │                    │    │                                               │    │   ┌─────────────┐   │
 │                    │    │                                               │    │   │   Plugins   │   │
 │                    │    │                                               │    │   └─────────────┘   │
 └────────────────────┘    └───────────────────────────────────────────────┘    └─────────────────────┘                                                 
```

Docker follows a client–server architecture, separating the tools used to control containers from the components that actually run them. This design makes container management flexible, scalable, and easy to automate.

At the core of this architecture are two main components: the **Docker Client** and the **Docker Daemon**, which communicate with each other through a well-defined API.

#### Docker Engine

The Docker Engine runs on the host machine and is responsible for creating and managing containers. It includes the **Docker Daemon (dockerd)**, which runs in the background and handles containers, images, networks, and storage. The engine relies on operating system features such as **namespaces and cgroups** to isolate processes and manage resource usage efficiently.

####  Docker Client

Users interact with Docker through the Docker Client, most commonly via the Command-Line Interface (CLI), though programmatic access through APIs is also supported. When a command such as `docker build`, `docker run`, or `docker pull` is executed, the client sends a request to the **Docker Daemon**, which carries out the action. The client can connect to a Docker daemon running on the **same machine** or on a remote host, making it easy to manage containers in different environments.

The Docker Client and Docker Daemon communicate through a **REST API**, which allows commands from the client to be executed by the daemon. For local setups, this communication typically happens over **UNIX sockets** (the default on Linux and macOS), while **TCP network interfaces** are used for remote connections. This API approach makes Docker highly flexible and easy to integrate with automation tools, orchestration systems, and CI/CD pipelines.

#### Docker Images

Docker images are read only templates that define an application and its runtime environment. They bundle code, dependencies, and configuration into reusable layers. Images act as blueprints for containers and can be versioned and shared through registries.

#### Docker Registries

Docker registries store and distribute images. Public registries like Docker Hub (https://hub.docker.com) and private registries allow teams to share images and deploy the same application consistently across different environments.

Together, these components work as a unified system: the client handles user interaction, the daemon performs the core container operations, and registries provide image storage and distribution. By clearly separating these responsibilities, Docker stays lightweight, flexible, and well suited for automation and modern development workflows.

___

### Docker Images

With the foundational concepts of containers in place, we can now focus on Docker images, the building blocks that make containerized applications portable, consistent, and easy to manage.

We must think of a Docker image as a **blueprint for a container**. When an image is executed, it becomes a running **container**, an isolated, in-memory, live instance that  that runs independently while maintaining the environment defined by the image.

One of the most important aspects of Docker images is their **immutability**. Once an image is built, it cannot be changed. Any changes require creating a **new image from an updated Dockerfile**, which guarantees that the same image behaves consistently across development, testing, and production environments. This consistency is a core reason why containers have become so popular among developers and DevOps teams.

Images are composed of **layers**, with each layer representing changes to the filesystem, such as adding application code, installing packages, or modifying configuration files. Layers are **stacked sequentially**, and multiple images can **share common layers**, reducing storage requirements and speeding up downloads. This layered design also allows efficient caching, smaller updates, and faster builds, which is particularly valuable in CI/CD pipelines.

A Docker image is more than just our application code. It can package **binaries, libraries, system tools, configuration files, and even base OS components**, ensuring that containers run in a fully consistent environment, independent of the underlying host.

Finally, images are **versioned using tags**, which allows developers to maintain multiple versions, roll back to previous builds, or create variants for different environments such as development, staging, and production. This combination of immutability, layers, and versioning makes Docker images a powerful tool for building portable, reproducible, and efficient containerized applications.

In short, Docker images provide a reliable, standardized, and modular way to package and distribute applications. They form the foundation for reproducible environments, rapid deployment, and scalable containerized workflows.

___

Here’s a detailed diagram showing multiple containers created from the same image and with shared layers:

```
                   ┌─────────────────────────┐
                   │       Docker Image      │
                   │   (Blueprint for App)   │
                   └─────────────────────────┘
                                │
             ┌──────────────────┼──────────────────┐
             │                  │                  │
       ┌────────────┐    ┌────────────┐    ┌────────────┐
       │  Base OS   │    │ Libraries  │    │  App Code  │
       │            │    │ & Binaries │    │  & Config  │
       └────────────┘    └────────────┘    └────────────┘
             │                  │                  │
             └────────────── Layers ───────────────┘
                           (immutable)
                                │
                      Version Tags: v1.0, v1.1
                                │
       ┌────────────────────────┴─────────────────────────┐
       │             Running Containers (Instances)       │
       └────────────────────────┬─────────────────────────┘
              ┌─────────────────┴────────────────┐
              │                                  │
  ┌─────────────────────────┐       ┌──────────────────────────┐
  │       Container A       │       │        Container B       │
  │      (App running)      │       │       (App running)      │
  │ PID/Network/FS isolated │       │  PID/Network/FS isolated │
  └─────────────────────────┘       └──────────────────────────┘
              │                                  │
     Shares layers with image (Base OS, Libraries, App code)
              │                                  │
          Independent runtime state (logs, runtime data)
              │                                  │
              └─────── Same host OS kernel ──────┘
```

Containers A and B, run independently of the same image, sharing layers but maintaining separate runtime states. They share the host OS kernel but remain isolated in processes, network, and filesystem, combining efficiency, portability, and reliable isolation.

___

#### Dockerfile

A Dockerfile is a plain text file that contains a set of instructions to build a Docker image. Think of a Dockerfile as a **recipe** for Docker image!

Dockerfiles make **image creation repeatable, automated, and versionable**. Instead of manually installing software, copying files, or configuring environments every time we want a container, we write it once in a Dockerfile, and Docker handles the rest. This makes your builds repeatable, predictable, and easy to share.

___

##### How a Dockerfile works

When we run `docker build`, Docker reads our Dockerfile **line by line** and executes each instruction, creating a layer in the image for every step. These layers are stacked, cached, and reusable, which is why builds can be fast and efficient.

Dockerfiles can start very simple, with just a few instructions to run a basic application, and gradually evolve into more advanced setups. As projects grow, Dockerfiles can be extended into multi-stage builds, where intermediate images are used to compile or prepare artifacts while keeping the final image (last stage) small, clean, and optimized.

By default, Docker expects the file to be named Dockerfile, **with no file extension**. Using this name we can to run `docker build` without extra flags, since Docker automatically detects it.

In larger projects, it’s common to have multiple Dockerfiles for different use cases. These are usually named with clear conventions like Dockerfile.dev or development.Dockerfile. When using a non-default name, its necessary to specify the file with `-f` option in the `docker build` command.

___

##### Typical Dockerfile workflow

A Dockerfile is not just a random list of commands. It follows a clear and logical workflow, where each instruction builds on top of the previous one to gradually assemble a complete image.

Here are the most common type of instructions in a Dockerfile:
- `FROM <image>` specifies the base image to build upon, providing an operating system or runtime environment;
- `WORKDIR <path>` sets the working directory for subsequent commands, determining where files are copied and commands are executed;
- `COPY / ADD <host-path> <image-path>` – copies files from the host into the image; ADD can also extract archives automatically;
- `RUN <command>` executes commands during the build, such as installing dependencies, creating a new image layer for each execution;
- `ARG <name>[=<default-value>]` declares build-time variables for flexible configuration;
- `ENV <name> <value>` sets environment variables for build and runtime;
- `EXPOSE <port-number>` documents which ports the container intends to use;
- `CMD "<command>", "<arg1>"` specifies the default command to run when the container starts; this can be overridden at runtime;
- `VOLUME <path>` defines mount points for persistent or shared data.

This example shows a single stage workflow, setting a base image, copying the application, configuring environment variables, exposing ports, and defining the container’s default behavior to create a ready to run image:

```yaml
# base image
FROM ubuntu:22.04

#Environment setup
RUN apt-get update && apt-get install -y openjdk-17-jdk

# Sets working directory inside the container
WORKDIR /app

# Copies application file into the container
COPY target/myapp.jar ./myapp.jar

# Sets build-time argument
ARG APP_ENV=production

# Set environment variables
ENV APP_ENV=${APP_ENV}

# Expose the port the application listens on
EXPOSE 8080

# Default command to run the Java application
CMD ["java", "-jar", "myapp.jar"]

# Optional volume for persistent data
VOLUME /app/data
```

___

Now let’s explore the typical structure of a `Dockerfile`, breaking it down section by section.

___

Before starting, it’s recommended to add this line at the very top of the `Dockerfile`:

```yaml
# syntax=docker/dockerfile:1
```

This directive tells Docker which parser to use, ensuring instructions are interpreted consistently and enabling access to newer features, such as advanced caching and build secrets.

___

###### Base Image

The `FROM` instruction defines the starting point for a Docker image. It determines the operating system or runtime environment on which all subsequent commands in the Dockerfile are executed. Choosing the right base image is crucial because it influences the available tools, libraries, and overall size of the final image.

Docker images use the name:tag format, where the tag specifies a version or variant to ensure consistent builds.

Example:

```yaml
FROM ubuntu:22.04
```

A wide range of pre-built images is available on [Docker Hub](https://hub.docker.com/search), from OS distributions to language runtimes, allowing developers to start from a reliable environment instead of building from scratch.

___

###### Environment setup

The `RUN` instruction is used to configure the container environment during the build process. This can include installing system packages, libraries, or tools required by the application.

It’s usually best to combine related commands in a single `RUN` instruction using `&&`. This reduces the number of image layers, improves build efficiency, and ensures that if one command fails, the entire step stops, keeping the image clean.

For example:

```yaml
RUN apt-get update && apt-get install -y openjdk-17-jdk
```

Considerations:
- Commands run during the build are executed inside the container, not on the host;
- Each instruction adds a new immutable layer, so changes cannot modify previous layers;
- Combining multiple setup commands into a single `RUN` instruction can improve caching and reduce image size.

___

###### Coping files

The next step is to bring the application code and necessary files into the container. Docker provides two main instructions for this:

- `COPY` copies files or directories from the build context (local machine or project directory) into the image at the specified path;
- `ADD` can also copy files, but it has extra features. It can extract compressed archives automatically and download remote files.

Example:

```yaml
COPY target/myapp.jar ./myapp.jar
```

Considerations:
- Copied files become part of an immutable layer, included in all containers from the image;
- Docker only accesses files within the build context;
- Copy only what’s necessary to keep the image small and efficient, use **.dockerignore** to exclude extras;
- Avoid copying sensitive files, use environment variables or volumes instead.

___

###### Setting environment variables

Environment variables in a `Dockerfile` allow configuring containers dynamically and consistently. They provide a way to pass information into the container that can influence how applications run without hardcoding values.

**Build-time vs Runtime Variables**

- `ARG` defines variables that exist only during the image build. These are useful for passing versions, paths, or other build-specific settings. Values are provided with the `--build-arg` flag when building the image.
- `ENV` sets variables that persist in the final image and are available at runtime. Applications inside the container can use these variables to configure themselves.

Example:

```yaml
ARG APP_VERSION=1.0
ENV CONTAINER_VERSION=$APP_VERSION
CMD ["sh", "-c", "echo Container version: $CONTAINER_VERSION"]
```

Considerations:
- `ARG` provides values at build time and copy them into `ENV` if they are needed in the running container;
- `RUN` instructions access `ARG` variables during build, but `ENV` variables are available in `CMD` or `ENTRYPOINT` at runtime;
- `ARG` is for the builder, `ENV` is for the container.

___

###### Exposing ports

Containers, instances of the image, run in isolation, but many applications need to communicate with the outside world, such as web servers or APIs. Docker uses ports to control and document this access.

The `EXPOSE` instruction in a `Dockerfile` indicates which ports the container will listen on. This does not publish the ports automatically, it’s a way to document intended network access. Actual access is controlled at runtime using the `-p` or `--publish flag in docker run.

Example:

```yaml
EXPOSE 8080
```

___

###### Starting the application

The `CMD` instruction defines the default command that a container will execute when it starts. It determines what the container actually does once it’s running. Only the last `CMD` in a `Dockerfile` is considered, so it’s important to place it carefully at the end of the file.

`CMD` specifies the default command and arguments for the container. It can be overridden at runtime when using `docker run`.

Docker supports two forms of CMD:
- `Exec form` uses a JSON array to specify the program and its arguments. It avoids using a shell, which makes it handle signals better and work more reliably;
- `Shell form` runs the command through a shell. This allows using environment variables, but signal handling is less predictable.

Example:

```yaml
CMD ["java", "-jar", "myapp.jar"]
```

With this, when the container starts, the Java application runs immediately. Setting the CMD in the Dockerfile makes the image ready to run without extra commands.

___

###### Persisting Data

The `VOLUME` instruction declares a mount point for persistent or shared data. Containers are ephemeral by design, meaning any changes inside the container are lost when it stops or is removed. Volumes allow data to persist independently of the container lifecycle.

Example:

```yaml
VOLUME /app/data
```

Considerations:
- Data stored in volumes survives container restarts and deletions;
- Multiple containers can share the same volume, enabling data sharing;
- Volumes separate the application logic (image) from the data it uses.

___

A well structured Dockerfile combines:
- A solid base image for consistency;
- Environment setup and dependencies installed efficiently;
- Copying only necessary files to keep images lean;
- Environment variables for configurable, portable builds;
- Ports, CMD, ENTRYPOINT, and VOLUME to define how containers run and interact with the outside world;

___

#### Multi-stage builds

In many projects, a single Dockerfile can end up including all build tools, dependencies, and source code in the final image. While this works, it often produces large, bloated images that carry unnecessary weight and potential security risks. Multi-stage builds solve this problem by breaking the build into separate, focused stages.

A multi-stage build allows different stages in a Dockerfile to serve distinct purposes. For example, one stage can handle compiling the application or preparing assets, while the final stage contains only what is necessary to run the application in production. This separation keeps images **lightweight, efficient, and secure**.

Key advantages and techniques of multi-stage builds:

- Each stage can be named using the AS keyword. Later stages can selectively copy only the required artifacts from previous stages, making the Dockerfile easier to read and maintain;
- Only files needed for runtime are included in the final image. Build tools, caches, or test files are left behind;
- Docker caches layers per stage. If only the application code changes, dependency layers from earlier stages don’t need to be rebuilt;
- By leaving out compilers and unnecessary tools from the final image, only the essential runtime is included. This makes the container smaller, lighter, and safer to deploy in production;
- Multi-stage builds allow a single Dockerfile to handle development, testing, and production workflows. Each stage produces only what’s needed for that environment, eliminating extra scripts or configurations and making  CI/CD automated pipelines faster;
- Different base images can be used for each stage. For instance, a full image with all build tools can compile the application, while a minimal runtime image, such as alpine, runs the application. This ensures lightweight runtime containers while maintaining reliable builds.

Here’s a simplified example of a multi-stage Docker build. This example shows a multi-stage Docker build, using multiple `FROM` statements with `AS <stage-name>` to define stages. Later stages can copy artifacts from earlier ones using `COPY --from=<stage-name>`, allowing separation of the build environment from the final runtime, and producing a smaller, optimized, and secure final image.

```yaml
# Stage 1: Build Environment 
FROM maven:3.9.2-eclipse-temurin-17 AS builder
  # Install any additional build tools if necessary
RUN ...
  # Set working directory
WORKDIR /app
  # Copy source code into the container
COPY ./src ./src
COPY ./pom.xml ./
  # Build the application (compile, package, etc.)
RUN mvn clean package -DskipTests

# Stage 2: Runtime Environment
FROM openjdk:17-jdk-slim AS runtime
  # Set working directory for runtime
WORKDIR /app
  # Copy the built application artifact from the build stage
COPY --from=builder /app/target/myapp.jar ./myapp.jar
  # Set default command to run the application
CMD ["java", "-jar", "myapp.jar"]
```

This Dockerfile has two stages:
- **Build stage:** Uses a base image with the necessary build tools to compile the application. It installs dependencies, copies the source code, and runs the build commands.
- **Runtime stage:** Uses a lightweight runtime base image to run the application. It copies the compiled artifacts from the build stage and sets the container’s startup configuration with `CMD` or `ENTRYPOINT`.

___

With this, the next step is to see how these images become running applications. This is where containers come into play!

___

### Containers 

A container is a runtime, isolated **instance of a Docker image**. When an image is started with, Docker creates a container by adding writable layer on top of the image’s read only layers. This writable layer is where runtime data lives, such as logs, temporary files, and application state. When the container stops or is removed, this runtime layer is discarded unless data is explicitly stored in volumes.

Containers are isolated yet lightweight. Each container has its own process space, network stack, and filesystem view through Linux namespaces, while sharing the host operating system kernel.

In the previous chapter, we focused on defining instructions inside the Dockerfile. In this section, we will show how some of these settings can be configured at runtime, when starting the container, without changing the image itself.

___

#### Runtime Configuration

These settings are applied when a container is started, allowing behavior to be changed without modifying or rebuilding the image.

___

##### Publishing Ports

At runtime, ports can be published to expose services running inside a container. Applications listen on internal container ports, which remain inaccessible from the outside unless they are explicitly mapped when the container is started.

This enables:
- External access to applications such as web servers or APIs;
- Running multiple containers exposing the same internal port on different host ports;
- Controlled network exposure without changing the image.

Example:

```bash
docker run -p 8080:80 nginx
```
___

##### Volumes and Bind Mounts

At runtime, containers can attach storage from the host or Docker managed volumes to persist data beyond the container’s lifecycle. Mounts allow containers to store, share, and access files without including them in the image.

There are two main types, Bind mounts and Named volumes.

**Bind mounts** link a directory or file from the host into the container. The container sees the host’s files directly, and changes made inside the container are reflected on the host.

Example:

```bash
docker run -v /host/data:/app/data my-app
```

**Named volumes** store data independently of the host’s filesystem. They are useful for sharing data between containers or keeping it safe when containers are removed.

Example:

```bash
docker run -v app_data:/app/data my-app
```

___

##### Environment variables

Environment variables can be injected into a container at startup to configure its behavior dynamically.

At runtime, environment variables are commonly used to:
- Configure application behavior;
- Define environment-specific values;
- Pass secrets or connection details securely.

Example:

```bash
docker run -e APP_ENV=production my-app
```

___

### Docker Compose

While multi-stage builds focus on creating **efficient and lightweight images**, they do not define how **containers are started, configured, or connected at runtime**. This is where Docker Compose becomes essential.

Docker Compose is a tool that allows the definition and execution of one or more containers using a **single configuration file**. Instead of manually running multiple Docker commands to build images, start containers, map ports, and configure networking, Docker Compose centralizes all runtime configuration in a **declarative YAML file**(compose.yaml).

By using Docker Compose, the entire project can be built and started with a **single command**:

```bash
docker compose up --build
```

___

#### Compose vs Dockerfile

Although Docker Compose and Dockerfiles are often used together, they serve different purposes.

A Dockerfile describes how a **single image is built**. It contains low-level instructions. Its focus is on the **image itself**, not on how containers interact or run together.

A Docker Compose file, on the other hand, describes **how one or more containers are executed as an application**. It defines runtime configuration such as port mappings, environment variables, volumes, networks, and service dependencies. In many cases, a Compose file references a Dockerfile to build the image before running the container.

Another key difference is **readability and usability**. Dockerfiles use **imperative commands** and are focused on build steps, while Docker Compose uses a **declarative YAML format** that is easier to read and understand, when managing multiple containers or configuration options.

___

#### Lists and Maps

Docker Compose uses YAML as its configuration language, which supports two main types of structures: **maps** (key–value pairs) and **lists** (ordered sequences).

**Maps**

A map is a collection of key–value pairs, where each key is associated with a specific value. Maps are used when items need to be identified by name.

Example: enviroment variables

```yaml
environment:
  JAVA_HOME: /usr/lib/jvm
  SERVER_PORT: 59001
```

- `JAVA_HOME` and `SERVER_PORT` are keys, each mapped to a value.

**Lists**

A list, on the other hand, is an ordered sequence of values, where the position of each item matters or multiple items of the same type are needed. Lists are commonly used for sections like ports, volumes, or command arguments, where multiple entries are expected:

Example: port mappings

```yaml
ports:
  - "59001:59001"
  - "59002:59002"
```
- each entry is an individual element in the list.

___

#### Main Sections of a Compose File

The compose.yaml file is organized in three main sections: services, networks, and volumes. Each section defines an aspect of the application architecture and allows Docker Compose to manage the lifecycle, connectivity, and persistence of containers automatically.

##### Services

A service defines how a container should run, including which image to use, how it should be configured, and what resources it requires.

When the compose file is executed, each service results in **one or more running containers**, all managed as part of the same application. Services allow developers to model multiple containers as a single cohesive unit.

Each service can specify:
- build instructions or image: compose can build an image from a Dockerfile or pull a prebuilt image from a registry;
- runtime configuration: ports, environment variables, resource limits, command overrides;
- volumes: persistent storage or configuration files;
- dependencies: other services it depends on, ensuring the correct startup order.

___

##### Networks

Networks define how containers communicate with each other. By default, Docker Compose creates a private network for the application, where each service is automatically reachable by its **service name**.
This allows for a predictable, and efficient inter-service communication without manually configuring bridge networks or IP addresses.

Networks can be defined in the `compose.yaml` file to:
- keep different services separated when they don’t need to communicate to each other;
- decide which services can be accessed from outside the application;
- organize how multiple services communicate in larger applications.

___

##### Volumes

Volumes provide persistent storage for containers. Unlike ephemeral container storage, volumes are **not deleted when a container is removed**, it retains data, logs, or configuration across restarts.

Compose allows to define volumes globally and attach them to services. For example:

```yaml
volumes:
  chat-logs:
```

Volumes can then be mounted in a service:

```yaml
services:
  chat-server:
    volumes:
      - chat-logs:/app/logs
```

___

###### Volumes vs Bind Mounts

While both volumes and bind mounts provide persistent storage, they have important differences:

Volumes:
- managed by Docker;
- can be shared across containers;
- portable between hosts;
- recommended for production data.

Bind mounts:
- map a host directory directly into the container;
- changes on the host immediately reflect inside the container;
- useful for development, but less portable;
- can expose host system paths unintentionally, which may be a security risk.

___

## Main Docker commands

Now that we have a basic understanding of Docker, let’s explore what it can do.

Docker provides a set of commands to manage images, containers, and multi-container applications. These commands can be grouped into three main areas:

### Image Management

Commands for building, inspecting, and sharing Docker images:

- `docker build -t <image-name>:<tag> <path>` 
  - builds a Docker image from a `Dockerfile`;
- `docker images` 
  - lists all images available locally on the host;
- `docker rmi <image>` 
  - removes a local image from the host, fails if containers are using it;
- `docker inspect <image>` 
  - shows detailed metadata about an image;
- `docker pull <image>` 
  - downloads an image from a registry, like Docker Hub;
- `docker push <image>` 
  - uploads a local image to a registry.

___

### Container Management

#### Lifecycle 

These commands control the creation, starting, stopping, and removal of containers:

- `docker run <image>` 
  - creates a new container from the specified image and starts it immediately;
- `docker run -d <image>` 
  - creates and starts a container in detached mode (runs it in the background);
- `docker run -e <NAME>=<value> <image>` 
  - sets environment variables when starting a container;
- `docker run -v <volume-name>:<container-path> <image>` 
  - mounts a volume into the container for persistent storage;
- `docker volume create <volume-name>` 
  - creates a named volume on the host for use by containers;
- `docker volume ls`
  - lists all volumes on the host system;
- `docker start <container>`  
  - starts an existing, stopped container. Does not create a new container;
- `docker stop <container>` 
  - sends a termination signal to the container’s main process;
- `docker restart <container>` 
  - stops a container and then starts it again, preserving its configuration;
- `docker pause <container>` 
  - freezes all processes inside the container using kernel mechanisms;
- `docker unpause <container>` 
  - resumes execution of all processes in a paused container;
- `docker container rm <container>` 
  - permanently deletes a container and its runtime state (volumes not attached are lost).

___

#### Runtime 

These commands allow interaction with containers while they are running:

- `docker ps` 
  - displays a list of containers that are currently running;
- `docker ps -a` 
  - shows all containers on the system, including running, stopped, and exited containers;
- `docker exec <container> <command>` 
  - runs a command inside a running container;
- `docker attach <container>` 
  - shows real-time container output and allows interaction;
- `docker inspect <container>` 
  - returns data about the container’s configuration;
- `docker stats <container>` 
  - displays live statistics on CPU, memory, network, and disk usage;
- `docker port <container>` 
  - shows the mapping of container ports to host ports.

> Note: Some commands are explained in more detail in the [runtime configuration](#runtime-configuration) on Docker Containers.

___

### Multi-Container Orchestration (Docker Compose)

Commands for defining, running, and managing multi-container applications:

- `docker compose up` 
  - builds or rebuilds, starts, and attaches to containers defined in the `compose.yaml` file;
- `docker compose up -d` 
  - starts containers in detached mode;
- `docker compose down` 
  - stops and removes containers;
- `docker compose stop` 
  - stops running containers without removing them;
- `docker compose start` 
  - starts existing and stopped containers;
- `docker compose restart` 
  - restarts running containers;
- `docker compose build` 
  - builds or rebuilds images for services defined in the Compose file;
- `docker compose logs` 
  - displays logs from running services. The flag `-f` allows to follow logs live;
- `docker compose ps` 
  - lists the status of containers defined in the Compose file;
- `docker compose exec <service> <command>` 
  - runs a command inside a running container of a specific service;
- `docker compose config` 
  - validates and displays the effective configuration from the Compose file.

___

## Installing and setting up Docker

Before we can start using Docker, we need to make sure it’s installed on our system. Docker Desktop is the easiest way to get started on macOS, Windows, or Linux.

On macOS, the installation is straightforward using Homebrew:

```bash
brew install --cask docker
```

Alternatively, Docker can be installed by downloading it directly from the official website: https://www.docker.com/products/docker-desktop/.

After installation, start Docker Desktop and verify it by running:

```bash
docker --version
```

To confirm everything is working, run a test container:

```bash
docker run hello-world
```

Docker will download the image from Docker Hub if it’s not already present and run a container that prints a welcome message.

___

### A typical Docker project layout

A typical Docker project is centered around a `Dockerfile`, which defines how an image is built and how containers based on that image run. 

Depending on the application’s complexity, the project structure can range from very simple to more organized and modular.

#### Single container project (one Dockerfile)

For small apps, one container is enough, and everything can live in a single folder:

```bash
my-docker-project/
│
├── Dockerfile              # Image build instructions
├── .dockerignore           # Files to exclude from the build
└── README.md               # Project notes
```

Alternatively, for projects with different environments, multiple `Dockerfiles` can coexist in the same folder, each with a unique name to build the desired version easily:

```bash
my-docker-project/
│
├── Dockerfile.dev          # Dockerfile for development
├── Dockerfile.test         # Dockerfile for testing
├── Dockerfile.prod         # Dockerfile for production
├── .dockerignore           # Files to exclude from builds
└── README.md               # Project notes
```

This setup keeps the project organized and makes it easy to build images for different environments with commands like:

```bash
docker build -f Dockerfile.dev -t myapp:dev .
```

It’s necessary to specify the `Dockerfile` name.

___

#### Multi-container project (multiple services)

For more complex apps with multiple services (like a web server and a database), each service gets its own folder and Dockerfile. Docker Compose ties everything together:

```bash
my-docker-project/
│
├── compose.yml             # Starts and connects all containers
│
├── app/
│    └── Dockerfile         # Builds the application container
│
├── db/
│    └── Dockerfile         # Builds the database container
│
└── README.md
```

Each service has its own `Dockerfile`, and `Docker Compose` is used to run everything together with a single command. This keeps the project clean and makes it easier to manage, update, and scale.

No matter the size, the idea is the same: define the setup once and run it the same way everywhere.

___

## Using Docker to create separate images and containers

With a basic understanding of Docker, we can now apply it to a practical exercise. The goal of Part 1 of this assignment is to gain hands-on experience by building and running separate Docker images and containers for each CA2 application.

For this case study, the assignment will be developed in two parts, both should be developed using branches in Git. For a more comprehensive Git explanation, please refer back to CA1.

___

### Initial setup

Before we start building Docker images and running containers, we need to prepare our workspace. First, we create a dedicated folder `CA4/CA4-part1` in our repository to keep the assignment organized.

The next step is to initialize Docker for our project, by starting our Docker Desktop app and consequently the docker daemon (`dockerd`). Docker provides a convenient `docker init` command that generates all the necessary configuration files with sensible defaults.

The output should look like this:

```bash
docker init

Welcome to the Docker Init CLI!

This utility will walk you through creating the following files with sensible defaults for your project:
- .dockerignore
- Dockerfile
- compose.yaml
- README.Docker.md

Let's get started!
```

First, Docker explains what it will create a ready-to-use set of files for your project.

___

Then, it asks a few questions about our project setup:

```bash
? What application platform does your project use? Java
? What's the relative directory (with a leading .) for your app? .
? What version of Java do you want to use? 17
? What port does your server listen on? 8080
```

>Note: For this assignment, it’s recommended to follow these same answers.

The port is not important right now and we can change it later.

___

After the confirmation, Docker generates the files:

```bash
✔ Created → .dockerignore
✔ Created → Dockerfile
✔ Created → compose.yaml
✔ Created → README.Docker.md

→ Your Docker files are ready!
Review your Docker files and tailor them to your application.
Consult README.Docker.md for information about using the generated files.

! Warning → No build tools were found in the current directory. Maven (with the Maven Wrapper) is required to build your Java application with Docker Init. Set up Maven before running your application: https://maven.apache.org.

What's next?
Start your application by running → docker compose up --build
Your application will be available at http://localhost:8080
```

At this stage, Docker automatically generated `.dockerignore`, `Dockerfile`, `compose.yaml`, and `README.Docker.md`. 

>Note: For the assignment, we will **only need** the `Dockerfile`, **remove the other files**.

If any required build tools are missing, Docker issues a warning, indicating that the tools must be installed before building the application.

___

### Analysis of the problem

For this assignment, the goal is to gain practical experience with Docker by containerizing the applications developed in CA2, ensuring that the setup is consistent, automated, and reproducible. Specifically, the tasks include:

- Building separate Docker images for each application:
  - The chat application;
  - The Spring Boot REST service application.
  
- The assignment explores different approaches to building Docker images:
  - Build inside the container: The server is cloned and compiled entirely within the Docker image using a single Dockerfile;
  - Build on the host: The server is built on the host machine first, and the resulting artifact (JAR file) is copied into the Docker image;
  - Multi-stage builds: The build and runtime stages are separated to produce a smaller and more efficient final image;
  
- Additional tasks include:
  - Inspecting the images with docker history to understand how each command affects the image layers and overall size;
  - Monitoring container resource usage in real time (CPU, memory, network, and disk I/O) to evaluate performance and efficiency.

>Note: We did a deep analysis and work on Spring Boot and Rest service on our previous assignment, but just as a quick reminder: Spring Boot is a framework that simplifies building and running Java applications by providing embedded servers, automatic configuration, and pre-packaged dependencies. In this project, it hosts a REST service, which exposes application functionality over HTTP endpoints, allowing clients to interact with resources without directly accessing the database. 

___

### Design of the solution

To meet the requirements of this assignment, the solution is designed around the **containerization of the applications developed in CA2 using Docker**. The main objective is to ensure that both the chat server and the Spring Boot REST service can be built, deployed, and executed in a consistent, automated, and reproducible way, independently of the host system.

Rather than relying on a single approach, the solution explores **multiple Docker build strategies** in order to understand their trade-offs in terms of image size, build time, security, and runtime efficiency. These strategies include building inside the container, building on the host, and using multi-stage builds. **Each strategy is implemented and validated separately for both applications**.

>At this point we will assume that every new part of this class assignment will be managed in Git with its own branch, and we won't cover extended information about Git management.

For ease of implementation, we decided to divide the development of this assignment into several steps. We used GitHub's issues tool to create tasks and allocate them between the collaborators.

1. Version 1 – Build inside the container (Step 1 & 2):   

   1. Build: Set up full build environment inside container, download repo, and compile the application;
   2. Run: Start container with exposed ports, working directory, run build inside the container;
   3. Validation: Confirm container performs full build, launches server, and accepts  client requests.


2. Version 2 – Build on the host (Step 3 & 4):

   1. Build: Compile artifact on host, copy only the pre-built executable into a lightweight container;
   2. Run: Execute container with minimal runtime dependencies and mapped ports for external access;
   3. Validation: Check that container runs correctly, services are accessible, and image size is reduced.


3. Version 3 – Multi-stage builds (Step 5 & 6):

   1. Build: Separate build and runtime stages, one stage creates the artifact, the final stage keeps only what’s needed to run; 
   2. Run: Runtime stage executes artifact in a minimal image with only the required runtime dependencies;
   3. Validation: Check that container launches correctly, exposes ports, and achieves minimal image size and efficiency.

Time to roll up our sleeves, fire up the containers, and watch our apps spring to life!

___

### Implementation

In this implementation, all Dockerfiles are kept in a single directory and are given descriptive names that reflect their purpose.

Because of this choice, Docker commands must reference the Dockerfile name using the appropriate flags. This is important to keep in mind when following this tutorial.

The project structure looks like this:

```bash
CA4-part1/
│              
├── chatServer.Dockerfile                # Version1      
├── chatServerHostBuild.Dockerfile       # Version2     
├── chatServerMultiStage.Dockerfile      # Version3    
├── springBoot.Dockerfile                # Version1
├── springBootHostBuild.Dockerfile       # Version2     
└── springBootMultiStage.Dockerfile      # Version3
```

This structure makes it easier to compare different build strategies while keeping all files organized in one place.

___

#### Step 1: _Version1: Building the chat application inside the container_

In this first approach, the entire build process happens inside the Docker image. The container is responsible for fetching the source code, installing all required tools, and compiling and running the application.

This method guarantees that the build environment is fully self-contained and reproducible, since everything needed to build and run the server is defined in the Dockerfile.

Below is a section-by-section explanation of the `chatServer.Dockerfile`.

___

```yaml
# syntax=docker/dockerfile:1
FROM ubuntu:22.04
```
Defines the Dockerfile syntax and sets Ubuntu 22.04 as the base image. This provides a minimal Linux operating system on which all other `Dockerfile` instructions will run.

___

```yaml
RUN apt-get update && apt-get install -y git openjdk-17-jdk
```

First updates the package list and installs the required software.  
Git is required to clone the project repository, and `openjdk-17-jdk` provides the Java compiler and runtime needed to build and run the server. Both commands are combined to reduce the number of image layers.

___

```yaml
ARG TOKEN
ENV TOKEN=$TOKEN
```
Declares a build-time variable named `TOKEN`. This value is passed when building the image and is not hardcoded into the `Dockerfile`;  
Converts the build argument into an environment variable so it can be used by later commands during the image build process.

> Note: This is the same environment variable used in the others class assignments. 
> 
___

```yaml
RUN git clone "https://x-access-token:${TOKEN}@github.com/devops2526-1251995-1252009/devops2526-1251995-1252009.git"
```

The repository is downloaded directly into the container during the build, which means the application is compiled and executed entirely inside the image.

___

```yaml
WORKDIR /devops2526-1251995-1252009/CA2/CA2-part1/gradle_basic_demo
```  

Sets the working directory inside the container to the folder that contains the Gradle project. All following commands (including CMD) are executed from this location.

___

```yaml
Expose 59001
```
 
The application listens on port 59001. This does not publish the port by itself but signals which port should be mapped when the container is run, doubling up as documentation.

___

```yaml
CMD ["./gradlew", "runServer"]
```

Executes the command when the container starts. It uses the Gradle wrapper included in the project to build and run the server automatically.

___

After combining all the steps described above, the final `chatServer.Dockerfile` is as follows:

```yaml
# syntax=docker/dockerfile:1
FROM ubuntu:22.04

# install dependencies
RUN apt-get update && apt-get install -y git openjdk-17-jdk

# set env variable
ARG TOKEN
ENV TOKEN=$TOKEN

# clone repo
RUN git clone "https://x-access-token:${TOKEN}@github.com/devops2526-1251995-1252009/devops2526-1251995-1252009.git"

WORKDIR /devops2526-1251995-1252009/CA2/CA2-part1/gradle_basic_demo

EXPOSE 59001

CMD ["./gradlew", "runServer"]
```

___

With the `chatServer.Dockerfile` completed, the next step is to build the image and run a container to verify that the server starts correctly and can be accessed from the host.

___

##### Validation

First we need to build the Docker image. Since the `Dockerfile` has a custom name, it must be specified explicitly with `-f`:

```bash
docker build -f chatServer.Dockerfile --build-arg TOKEN=$TOKEN -t chatserver:1.0 .
```

Explanation:
- `--build-arg TOKEN=$TOKEN` passes the Git access token as a build-time argument;
- `-t chat-server:v1` tags the resulting image as chat-server:v1;
- `.` uses the current directory as the build context.

The output should look like this:

```bash
[+] Building 66.1s (12/12) FINISHED                                                        docker:desktop-linux
 => [internal] load build definition from chatServer.Dockerfile                                            0.0s
 => => transferring dockerfile: 475B                                                                       0.0s
 => resolve image config for docker-image://docker.io/docker/dockerfile:1                                  1.2s
 => [auth] docker/dockerfile:pull token for registry-1.docker.io                                           0.0s
 => CACHED docker-image://docker.io/docker/dockerfile:1@sha256:b6afd42430b15f2d2a4c5a02b919e98a525b785b1a  0.0s
 => => resolve docker.io/docker/dockerfile:1@sha256:b6afd42430b15f2d2a4c5a02b919e98a525b785b1aaff16747d2f  0.0s
 => [internal] load metadata for docker.io/library/ubuntu:22.04                                            1.5s
 => [auth] library/ubuntu:pull token for registry-1.docker.io                                              0.0s
 => [internal] load .dockerignore                                                                          0.0s
 => => transferring context: 2B                                                                            0.0s
 => [1/4] FROM docker.io/library/ubuntu:22.04@sha256:c7eb020043d8fc2ae0793fb35a37bff1cf33f156d4d4b12ccc7f  2.5s
 => => resolve docker.io/library/ubuntu:22.04@sha256:c7eb020043d8fc2ae0793fb35a37bff1cf33f156d4d4b12ccc7f  0.0s
 => => sha256:517f43312bfe3b4db0f0f031d8b6deb1aa5616b07fae71fa0d349f9ce451564f 27.38MB / 27.38MB           1.2s
 => => extracting sha256:517f43312bfe3b4db0f0f031d8b6deb1aa5616b07fae71fa0d349f9ce451564f                  1.2s
 => [2/4] RUN apt-get update && apt-get install -y git openjdk-17-jdk                                     30.1s
 => [3/4] RUN git clone "https://x-access-token:$TOKEN@github.com/devop  3.4s 
 => [4/4] WORKDIR /devops2526-1251995-1252009/CA2/CA2-part1/gradle_basic_demo                              0.0s 
 => exporting to image                                                                                    26.8s 
 => => exporting layers                                                                                   17.6s 
 => => exporting manifest sha256:00885bea0fac73c328eccd1212228bd1df6890e694d6f5b7f80ae30699d30909          0.0s 
 => => exporting config sha256:5ac26a3162e324a6810d7414b610ad608ff2d646505289fb09bb5e57dc9de1df            0.0s 
 => => exporting attestation manifest sha256:03229bfd69c79c236d3f698e508a69c0d74cce5ad72be7ad308dd86c83fb  0.0s
 => => exporting manifest list sha256:df087d230cfc26eb250bb5ec5fc794f01231f2e5b2eff7ce0ac1c2b4fd0cde54     0.0s
 => => naming to docker.io/library/chatserver:v1.0                                                         0.0s
 => => unpacking to docker.io/library/chatserver:1.0                                                       9.0s
```

>Note: Do not copy this output directly, the token is hardcoded here.

___

If a failure occurs, verify that the `Dockerfile` exists, the token is correct, and all necessary files are in place.

To remove an image and start fresh, the following command can be used:

```bash
docker rmi <image-name>
# or
docker rmi <ID/hash>
```

___

Docker caches each layer to **avoid rebuilding unchanged steps**. That explains the `CACHED` we see in the output.

A cached layer will be reused if:
- The Dockerfile instruction is the same;
- The files it depends on haven’t changed (build context).

**Important:** For example, if a previous layer contains an error from the repository, Docker might reuse that cached layer even after fixing the source. This could make the build fail or run the old code.

To avoid this, use the `--no-cache` flag when building, which forces Docker to rebuild all layers from scratch:

```bash
docker build --no-cache -f chatServer.Dockerfile --build-arg TOKEN=$TOKEN -t chatserver:1.0 .
```

___

After the build completes, we can verify that the image exists by running:
```bash
docker images
                                                                                            i Info →   U  In Use
IMAGE                  ID             DISK USAGE   CONTENT SIZE   EXTRA
chatserver:1.0         df087d230cfc       1.31GB          403MB        
```

This shows the image ID, total disk usage, and the size of the content, verifying that the image is ready to run containers.

___

Next, run a container from this image and map the container port to the host:

```bash
docker run -p 59001:59001 chatserver:1.0
```

This starts the server and makes it accessible on port 59001 of the host machine.

The output should look like this:

```bash
Downloading https://services.gradle.org/distributions/gradle-8.9-bin.zip
............10%.............20%.............30%.............40%.............50%.............60%.............70%.............80%.............90%.............100%

Welcome to Gradle 8.9!

Here are the highlights of this release:
 - Enhanced Error and Warning Messages
 - IDE Integration Improvements
 - Daemon JVM Information

For more details see https://docs.gradle.org/8.9/release-notes.html

Starting a Gradle Daemon (subsequent builds will be faster)

> Task :compileJava
> Task :processResources
> Task :classes

> Task :runServer
The chat server is running...
```

To connect to the chat server, run as client by executing the `runClient` gradle task. Let's open another terminal and run:

```bash
./gradlew runClient
```

>Note: Make sure you are in the project root folder where gradlew is located before running the command.

This will start the chat client and automatically prompt to enter a name:

Once connected, we can start sending messages directly through the client, no extra terminal commands needed! Great job!

___

#### Step 2: _Version1: Building the Spring application inside the container_

As this `Dockerfile` follows the same approach of step1, some instructions are similar to the `chatServer.Dockerfile` (base image, installing dependencies, setting the token). Those will not be repeated here.

We will focus on the instructions that differ or are specific to building and running the Spring Boot REST service.

___

```yaml
RUN git clone "https://x-access-token:${TOKEN}@github.com/devops2526-1251995-1252009/devops2526-1251995-1252009.git" && \
    cd devops2526-1251995-1252009 && \
    git switch CA2-part2
```

Clones the repository and switches to the branch containing the Spring Boot project.

___

```yaml
WORKDIR /devops2526-1251995-1252009/CA2/CA2-part2
```

Sets the working directory to the Spring Boot project folder. 

___

```yaml
RUN ./gradlew build
```
Compiles the project and generates the Spring Boot JAR file inside the container.

___

```yaml
EXPOSE 8080
```

Signals that the application listens on port 8080. 

___

```yaml
CMD ["java", "-jar", "build/libs/springBootDemo-0.1.0.jar"]
```
Runs the Spring Boot application using the generated JAR file when the container starts.

___

The final `springBoot.Dockerfile` is as follows:

```yaml
# syntax=docker/dockerfile:1
FROM ubuntu:22.04

# install dependencies
RUN apt-get update && apt-get install -y git openjdk-17-jdk

# set env variable
ARG TOKEN
ENV TOKEN=$TOKEN

# clone repo
RUN git clone "https://x-access-token:${TOKEN}@github.com/devops2526-1251995-1252009/devops2526-1251995-1252009.git" && \
    cd devops2526-1251995-1252009 && \
    git switch CA2-part2

WORKDIR /devops2526-1251995-1252009/CA2/CA2-part2

EXPOSE 8080

CMD ["./gradlew", "bootRun"]
```

___

##### Validation

First, let’s build the image by specifying the `Dockerfile` and the Git token variable:

```bash
docker build -f springBoot.Dockerfile --build-arg TOKEN=$TOKEN -t springboot:1.0 .
```

We should see output indicating that all steps completed successfully, ending with something like:

```bash
[+] Building 2.2s (12/12) FINISHED                                                         docker:desktop-linux
 => [internal] load build definition from chatServer.Dockerfile                                            0.0s
 => => transferring dockerfile: 475B                                                                       0.0s
 => resolve image config for docker-image://docker.io/docker/dockerfile:1                                  1.2s
 => [auth] docker/dockerfile:pull token for registry-1.docker.io                                           0.0s
 => CACHED docker-image://docker.io/docker/dockerfile:1@sha256:b6afd42430b15f2d2a4c5a02b919e98a525b785b1a  0.0s
 => => resolve docker.io/docker/dockerfile:1@sha256:b6afd42430b15f2d2a4c5a02b919e98a525b785b1aaff16747d2f  0.0s
 => [internal] load metadata for docker.io/library/ubuntu:22.04                                            0.6s
 => [auth] library/ubuntu:pull token for registry-1.docker.io                                              0.0s
 => [internal] load .dockerignore                                                                          0.0s
 => => transferring context: 2B                                                                            0.0s
 => [1/4] FROM docker.io/library/ubuntu:22.04@sha256:c7eb020043d8fc2ae0793fb35a37bff1cf33f156d4d4b12ccc7f  0.0s
 => => resolve docker.io/library/ubuntu:22.04@sha256:c7eb020043d8fc2ae0793fb35a37bff1cf33f156d4d4b12ccc7f  0.0s
 => CACHED [2/4] RUN apt-get update && apt-get install -y git openjdk-17-jdk                               0.0s
 => CACHED [3/4] RUN git clone "https://x-access-token:$TOKEN@github.co  0.0s
 => CACHED [4/4] WORKDIR /devops2526-1251995-1252009/CA2/CA2-part1/gradle_basic_demo                       0.0s
 => exporting to image                                                                                     0.1s
 => => exporting layers                                                                                    0.0s
 => => exporting manifest sha256:00885bea0fac73c328eccd1212228bd1df6890e694d6f5b7f80ae30699d30909          0.0s
 => => exporting config sha256:5ac26a3162e324a6810d7414b610ad608ff2d646505289fb09bb5e57dc9de1df            0.0s
 => => exporting attestation manifest sha256:dd1521e73e55f5317eef3b6cbd5af79d0d69d23a1a35f1853c0189a47bbc  0.0s
 => => exporting manifest list sha256:569700ad350dc5e1f8612e9597ee59ace1bc38b2c87505d1eb62e3dc1bda1546     0.0s
 => => naming to docker.io/library/springboot:1.0                                                          0.0s
 => => unpacking to docker.io/library/springboot:1.0                                                       0.0s
```

___

Image built! Now let’s run it. Map the container port to the host so we can access the service:

```bash
docker run -p 8080:8080 springboot:1.0
```

The server will start, downloading Gradle if necessary, compiling your code, and initializing Spring Boot. Look out for messages like:

```bash
Downloading https://services.gradle.org/distributions/gradle-8.3-bin.zip
............10%............20%.............30%............40%.............50%............60%.............70%............80%.............90%............100%

Welcome to Gradle 8.3!

Here are the highlights of this release:
 - Faster Java compilation
 - Reduced memory usage
 - Support for running on Java 20

For more details see https://docs.gradle.org/8.3/release-notes.html

Starting a Gradle Daemon (subsequent builds will be faster)
Calculating task graph as no configuration cache is available for tasks: bootRun
Path for java installation '/usr/lib/jvm/openjdk-17' (Common Linux Locations) does not contain a java executable
> Task :app:processResources
> Task :app:compileJava
> Task :app:classes
> Task :app:resolveMainClassName

> Task :app:bootRun

  .   ____          _            __ _ _
 /\\ / ___'_ __ _ _(_)_ __  __ _ \ \ \ \
( ( )\___ | '_ | '_| | '_ \/ _` | \ \ \ \
 \\/  ___)| |_)| | | | | || (_| |  ) ) ) )
  '  |____| .__|_| |_|_| |_\__, | / / / /
 =========|_|==============|___/=/_/_/_/
 :: Spring Boot ::                (v3.2.5)

2026-01-19T05:43:15.227Z  INFO 218 --- [           main] payroll.PayrollApplication               : Starting PayrollApplication using Java 17.0.17 with PID 218 (/devops2526-1251995-1252009/CA2/CA2-part2/app/build/classes/java/main started by root in /devops2526-1251995-1252009/CA2/CA2-part2/app)
2026-01-19T05:43:15.228Z  INFO 218 --- [           main] payroll.PayrollApplication               : No active profile set, falling back to 1 default profile: "default"
2026-01-19T05:43:15.504Z  INFO 218 --- [           main] .s.d.r.c.RepositoryConfigurationDelegate : Bootstrapping Spring Data JPA repositories in DEFAULT mode.
2026-01-19T05:43:15.522Z  INFO 218 --- [           main] .s.d.r.c.RepositoryConfigurationDelegate : Finished Spring Data repository scanning in 15 ms. Found 2 JPA repository interfaces.
2026-01-19T05:43:15.729Z  INFO 218 --- [           main] o.s.b.w.embedded.tomcat.TomcatWebServer  : Tomcat initialized with port 8080 (http)
2026-01-19T05:43:15.735Z  INFO 218 --- [           main] o.apache.catalina.core.StandardService   : Starting service [Tomcat]
2026-01-19T05:43:15.735Z  INFO 218 --- [           main] o.apache.catalina.core.StandardEngine    : Starting Servlet engine: [Apache Tomcat/10.1.20]
2026-01-19T05:43:15.757Z  INFO 218 --- [           main] o.a.c.c.C.[Tomcat].[localhost].[/]       : Initializing Spring embedded WebApplicationContext
2026-01-19T05:43:15.757Z  INFO 218 --- [           main] w.s.c.ServletWebServerApplicationContext : Root WebApplicationContext: initialization completed in 512 ms
2026-01-19T05:43:15.770Z  INFO 218 --- [           main] com.zaxxer.hikari.HikariDataSource       : HikariPool-1 - Starting...
2026-01-19T05:43:15.907Z  INFO 218 --- [           main] com.zaxxer.hikari.pool.HikariPool        : HikariPool-1 - Added connection conn0: url=jdbc:h2:file:./data/payrolldb user=SA
2026-01-19T05:43:15.908Z  INFO 218 --- [           main] com.zaxxer.hikari.HikariDataSource       : HikariPool-1 - Start completed.
2026-01-19T05:43:15.913Z  INFO 218 --- [           main] o.s.b.a.h2.H2ConsoleAutoConfiguration    : H2 console available at '/h2-console'. Database available at 'jdbc:h2:file:./data/payrolldb'
2026-01-19T05:43:15.970Z  INFO 218 --- [           main] o.hibernate.jpa.internal.util.LogHelper  : HHH000204: Processing PersistenceUnitInfo [name: default]
2026-01-19T05:43:16.001Z  INFO 218 --- [           main] org.hibernate.Version                    : HHH000412: Hibernate ORM core version 6.4.4.Final
2026-01-19T05:43:16.022Z  INFO 218 --- [           main] o.h.c.internal.RegionFactoryInitiator    : HHH000026: Second-level cache disabled
2026-01-19T05:43:16.186Z  INFO 218 --- [           main] o.s.o.j.p.SpringPersistenceUnitInfo      : No LoadTimeWeaver setup: ignoring JPA class transformer
2026-01-19T05:43:16.887Z  INFO 218 --- [           main] o.h.e.t.j.p.i.JtaPlatformInitiator       : HHH000489: No JTA platform available (set 'hibernate.transaction.jta.platform' to enable JTA platform integration)
2026-01-19T05:43:16.909Z  INFO 218 --- [           main] j.LocalContainerEntityManagerFactoryBean : Initialized JPA EntityManagerFactory for persistence unit 'default'
2026-01-19T05:43:17.047Z  WARN 218 --- [           main] JpaBaseConfiguration$JpaWebConfiguration : spring.jpa.open-in-view is enabled by default. Therefore, database queries may be performed during view rendering. Explicitly configure spring.jpa.open-in-view to disable this warning
2026-01-19T05:43:17.269Z  INFO 218 --- [           main] o.s.b.w.embedded.tomcat.TomcatWebServer  : Tomcat started on port 8080 (http) with context path ''
2026-01-19T05:43:17.274Z  INFO 218 --- [           main] payroll.PayrollApplication               : Started PayrollApplication in 2.218 seconds (process running for 2.424)
2026-01-19T05:43:17.532Z  INFO 218 --- [           main] payroll.LoadDatabase                     : Preloaded Employee{id=1, firstName='Bilbo', lastName='Baggins', role='burglar'}
2026-01-19T05:43:17.532Z  INFO 218 --- [           main] payroll.LoadDatabase                     : Preloaded Employee{id=2, firstName='Frodo', lastName='Baggins', role='thief'}
2026-01-19T05:43:17.537Z  INFO 218 --- [           main] payroll.LoadDatabase                     : Preloaded Order{id=1, description='MacBook Pro', status=COMPLETED}
2026-01-19T05:43:17.537Z  INFO 218 --- [           main] payroll.LoadDatabase                     : Preloaded Order{id=2, description='iPhone', status=IN_PROGRESS}
2026-01-19T05:43:32.468Z  INFO 218 --- [nio-8080-exec-1] o.a.c.c.C.[Tomcat].[localhost].[/]       : Initializing Spring DispatcherServlet 'dispatcherServlet'
2026-01-19T05:43:32.469Z  INFO 218 --- [nio-8080-exec-1] o.s.web.servlet.DispatcherServlet        : Initializing Servlet 'dispatcherServlet'
2026-01-19T05:43:32.473Z  INFO 218 --- [nio-8080-exec-1] o.s.web.servlet.DispatcherServlet        : Completed initialization in 4 ms
```

Success! The Spring Boot REST service is now running and can be accessed at http://localhost:8080 and ready to interact with.

___

#### Step 3: _Version 2: chat server built on the host_

In this approach, the server is **compiled on the host**, and only the resulting JAR is copied into the container. The container **does not need build tools**, which makes the image smaller and faster.

Main advantages of this approach:
- **Separation of build and runtime**: The host machine handles compilation, and the container only runs the application.
- **Faster builds**: Since there’s no need to install dependencies or compile inside the container, building the image is quicker.
- **Smaller image**: The container includes only the Java runtime and the pre-built JAR, keeping it lightweight.
- **Consistent results**: Using a pre-built JAR ensures that every container behaves the same way.
- **Best suited for production**: This approach is ideal for production or quick testing, while Version 1 is more suitable for development or CI environments where building inside the container is preferred.

Below is a section-by-section explanation of the `chatServerHostBuild.Dockerfile`.

___

```yaml
# syntax=docker/dockerfile:1
FROM alpine:3.20
```

Uses Alpine Linux 3.20 as the base image. Since Alpine is not based on Debian, some of its commands will be slightly different(`apt` vs `apk for ex.). This is something to always be aware of when we are constructing our dockerfiles.
Alpine is extremely lightweight (around 5 MB), which makes the final Docker image smaller and faster to download. Since this version only needs a Java runtime to run the pre-built JAR, a minimal base is sufficient.

___

```yaml
RUN apk update && apk add --no-cache openjdk17-jre
```

Installs OpenJDK 17 runtime only, **no compiler needed**:
- the JRE (Java Runtime Environment) is enough because the application has already been compiled into a JAR on the host;
- `--no-cache` ensures package indexes are not saved in the image, reducing its size.

___

```yaml
COPY ./basic_demo-0.1.0.jar .
```

Copies the pre-built JAR file into the container:
- The JAR must include all compiled classes and dependencies needed to run the server;
- By copying a ready-to-run JAR, the container doesn’t need to compile code or fetch dependencies.

___

```yaml
EXPOSE 59001
```

Declares that the server listens on port 59001. It **doesn’t publish the port** by itself,  the mapping happens with the `-p flag during docker run.

___

```yaml
CMD ["java", "-cp", "./basic_demo-0.1.0.jar", "basic_demo.ChatServerApp", "59001"]
```

Specifies the command to run the server inside the container:
- java invokes the Java runtime;
- `-cp ./basic_demo-0.1.0.jar` sets the classpath to the JAR file;
- `basic_demo.ChatServerApp` is the main class with the method that starts the server;
- `59001` is passed as a command-line argument to configure the server’s listening port.

___

Final `chatServerHostBuild.Dockerfile`:

```yaml
# syntax=docker/dockerfile:1
FROM alpine:3.20

# install dependencies
RUN apk update && apk add --no-cache openjdk17-jre

COPY ./basic_demo-0.1.0.jar .

EXPOSE 59001

CMD ["java", "-cp", "./basic_demo-0.1.0.jar", "basic_demo.ChatServerApp", "59001"]
```

This approach works well by separating build and runtime, using a small Alpine + JRE image, producing reproducible containers from the same JAR, simplifying the runtime, and suiting production or quick testing.

___

##### Validation

First, build the Docker image from the pre-built JAR:

```bash
docker build -f chatServerHostBuild.Dockerfile -t chatserver:2.0 .
```

Expected output:

```bash
[+] Building 3.6s (12/12) FINISHED                                                         docker:desktop-linux
 => [internal] load build definition from chatServerHostBuild.Dockerfile                                   0.0s
 => => transferring dockerfile: 310B                                                                       0.0s
 => resolve image config for docker-image://docker.io/docker/dockerfile:1                                  1.2s
 => [auth] docker/dockerfile:pull token for registry-1.docker.io                                           0.0s
 => CACHED docker-image://docker.io/docker/dockerfile:1@sha256:b6afd42430b15f2d2a4c5a02b919e98a525b785b1a  0.0s
 => => resolve docker.io/docker/dockerfile:1@sha256:b6afd42430b15f2d2a4c5a02b919e98a525b785b1aaff16747d2f  0.0s
 => [internal] load metadata for docker.io/library/alpine:3.20                                             0.6s
 => [auth] library/alpine:pull token for registry-1.docker.io                                              0.0s
 => [internal] load .dockerignore                                                                          0.0s
 => => transferring context: 2B                                                                            0.0s
 => [1/3] FROM docker.io/library/alpine:3.20@sha256:765942a4039992336de8dd5db680586e1a206607dd06170ff0a37  0.0s
 => => resolve docker.io/library/alpine:3.20@sha256:765942a4039992336de8dd5db680586e1a206607dd06170ff0a37  0.0s
 => [internal] load build context                                                                          0.0s
 => => transferring context: 1.88MB                                                                        0.0s
 => CACHED [2/3] RUN apk update && apk add --no-cache openjdk17-jre                                        0.0s
 => [3/3] COPY ./basic_demo-0.1.0.jar .                                                                    0.0s
 => exporting to image                                                                                     1.4s
 => => exporting layers                                                                                    0.1s
 => => exporting manifest sha256:1f34f744aafe694d60de315346d6a49c006a723cf6bd0d005f9cf344587a48c6          0.0s
 => => exporting config sha256:b7eb4365eb962c0354dc4dff877a655caa9511b5df7674922a1aa72783b2d95f            0.0s
 => => exporting attestation manifest sha256:aa53545aa2462a6387e89cea30693975a20bd38b4521f349ee1f3fcc4d4f  0.0s
 => => exporting manifest list sha256:eee8d43f350df00ac53adcb3763eff72b6a284df9dc4a1ea888a57b7454fc8d0     0.0s
 => => naming to docker.io/library/chatserver:2.0                                                          0.0s
 => => unpacking to docker.io/library/chatserver:2.0                                                       1.3s
 ```

Compared with Version 1, this build output is much shorter and cleaner, there are no Gradle downloads or compilation steps, and only the JAR copy step runs, making the build faster.

___

Now let’s run the container and map its port to the host:

```bash
docker run -p 59001:59001 chatserver:2.0
```

The output should be simple, indicating the server is running:

```bash
The chat server is running...
```

Nice and simple! No unnecessary logs, just a ready-to-use server.
___ 

To connect as a client, execute the Gradle task in a separate terminal:

```bash
./gradlew runClient
```

>Note: Make sure you are in the project root folder where gradlew is located before running the command.

This will start the chat client and automatically prompt you to enter a name:

Once connected, you can start sending messages directly through the client, no extra terminal commands needed! 

___

#### Step 4: _Version 2: Spring Boot built on the host_

This approach is similar to step 3, it is compiled on the host machine, producing a JAR file that is copied into a lightweight container. 

Since most sections are similar to the `chatServerHostBuild.Dockerfile`, so only the key differences will be explained.

Below is a section-by-section explanation of the `springBootHostBuild.Dockerfile`.

___

```yaml
COPY ./app-1.0.0.jar .
```

Copies the pre-built Spring Boot JAR into the container.

Note: Before building this image, the JAR must be created on the host using:

```bash
./gradlew bootJar
```

This creates a fully **executable JAR**: it includes all compiled classes, bundles all dependencies.

___

```yaml
EXPOSE 8080
```

Update the port 8080  the application listens on.

___

```yaml
CMD ["java", "-jar", "./app-1.0.0.jar"]
```

The `-jar` tells the JVM that the next argument is a JAR file to run as an executable application.

___

The final `springBootHostBuild.Dockerfile` file:

```yaml
# syntax=docker/dockerfile:1
FROM alpine:3.20

# install dependencies
RUN apk update && apk add --no-cache openjdk17-jre

COPY ./app-1.0.0.jar .

EXPOSE 8080

CMD ["java", "-jar", "./app-1.0.0.jar"]
```

___

##### Validation

First, let’s fire up our Spring Boot container using the host-built JAR:

```bash
docker build -f springBootHostBuild.Dockerfile -t springboot:2.0 .
```

We should see a clean and quick build output like this:

```bash
[+] Building 3.0s (12/12) FINISHED                                                         docker:desktop-linux
 => [internal] load build definition from springBootHostBuild.Dockerfile                                   0.0s
 => => transferring dockerfile: 259B                                                                       0.0s
 => resolve image config for docker-image://docker.io/docker/dockerfile:1                                  1.1s
 => [auth] docker/dockerfile:pull token for registry-1.docker.io                                           0.0s
 => CACHED docker-image://docker.io/docker/dockerfile:1@sha256:b6afd42430b15f2d2a4c5a02b919e98a525b785b1a  0.0s
 => => resolve docker.io/docker/dockerfile:1@sha256:b6afd42430b15f2d2a4c5a02b919e98a525b785b1aaff16747d2f  0.0s
 => [internal] load metadata for docker.io/library/alpine:3.20                                             0.7s
 => [auth] library/alpine:pull token for registry-1.docker.io                                              0.0s
 => [internal] load .dockerignore                                                                          0.0s
 => => transferring context: 2B                                                                            0.0s
 => [1/3] FROM docker.io/library/alpine:3.20@sha256:765942a4039992336de8dd5db680586e1a206607dd06170ff0a37  0.1s
 => => resolve docker.io/library/alpine:3.20@sha256:765942a4039992336de8dd5db680586e1a206607dd06170ff0a37  0.0s
 => [internal] load build context                                                                          0.5s
 => => transferring context: 51.31MB                                                                       0.5s
 => CACHED [2/3] RUN apk update && apk add --no-cache openjdk17-jre                                        0.0s
 => CACHED [3/3] COPY ./app-1.0.0.jar .                                                                    0.0s
 => exporting to image                                                                                     0.3s
 => => exporting layers                                                                                    0.0s
 => => exporting manifest sha256:b231c07cbfef3015986fdf3bcf5027634634d0fd75f5bd4408db7a6090a4dc67          0.0s
 => => exporting config sha256:46274c68f7e26c9429fa6d9baae3f3aeefaf9b5f4b7632f3fa127c00cbd821c0            0.0s
 => => exporting attestation manifest sha256:50837e2139918ac58deab7beafe2d6f17a3afa46814d6b7512dabe6faed3  0.0s
 => => exporting manifest list sha256:20850298797b10cbab9af2269d86050bb01b707f3b76f6acc37cc0ec1596e2c9     0.0s
 => => naming to docker.io/library/springboot:2.0                                                          0.0s
 => => unpacking to docker.io/library/springboot:2.0                                                       0.3s
```

No Gradle downloads or compilation steps here, just the pre-built JAR being copied into a lightweight container. Smooth and efficient!

___

Next, let’s bring our container to life and make it reachable from our host:

```bash
docker run -p 8080:8080 springboot:2.0               
```

Within moments, Spring Boot springs into action, initializing the embedded server. Check your logs for the familiar startup messages. It’s all systems go!

The Spring Boot REST service is running inside the container and is accessible at http://localhost:8080.

___

#### Step 5: _Version 3: Multi-stage build for Chat Server_

This approach uses a multi-stage Dockerfile to separate **build-time tasks** from **runtime tasks**. 

This is the preferable approach in many productions environments because it brings predictability on how we build our .jar files and simultaneously keeps our containers size small!

Instead of producing a single image that both builds and runs the application, the process is split into **two distinct stages**: builder and runtime.

This separation ensures that:
- build tools and credentials are not included in the final image;
- the runtime image remains minimal and secure;
- and each instruction appears only in the stage where it is logically required.

In this step, we focus on why the stages are separated, how instructions are organized, and what each stage consists.

___

##### Builder stage

```yaml
# syntax=docker/dockerfile:1

# stage 1 - build
FROM eclipse-temurin:17-jdk AS builder

# install git
RUN apt-get update && apt-get install -y git

# set env variable
ARG TOKEN
ENV TOKEN=$TOKEN

# clone repo
RUN git clone "https://x-access-token:${TOKEN}@github.com/devops2526-1251995-1252009/devops2526-1251995-1252009.git"

WORKDIR /devops2526-1251995-1252009/CA2/CA2-part1/gradle_basic_demo

RUN ./gradlew jar
```

The builder stage exists **exclusively to produce the application artifact**. It uses a JDK image because compilation, Gradle execution, and Git access are required.

Every instruction in this stage is related to building the application, getting the source code, setting up what is needed for the build.

This stage is **never intended** to run the chat server and **does not interact with the outside world**. For this reason:
- no ports are exposed;
- no startup command is defined, the container doesn’t start the server, it only produces the JAR;
- nothing produced here is executed, the app is compiled but not run;
- build tools and credentials are temporary;
- intermediate files are discarded, source code, caches, and build artifacts stay in this stage.

Once the JAR is created, the entire builder stage is discarded. Only the compiled artifact is passed to the next stage.

___

##### Runtime stage

```yaml
# stage 2 - Runtime
FROM alpine:3.20

RUN apk add --no-cache openjdk17-jre

COPY --from=builder /devops2526-1251995-1252009/CA2/CA2-part1/gradle_basic_demo/build/libs/basic_demo-0.1.0.jar .

EXPOSE 59001

CMD ["java", "-cp", "./basic_demo-0.1.0.jar", "basic_demo.ChatServerApp", "59001"]
```

The runtime stage creates the **final container image** that will actually run the chat server. It uses a minimal Alpine Linux image with only the Java Runtime Environment (JRE), **since the application is already built**.

All instructions in this stage are runtime-specific and focus on running the server and exposing it to external clients:
- `COPY` copies the compiled JAR from the builder stage;
- `EXPOSE 59001` opens the port so the chat server can communicate with the outside world;
- `CMD` starts the application and runs the chat server.

Unlike the builder stage, this stage interacts with the exterior and includes only what is needed to run the application efficiently and securely. The resulting image is small, lightweight, and ready for deployment.

___

The final `chatServerMultiStage.Dockerfile` file:

```yaml
# syntax=docker/dockerfile:1

# stage 1 - build
FROM eclipse-temurin:17-jdk AS builder

# install git
RUN apt-get update && apt-get install -y git

# set env variable
ARG TOKEN
ENV TOKEN=$TOKEN

# clone repo
RUN git clone "https://x-access-token:${TOKEN}@github.com/devops2526-1251995-1252009/devops2526-1251995-1252009.git"

WORKDIR /devops2526-1251995-1252009/CA2/CA2-part1/gradle_basic_demo

RUN ./gradlew jar

# stage 2 - Runtime
FROM alpine:3.20

RUN apk add --no-cache openjdk17-jre

COPY --from=builder /devops2526-1251995-1252009/CA2/CA2-part1/gradle_basic_demo/build/libs/basic_demo-0.1.0.jar .

EXPOSE 59001

CMD ["java", "-cp", "./basic_demo-0.1.0.jar", "basic_demo.ChatServerApp", "59001"]
```

___

##### Validation

Let’s bring our Chat Server to life!

We start by creating the Docker image from our multi-stage Dockerfile:

```bash
docker build -f chatServerMultiStage.Dockerfile --build-arg TOKEN=$TOKEN -t chatserver:3.0 .
```
What’s happening here:
- the builder stage compiles the application and produces the JAR;
- the runtime stage packages only what’s needed to run the server.

After a few seconds, you should see messages confirming that both stages completed successfully.

Next, we launch the chat server container and make it accessible from our host machine:

```bash
docker run -p 59001:59001 chatserver:3.0
```

You should see logs indicating the server is up and running:

```bash
The chat server is running...
```

Time to make some magic happen – let’s connect a client to our running server!

Execute the gradle task to connect to the server:

```bash
./gradlew runClient
```

If you see messages being sent and received, congratulations your server is fully operational!

___

#### Step 6: _Version 3: Multi-stage build for Spring boot_

Welcome to the final stretch!

In this step, we apply the same multi-stage Docker approach used for the Chat Server.

Everything about separating build and runtime, discarding build tools, and keeping a lightweight, secure runtime image is the same as Step 5.  Here, we only focus on the Spring Boot specifics.

___

##### Builder stage

```yaml
# syntax=docker/dockerfile:1

# stage 1 - build
FROM eclipse-temurin:17-jdk AS builder

# install git
RUN apt-get update && apt-get install -y git

# set env variable
ARG TOKEN
ENV TOKEN=$TOKEN

# clone repo
RUN git clone "https://x-access-token:${TOKEN}@github.com/devops2526-1251995-1252009/devops2526-1251995-1252009.git"  && \
    cd devops2526-1251995-1252009 && \
    git switch CA2-part2

WORKDIR /devops2526-1251995-1252009/CA2/CA2-part2/app

RUN ../gradlew bootJar
```

- this stage exists only to produce the JAR;
- JDK is required for compilation, Gradle execution, and dependency resolution;
- git is installed to fetch the application code from the CA2-part2 branch;
- once the JAR is built, everything else (source code, caches, build tools) is discarded, nothing leaks into the runtime image;
- no ports are exposed and the container does not run the app here, this is purely a construction stage.

At the end of this stage, the build stage is successfully completed, the Spring Boot application is compiled into a runnable JAR.
___

##### Runtime stage

```yaml
# stage 2 - Runtime
FROM alpine:3.20

RUN apk add --no-cache openjdk17-jre

COPY --from=builder /devops2526-1251995-1252009/CA2/CA2-part2/app/build/libs/app-1.0.0.jar .

EXPOSE 8080

CMD ["java", "-jar", "./app-1.0.0.jar"]
```

- the runtime stage uses a minimal Alpine image to keep the final container small and secure;
- only OpenJDK 17 JRE is installed, since the application is already compiled;
- `COPY --from=builder` brings in only the Spring Boot JAR, excluding source code, build tools, and variables;
- `EXPOSE 8080` documents and enables access to the application’s HTTP;
- `CMD` runs the application with `java -jar`.

The container now contains only what is strictly required to run the Spring Boot service, exposing the correct port and starting instantly.

___

The final `springBootMultiStage.Dockerfile` file:
```yaml
# syntax=docker/dockerfile:1

# stage 1 - build
FROM eclipse-temurin:17-jdk AS builder

# install git
RUN apt-get update && apt-get install -y git

# set env variable
ARG TOKEN
ENV TOKEN=$TOKEN

# clone repo
RUN git clone "https://x-access-token:${TOKEN}@github.com/devops2526-1251995-1252009/devops2526-1251995-1252009.git"  && \
    cd devops2526-1251995-1252009 && \
    git switch CA2-part2

WORKDIR /devops2526-1251995-1252009/CA2/CA2-part2/app

RUN ../gradlew bootJar

# stage 2 - Runtime
FROM alpine:3.20

RUN apk add --no-cache openjdk17-jre

COPY --from=builder /devops2526-1251995-1252009/CA2/CA2-part2/app/build/libs/app-1.0.0.jar .

EXPOSE 8080

CMD ["java", "-jar", "./app-1.0.0.jar"]
```

___

##### Validation

Now comes the rewarding part, seeing everything come together!

First, the Docker image is built using the `springBootMultiStage.Dockerfile` file:

```bash
docker build -f springBootMultiStage.Dockerfile --build-arg TOKEN=$TOKEN -t springboot:3.0 .
```

With the image ready, the container can now be launched:

```bash
docker run -p 8080:8080 springboot:3.0
```
As the container starts, Spring Boot initializes its embedded web server and loads the application.

The Spring Boot REST service is running inside the container and is accessible at http://localhost:8080/employees.

___

Mission accomplished!

With the final validation complete, the containerization journey comes to a successful close. What started as source code is now a **repeatable, portable, and production-ready system.**

___


#### Step 7: _Image publication_

Great! Our images and containers are running smoothly, so it’s time to share them on Docker Hub.

First we need to log in to Docker Hub:

```bash
docker login
```

Since Docker already has my credentials, it returned a success message:

```bash
Authenticating with existing credentials... [Username: marcelosiro]

i Info → To login with a different account, run 'docker logout' followed by 'docker login'


Login Succeeded
```

Next, we need to tag our images for Docker Hub.

Before tagging, let’s check the list of available local images:

```bash
docker image ls
                                                                              i Info →   U  In Use
IMAGE            ID             DISK USAGE   CONTENT SIZE   EXTRA 
chatserver:1.0   e20261d3b188       1.31GB          403MB        
chatserver:2.0   8321903a5484        287MB         73.9MB        
chatserver:3.0   e7077a2455bf        287MB         73.9MB        
springboot:1.0   7aa4458a69b7       1.31GB          403MB       
springboot:2.0   9da620057e0f        381MB          118MB        
springboot:3.0   092e141d9384        381MB          118MB        

```

Next, let's tag our images!

```bash
docker tag chatserver:1.0 marcelosiro/chatserver:1.0
docker tag chatserver:2.0 marcelosiro/chatserver:2.0
docker tag chatserver:3.0 marcelosiro/chatserver:3.0
docker tag springboot:1.0 marcelosiro/springboot:1.0
docker tag springboot:2.0 marcelosiro/springboot:2.0
docker tag springboot:3.0 marcelosiro/springboot:3.0
```

And now, all we have to do is to push the images to Docker Hub:

```bash
docker push marcelosiro/chatserver:1.0
docker push marcelosiro/chatserver:2.0
docker push marcelosiro/chatserver:3.0
docker push marcelosiro/springboot:1.0
docker push marcelosiro/springboot:2.0
docker push marcelosiro/springboot:3.0
```

Each `docker push` uploads the specified image, so you need to run it separately for every image you want to publish:

```bash
docker push marcelosiro/chatserver:1.0
The push refers to repository [docker.io/marcelosiro/chatserver]
4f4fb700ef54: Pushed 
517f43312bfe: Pushed 
d6a03873f9e5: Pushed 
c802c73e483a: Pushed 
cd54c79ccf4a: Pushed 
1.0: digest: sha256:e20261d3b188b9f526657b4bcf7254283b6cb2df2cd1436960364e9705eefb6f size: 856
```

Success! All of our images are now available [here](https://hub.docker.com/r/marcelosiro/springboot) and [here](https://hub.docker.com/r/marcelosiro/chatserver).

___

### Last considerations

This final section connects the dots. We look at how different build approaches affect image size and layer composition, and then validate those choices by observing real-time container behavior.

Let’s get into it!

#### Observe how build choices affect image size and layer composition: Version 1 and 2

The way we structure a Docker build has a direct impact on both image size and the number and nature of layers. Every instruction in a `Dockerfile` for example: `RUN`, `COPY`, `ADD`, `ENV`, etc, creates a new layer.

The contents of that layer are stored permanently in the image, which means that anything added, even temporarily, contributes to the final image size unless it is explicitly removed in the same layer.

We chose just to analyse the differences between version 1 and 2. Version 3 (the multistage build), should be very similar to version 2 (the host build), with the only difference being the origin of the copy of the .jar file (which, in version 3's case would come from the intermediary build image). In fact, assuming that we manually correctly built our .jar files, the image size should be exactly the same between version 2 and 3, since those dockerfiles parts are in every way similar.

Here’s a look at our current images:

```bash
docker images
i Info →   U  In Use
IMAGE            ID             DISK USAGE   CONTENT SIZE   EXTRA
chatserver:1.0   90abacfe4eb2       1.31GB          403MB        
chatserver:2.0   3812f2423bb1        287MB         73.9MB        
springboot:1.0   e53f3140565d       1.31GB          403MB        
springboot:2.0   3115084be34c        381MB          118MB            
```  
Already, the difference is striking, and we haven’t even looked under the hood yet.

___

To analyze the layer composition and see how build choices affect size and efficiency, we can use:

```bash
docker history <container>
```

This command reveals which steps created each layer and how much they contribute to the overall image size, critical for optimizing builds.

___

##### Version 1: Build inside the container

###### Chat server

```bash
docker history chatserver:1.0
IMAGE          CREATED       CREATED BY                                      SIZE      COMMENT
90abacfe4eb2   6 days ago    CMD ["./gradlew" "runServer"]                   0B        buildkit.dockerfile.v0
<missing>      6 days ago    EXPOSE [59001/tcp]                              0B        buildkit.dockerfile.v0
<missing>      6 days ago    WORKDIR /devops2526-1251995-1252009/CA2/CA2-…   4.1kB     buildkit.dockerfile.v0
<missing>      6 days ago    RUN |1 TOKEN=*******************************…   54.5MB    buildkit.dockerfile.v0
<missing>      6 days ago    ENV TOKEN=**********************************…   0B        buildkit.dockerfile.v0
<missing>      6 days ago    ARG TOKEN=**********************************…   0B        buildkit.dockerfile.v0
<missing>      6 days ago    RUN /bin/sh -c apt-get update && apt-get ins…   778MB     buildkit.dockerfile.v0
<missing>      2 weeks ago   /bin/sh -c #(nop)  CMD ["/bin/bash"]            0B        
<missing>      2 weeks ago   /bin/sh -c #(nop) ADD file:643ece0a7a3a6026f…   79.1MB    
<missing>      2 weeks ago   /bin/sh -c #(nop)  LABEL org.opencontainers.…   0B        
<missing>      2 weeks ago   /bin/sh -c #(nop)  LABEL org.opencontainers.…   0B        
<missing>      2 weeks ago   /bin/sh -c #(nop)  ARG LAUNCHPAD_BUILD_ARCH     0B        
<missing>      2 weeks ago   /bin/sh -c #(nop)  ARG RELEASE                  0B        
```

###### Springboot application

```bash
docker history springboot:1.0
IMAGE          CREATED       CREATED BY                                      SIZE      COMMENT
e53f3140565d   5 days ago    CMD ["./gradlew" "bootRun"]                     0B        buildkit.dockerfile.v0
<missing>      5 days ago    EXPOSE [8080/tcp]                               0B        buildkit.dockerfile.v0
<missing>      5 days ago    WORKDIR /devops2526-1251995-1252009/CA2/CA2-…   4.1kB     buildkit.dockerfile.v0
<missing>      5 days ago    RUN |1 TOKEN=*******************************…   53.3MB    buildkit.dockerfile.v0
<missing>      5 days ago    ENV TOKEN=**********************************…   0B        buildkit.dockerfile.v0
<missing>      5 days ago    ARG TOKEN=**********************************…   0B        buildkit.dockerfile.v0
<missing>      6 days ago    RUN /bin/sh -c apt-get update && apt-get ins…   778MB     buildkit.dockerfile.v0
<missing>      2 weeks ago   /bin/sh -c #(nop)  CMD ["/bin/bash"]            0B        
<missing>      2 weeks ago   /bin/sh -c #(nop) ADD file:643ece0a7a3a6026f…   79.1MB    
<missing>      2 weeks ago   /bin/sh -c #(nop)  LABEL org.opencontainers.…   0B        
<missing>      2 weeks ago   /bin/sh -c #(nop)  LABEL org.opencontainers.…   0B        
<missing>      2 weeks ago   /bin/sh -c #(nop)  ARG LAUNCHPAD_BUILD_ARCH     0B        
<missing>      2 weeks ago   /bin/sh -c #(nop)  ARG RELEASE                  0B        
```

___

The image contains both the full build environment and source code, making it very large (~1.3 GB).

Each build step creates its own layer, resulting in a deep and complex layer stack. 

While this approach maximizes reproducibility and is ideal for development or testing, the runtime image carries unnecessary build tools, caches, and source code, which increases the attack surface and slows deployment.

___

##### Version 2: Build on the host

###### Chat server

```bash
docker history chatserver:2.0
IMAGE          CREATED        CREATED BY                                      SIZE      COMMENT
3812f2423bb1   6 days ago     CMD ["java" "-cp" "./basic_demo-0.1.0.jar" "…   0B        buildkit.dockerfile.v0
<missing>      6 days ago     EXPOSE [59001/tcp]                              0B        buildkit.dockerfile.v0
<missing>      6 days ago     COPY ./basic_demo-0.1.0.jar . # buildkit        1.88MB    buildkit.dockerfile.v0
<missing>      2 weeks ago    RUN /bin/sh -c apk update && apk add --no-ca…   202MB     buildkit.dockerfile.v0
<missing>      3 months ago   CMD ["/bin/sh"]                                 0B        buildkit.dockerfile.v0
<missing>      3 months ago   ADD alpine-minirootfs-3.20.8-aarch64.tar.gz …   9.49MB    buildkit.dockerfile.v0
```

###### Springboot application

```bash
docker history springboot:2.0
IMAGE          CREATED        CREATED BY                                      SIZE      COMMENT
3115084be34c   2 weeks ago    CMD ["java" "-jar" "./app-1.0.0.jar"]           0B        buildkit.dockerfile.v0
<missing>      2 weeks ago    EXPOSE [8080/tcp]                               0B        buildkit.dockerfile.v0
<missing>      2 weeks ago    COPY ./app-1.0.0.jar . # buildkit               51.3MB    buildkit.dockerfile.v0
<missing>      2 weeks ago    RUN /bin/sh -c apk update && apk add --no-ca…   202MB     buildkit.dockerfile.v0
<missing>      3 months ago   CMD ["/bin/sh"]                                 0B        buildkit.dockerfile.v0
<missing>      3 months ago   ADD alpine-minirootfs-3.20.8-aarch64.tar.gz …   9.49MB    buildkit.dockerfile.v0
```

___

Most of the large build related layers are gone because compilation occurs outside the container. The layer structure is clean and shallow, which reduces image size (~287 MB for chat server, ~381 MB for Spring Boot) and speeds up pulls and deployments.

Security improves because only the runtime and application code are included, build tools, caches, variables and source code are excluded.

The trade-off is a slight reduction in reproducibility, as the host environment now affects the build.

___

##### Comparison: Version 1 vs Version 2

| Feature / Aspect      | Version 1 – Build inside Container                                   | Version 2 – Build on Host                         |
|-----------------------|----------------------------------------------------------------------|---------------------------------------------------|
| **Build Approach**    | Build and compile inside container with all tools and source code.   | Compile on host, copy only JAR into container.    |
| **Layer Composition** | Deep layers for each step, includes build tools, caches, and source. | Shallow layers, only runtime + JAR.               |
| **Image Size**        | Large (~1.3 GB)                                                      | Small (~287 MB chat server, ~381 MB Spring Boot). |
| **Runtime Env**       | Includes JDK, Git, Gradle, and caches.                               | Minimal: only JRE and JAR.                        |
| **Security**          | Higher risk: source code, build tools, ARGs included.                | Lower risk: only runtime + JAR.                   |
| **Reproducibility**   | High: full build environment in container.                           | Medium: depends on host build setup.              |
| **Deployment**        | Slower to transfer and start due to size.                            | Fast: lightweight image.                          |
| **Maintenance**       | heavy layers remain                                                  | Simple, fewer layers, easier updates.             |
| **Use Case**          | Dev and testing, reproducible builds.                                | Production and CI/CD, efficient and secure.       |

Version 1 maximizes reproducibility and convenience for development by keeping the full build environment inside the container. However, it produces large, monolithic images with unnecessary layers that increase the attack surface and slow deployments.

Version 2 prioritizes efficiency, security, and deployability by separating build and runtime. Only the runtime environment and the compiled JAR are included, resulting in smaller, cleaner, and faster-to-deploy images suitable for production.

___

#### Monitoring Container Resource Usage in real time

To evaluate the efficiency of each Docker build approach, we monitored CPU, memory, network, and disk I/O usage for all three Chat Server and Spring boot application versions running side by side.

##### Running the Containers

Each container must be launched with a unique name and port mapping to avoid conflicts and allow direct comparison:

```bash
docker run -d --name chatserver_v1 -p 59001:59001 chatserver:1.0
docker run -d --name chatserver_v2 -p 59002:59001 chatserver:2.0
docker run -d --name chatserver_v3 -p 59003:59001 chatserver:3.0

docker run -d --name springboot_v1 -p 8081:8080 springboot:1.0
docker run -d --name springboot_v2 -p 8082:8080 springboot:2.0
docker run -d --name springboot_v3 -p 8083:8080 springboot:3.0
```

Explanation:
- `-d` runs the container in detached mode (background execution):
- `--name chatserver_v1` assigns a readable name to the container.

For each container started a unique ID is printed.

With all versions running simultaneously, we can directly observe their behavior under identical conditions.

___

Docker’s built-in monitoring tool was then used to track resource usage in real time:

```bash
docker stats chatserver_v1 chatserver_v2 chatserver_v3 springboot_v1 springboot_v2 springboot_v3
```

This command provides a live view of CPU usage, memory consumption, network traffic, disk I/O, and process count for each container.

```bash
CONTAINER ID   NAME            CPU %     MEM USAGE / LIMIT     MEM %     NET I/O         BLOCK I/O        PIDS 
d407be594fee   chatserver_v1   1.40%     745.3MiB / 3.827GiB   19.02%    139MB / 213kB   73.1MB / 160MB   128 
c0bc4eb85945   chatserver_v2   0.14%     66.03MiB / 3.827GiB   1.68%     1.29kB / 126B   1.84MB / 422kB   20 
b010d20ae300   chatserver_v3   0.14%     98.91MiB / 3.827GiB   2.52%     1.57kB / 126B   43.5MB / 487kB   20 
54e0b96dc818   springboot_v1   1.82%     972.6MiB / 3.827GiB   24.82%    197MB / 510kB   2.1MB / 313MB    236 
c1db71b32e81   springboot_v2   0.24%     239.4MiB / 3.827GiB   6.11%     998B / 126B     46MB / 242kB     47 
e766579f1205   springboot_v3   0.27%     240.5MiB / 3.827GiB   6.14%     872B / 126B     40.4MB / 201kB   47
```

The results speak for themselves:Version 1 uses much more memory and runs more processes because it includes the full build environment inside the container. 

In contrast, Versions 2 and 3 are significantly lighter, running only what is needed to execute the application.

Version 3 is especially effective because it keeps the image small and efficient while still using a controlled and repeatable build process, without sacrificing reproducibility .

>Note: Stop and remove when you are done.

```bash
docker stop <container's name>
docker rm <container's name>
```

___

### Summary of part 1 of CA4 - Docker Images and Containers

Throughout this assignment, we:
- Containerized both the Chat Server and the Spring Boot REST application using Docker, enabling independent builds and execution from the host system;
- Implemented and compared three Docker build strategies: building inside the container, building on the host, and multi-stage builds, designing separate Dockerfiles to clearly evaluate each approach;
- Utilized Alpine-based runtime images and JRE-only containers to reduce image size, improve deployment efficiency, and minimize security exposure;
- Applied multi-stage builds to fully separate build-time and runtime environments, eliminating build tools and credentials from final images while maintaining reproducibility;
- Built, tagged, and ran multiple container versions simultaneously using proper naming conventions and port mappings, validating service availability from the host;
- Inspected image layers using docker history and monitored real-time container resource usage with docker stats to analyze storage, performance, CPU/memory usage, I/O, and process counts across versions;
- Observed that Version 1 was resource-intensive, while Versions 2 and 3 remained lightweight and efficient, with multi-stage builds (Version 3) providing the optimal balance of efficiency, security, and reproducibility for production.

Next up, Part 2 awaits!

<hr style="height:2px; background-color:navajowhite;">

## Using Docker to create a two-container development environment for running Building REST Services with Spring app

Building on the first part of this assignment, this section demonstrates how to automate a more complex Docker setup with two containers: one for the Spring Boot application (web) and another for an H2 database (db), ensuring that the database information persists after the containers are rebooted or destroyed.

The goal is to provide a fully functional, containerized development environment where both containers can communicate reliably while remaining independent. The setup covers container configuration via dockerfile, the compose.yaml orchestration file, health checks, and automated application deployment, all managed through Docker.

Each step is explained in detail, breaking down the configuration and provisioning processes to show how this containerized environment is built from the ground up.

___

### Initial Setup

Apart from starting docker desktop (that starts `dockerd`), we don't require any initial setup, as everything we need will be automated by Docker by using the compose.yaml file and additional dockerfiles.

___

### Analysis of the problem

This part of the assignment focuses on creating a **containerized environment using Docker**. The goal is to run the *Building REST Services with Spring* application in an isolated, reproducible, and portable setup that more closely reflects modern cloud-native deployment practices.

Instead of provisioning two separate virtual machines, **Docker Compose** is used to orchestrate two independent containers: one hosting the Spring Boot application (named **web**) and another running the H2 database server (named **db**). Although containers share the same host kernel, they remain logically isolated and communicate through a virtual Docker network, closely simulating a multi-service distributed system.

> **Note:** In previous assignments, we performed a detailed analysis of Spring Boot and REST services. As a brief reminder, **Spring Boot** is a framework that simplifies the development and execution of Java applications by providing embedded servers, automatic configuration, and dependency management. In this project, it is used to expose a REST API that allows clients to interact with application resources via HTTP, without directly accessing the database.

By default, Spring Boot uses an in-memory database, which is unsuitable for scenarios requiring persistence. To better reflect a real-world architecture, the H2 database is configured to run in server mode inside its own container, while the Spring Boot application connects to it remotely using JDBC. This separation reinforces the concept of service boundaries and enables independent lifecycle management of the application and database.

Inter-service communication is a key concern in this setup. Docker Compose provides automatic DNS-based service discovery, allowing the **web** container to resolve the **db** container by hostname (and vice versa). To ensure a reliable startup, a **health check** is configured for the database service, and the web application is only started once the database is fully operational. This avoids connection failures during initialization.

Persistence is another critical aspect of the solution. Since containers are ephemeral by nature, a **Docker volume** is attached to the database container to store the H2 database files outside the container’s filesystem. This guarantees that data is preserved across multiple container restarts, rebuilds, or updates, aligning the setup with production-ready persistence practices.

Configuration flexibility is achieved through the use of **Docker Compose environment variables**. Database connection details that are specified in an `application.properties` file, such as the JDBC URL, username, and password, will be injected into the Spring Boot application at runtime, decoupling configuration from the application code and enabling easy adaptation to different environments.

Finally, this assignment requires the **publication of both container images (web and db) to Docker Hub**, reinforcing best practices around image versioning, sharing, and reuse.

___

With a clear understanding of the problem and its constraints, we can now move on to designing the Docker-based solution using Docker Compose!

___

### Design of the solution

Let’s break down the requested task and our workflow into smaller parts, focusing on how to design, configure, and orchestrate a **container-based environment using Docker and Docker Compose** to run the Spring Boot application and the H2 database.

> At this point we will assume that every new part of this class assignment will be managed in Git with its own branch, and we won't cover extended information about Git management.

For ease of implementation, we decided to divide the development of this assignment into several steps. We used GitHub's issues tool to create tasks and allocate them between the collaborators.

For this section of the assignment, the issues will include:

2. Using Docker to create a two-container development environment for running Building REST Services with Spring app:

    1. Docker Compose configuration:
        1. Create a `compose.yaml` file defining two services: **web** (Spring Boot application) and **db** (H2 database server);
        2. Configure a dedicated Docker network (app_network) to allow communication between the containers using service names as hostnames;
        3. Configure a Docker volume (h2-data) to allow the persistent storage of information;
        4. Define service dependencies and introduce a health check on the database container so that the web service only starts after the database is ready;
        5. Define a health check on the **web** container to diagnose its correct operation.

    2. Database container setup:
        1. Create a `Dockerfile` for the database service;
        2. Automate the setup and configuration of the H2 database in server mode.

    3. Application container setup:
        1. Reuse the multi-stage `Dockerfile` used in part 1 for the Spring Boot application.

    4. Service orchestration and startup order:
        1. Configure a health check for the database service to confirm it is accepting connections;
        2. Use Docker Compose’s `depends_on` condition to ensure the **web** service only starts once the database is healthy;
        3. Validate that inter-service communication works correctly via Docker’s internal DNS resolution.

    5. Validation and testing:
        1. Run `docker compose up` to build and start both containers;
        2. Verify that the database container starts first and reaches a healthy state;
        3. Confirm that the Spring Boot application starts successfully without errors, is accessible at `http://localhost:8080`, and is diagnosed healthy;
        4. Execute a POST command to manipulate the database;
        4. Destroy the containers with `docker compose down` and restart them with `docker compose up` to verify the database's persistence.

    6. Image publication:
        1. Tag the **web** and **db** images appropriately;
        2. Publish both images to Docker Hub;

Great, we have our game strategy. On to implementation!

___

### Implementation

#### Step 1: _Docker Compose configuration_

Okay, let's start by creating our orchestration file for docker compose in the root of our working directory, `compose.yaml`:

```bash
touch compose.yaml
```

This file will be responsible for the entire orchestration of our two container setup. It will configure network and volumes and define each service according to their dockerfiles or images, network configuration, volumes, port forwarding, environment variables and healthchecks.

As we can already see, Docker compose uses YAML as it's scripting language. We already used YAML on class assignment 3 to configure Multipass VMs, but let's refresh on what YAML is:

> YAML (short for YAML Ain’t Markup Language) is a human-readable data serialization format. It’s widely used for configuration files because it’s simpler and cleaner than JSON or XML.
> YAML supports indentation to represent hierarchy (much like Python), lists, dictionaries (key-value pairs), strings, numbers and booleans.

Let's start defining our compose.yaml file!

##### Configuring networks and volumes

Docker is extremely forgiving in the way we configure certain things, and in the case of setting up a network and a volume to be used on our services is as simple as:

```yaml
networks:
  app_network:

volumes:
  h2-data:
```

And voilà! It was this easy.

Docker will automatically create a user-defined bridge network with automatic DNS support for the project (named `app_network` by us) that will allow our containers to communicate. It supports container name resolution and it is isolated for this specific project.

Similarly, we also declared a volume called `h2-data`, that has the objective of persisting our database data. This type of volume is automatically managed by Docker and is stored outside the container's writable layer, effectively decoupling the database data from the container's lifecycle. It's also worth noting that, unlike bind mounts, it is not tied to a specific host path and it is portable. Docker will take care of everything for us.

However, bind mounts can be extremely useful when setting up a containerized development environment. They are handy for development, since its files are easy to inspect and edit from the host. On the other hand, they are not portable, have host dependant paths, have the risk of permission issues and can accidentally overwrite container data.

In summary, bind mounts are not better or worse than docker volumes, but have different strengths in different roles. Horses for courses!

##### Services

Now it's time to configure our services. Services are the core building blocks of our application. It will define:

- Which image to run, or how to build it;
- How the container should be configured;
- How it connects to other containers;
- What resources, networks and volumes it uses.

Each service will result in one (or more) containers with the same configuration.

###### db

Let's start by defining our H2 server container service:

```yaml
services:

  db:
    build:
      context: ./db
    container_name: db
    networks:
      - app_network
    ports:
      - "9092:9092"
      - "8082:8082"
    volumes:
      - h2-data:/h2-data
    environment:
      - H2_TCP_PORT=9092
      - H2_BASE_DIR=/h2-data
```

Let's analyse the code in smaller chunks:

___

```yaml
  db:
```

`db:` defines a service named db and docker compose will create a container based on this service definition. This is also important for the DNS resolution, since this is the name that other containers will use to resolve DNS.

___

```yaml
    build:
      context: ./db
    container_name: db
```

This section tell docker compose to build an image for this service from the dockerfile present in the ./db directory.

The `container_name` assigns a fixed name to this container, and it will name it as such in Docker (instead of a random container name). This is optional, but it makes it easier when referencing scripts or logs.
___

```yaml
    networks:
      - app_network
```

This section connects this container to the app_network network. It allows other containers in the same network to communicate using the service names as DNS hostnames.

This step is important for our application, since makes it possible for the **web** container to access the H2 server in the **db** container.

___

```yaml
    ports:
      - "9092:9092"
      - "8082:8082"
```

In here we map the host's ports to the container ports:

- `"9092:9092"` maps the host port 9092 to the container port 9092 (which is used by the H2 database TCP server);
- `"8082:8082"` maps the host port 8082 to the container port 8082 (used by the H2 web console).

>Now, an important note: for our application to work **we do not need** to expose and map these ports. The containers can communicate between each-other without the need to expose the TCP port and H2 web console, and in truth, it would make our environment less exposed and consequently more secure.

The only reason we left these ports exposed is if we ever need to test or troubleshoot our server, we can do so from our host machine.

___

```yaml
    volumes:
      - h2-data:/h2-data
```

With this line of code we attach the already defined `h2-data` docker volume to the `/h2-data` directory inside the container.

The main objective of this code is to ensure persistent storage of the database files outside of the container's writable layer, independent of container restarts, rebuilds or destruction.

___

```yaml
    environment:
      - H2_TCP_PORT=9092
      - H2_BASE_DIR=/h2-data
```

Lastly, this is setting environment variables inside the container.

`H2_TCP_PORT=9092` configures the H2 database TCP server port and `H2_BASE_DIR=/h2-data` configures the base directory of H2 (where it will store its database files).

Environment variables allow configuration without modifying the Docker image itself.

___

This concludes the definition of the service for our **db** container. Let's move on to...

___

###### web

Let's now define our application container service:

```yaml
  web:
    build:
      context: ./web
      args:
        TOKEN: ${TOKEN}
    container_name: web
    networks:
      - app_network
    ports:
      - "8080:8080"   # REST services
    environment:
      - SPRING_DATASOURCE_URL=jdbc:h2:tcp://db:9092/./payroll
      - SPRING_DATASOURCE_USERNAME=sa
      - SPRING_DATASOURCE_PASSWORD=
      - SPRING_JPA_HIBERNATE_DDL_AUTO=update
```

Since we are already familiar with most of these building blocks, lets move one to the one that differ from our **db** container definition.

___

```yaml
  web:
    build:
      context: ./web
      args:
        TOKEN: ${TOKEN}
```

We already know that this section tells Docker compose to build the container image for this service. The only difference in definition is regarding the `args` section.

If we wanted to build this container without resorting to Docker compose, we would need to parse the build time argument "$TOKEN" (ex : `docker build -f springBoot.Dockerfile --build-arg TOKEN=$TOKEN -t sprinboot:1.0 .`)  to make sure that our container would have access, in this case, to our own GitHub token that would be used to clone our app from the remote repo.

So, this declaration in our compose.yaml file does exactly the same as in the `docker build --build-arg TOKEN=$TOKEN`, by setting a **build time** argument to our dockerfile.

___

```yaml
    environment:
      - SPRING_DATASOURCE_URL=jdbc:h2:tcp://db:9092/./payroll
      - SPRING_DATASOURCE_USERNAME=sa
      - SPRING_DATASOURCE_PASSWORD=
      - SPRING_JPA_HIBERNATE_DDL_AUTO=update
```

We already know that this section sets environment variables for our **web** container, and, following the same logic from before, it will define the database URL, username, password and database schema management for Spring boot.

Let's take a closer look to the database URL: `jdbc:h2:tcp://db:9092/./payroll`:

- `jdbc:h2` uses the H2 database driver;
- `tcp://db:9092/` connects via TCP to the db container (remember that we can use DNS in Docker compose networks?) on port 9092 (previously defined on the **db** service);
- `./payroll` is the name and location of the database inside the H2 container. Since we defined `/h2-data` as our base directory, the full path for our database will be `/h2-data/payroll`.

___

###### Health checks

In Docker Compose, health checks are used to determine whether a containerized service is fully ready to perform its intended function. Rather than simply verifying that the container is running, a health check executes a command at regular intervals to confirm that the service inside is responsive. This allows dependent services to wait until the container is healthy before starting, ensuring reliable startup order and preventing runtime errors. It's important to note that health checks are merely a diagnostic tool, even though we can set up dependencies according to their status.

That being said, let's implement some health checks on our services:

```yaml
services:

  db:
    build:
      context: ./db
    container_name: db
    networks:
      - app_network
    ports:
      - "9092:9092"
      - "8082:8082"
    volumes:
      - h2-data:/h2-data
    environment:
      - H2_TCP_PORT=9092
      - H2_BASE_DIR=/h2-data
    healthcheck:
      test: [ "CMD", "nc", "-z", "db", "9092" ]
      interval: 2s
      retries: 10

  web:
    build:
      context: ./web
      args:
        TOKEN: ${TOKEN}
    container_name: web
    depends_on:
      db:
        condition: service_healthy
    networks:
      - app_network
    ports:
      - "8080:8080"   # REST services
    environment:
      - SPRING_DATASOURCE_URL=jdbc:h2:tcp://db:9092/./payroll  #using db validates DNS behaviour
      - SPRING_DATASOURCE_USERNAME=sa
      - SPRING_DATASOURCE_PASSWORD=
      - SPRING_JPA_HIBERNATE_DDL_AUTO=update
    healthcheck:
      test: [ "CMD", "nc", "-z", "web", "8080"]  #using web validates DNS behaviour
      start_period: 15s
      interval: 10s
      timeout: 5s
      retries: 5
```
___

**db**

Lets breakdown what this means, and let's start by the **db** container's definition:

```yaml
    healthcheck:
      test: [ "CMD", "nc", "-z", "db", "9092" ]
      interval: 2s
      retries: 10
```

This block of code defines a health check for the **db** container.

The command that Docker runs to check the health of the container is a `nc -z db 9092`. This command basically asks *can I reach port 9092 inside the db container?*. If it does, it means that the TCP port of our H2 database is accessible and Docker will consider this service as healthy. If it fails, Docker will deem this container as unhealthy. Notice that we are also using the db name to reference our container. This health check also tests Docker's DNS capabilities.

>We understand that in a production environment, using `localhost` instead of `db` would be the safer alternative, since there is a possibility that the DNS service might not be ready by the time this health check is performed. But since we are also required to test DNS resolution in our conteinarized environment, we decided, acknowledging the academic context of this exercise, to include the containers names in the healthchecks to already test the DNS resolution. Further tests will be conducted afterwards to verify this that will require additional commands besides `compose up`.

The `interval` parameter will define how often will Docker run the nc command health check (every two seconds in this case), and `retries` defines how many times Docker will retry the health check before marking the container as unhealthy. So, we will try this command ten times, every two seconds, which means that if the command is not successful after 20 seconds, it will mark this container as unhealthy.

___

**web**

Our assignment specifically requires us to configure a health check on the db container, so that the web service only starts after the database is available. For that, in our **web** service definition we can set up a `depends_on` that specifies that the **web** container will not start until the **db** container is considered healthy. Like so:

```yaml
    depends_on:
      db:
        condition: service_healthy
```

This is handy because it avoids a connection from the web container to the db container before the database is ready, which could cause errors.

We also decided to include a diagnostic health test to the **web** container:

```yaml
    healthcheck:
      test: [ "CMD", "nc", "-z", "web", "8080"]  #using web validates DNS behaviour
      start_period: 15s
      interval: 10s
      timeout: 5s
      retries: 5
```

This health check runs a `nc -z web 8080`, checking TCP connection on port 8080 of the web container. This command simultaneously test the Dockers internal DNS resolution.

Apart from `interval` and `retries`, that we already know the function of, we need to speak about `start_period` and `timeout`.

`start_period` is a grace period at the container start during which failures are ignored, which is handy to set up when services take some time to initialize.

`timeout` is the maximum time Docker waits for the test command to complete. If netcat will not respond within 5 seconds, the attempt is considered failed.

After all the containers are initialized, we can check their health status (amongst other information) by running the `docker container ps` command.

___

###### Final compose.yaml file

Here's our finalized compose.yaml file in all its glory:

```yaml
networks:
  app_network:

volumes:
  h2-data:

services:

  db:
    build:
      context: ./db
    container_name: db
    networks:
      - app_network
    ports:
      - "9092:9092"
      - "8082:8082"
    volumes:
      - h2-data:/h2-data
    environment:
      - H2_TCP_PORT=9092
      - H2_BASE_DIR=/h2-data
    healthcheck:
      test: [ "CMD", "nc", "-z", "db", "9092" ]
      interval: 2s
      retries: 10

  web:
    build:
      context: ./web
      args:
        TOKEN: ${TOKEN}
    container_name: web
    depends_on:
      db:
        condition: service_healthy
    networks:
      - app_network
    ports:
      - "8080:8080"   # REST services
    environment:
      - SPRING_DATASOURCE_URL=jdbc:h2:tcp://db:9092/./payroll  #using db validates DNS behaviour
      - SPRING_DATASOURCE_USERNAME=sa
      - SPRING_DATASOURCE_PASSWORD=
      - SPRING_JPA_HIBERNATE_DDL_AUTO=update
    healthcheck:
      test: [ "CMD", "nc", "-z", "web", "8080"]  #using web validates DNS behaviour
      start_period: 15s
      interval: 10s
      timeout: 5s
      retries: 5



```

Great! now that we have our services, health checks, dependencies, and start up order defined, let's take a closer look to our containers' setup!
___

#### Step 2: _Database container setup_

Okay, since we have defined our orchestration file, let's dive into how we defined our container images. Let's start with the database container, by creating his very own dockerfile!

Right now, we have two ways about going forward with this. We can pick a standard linux image and provision it with what we need (H2 for the server and netcat for the health check), or we can go to [Docker Hub](https://hub.docker.com/) and "shop" for an already created image that can be suitable for our containerized environment. Remember: being lazy and being efficient are often synonyms!

So obviously, we went with the second route. But... we didn't find what we were looking for.

There were some potencial good candidates (like [thomseno/h2](https://hub.docker.com/r/thomseno/h2/)), but in the end this image was no good to us due to some H2 quirks that we will cover in a moment.

That being said, here's our **db** dockerfile:

```dockerfile
# syntax=docker/dockerfile:1

# Use a lightweight JDK
FROM alpine:3.20

# Install Java, wget, and netcat (Alpine uses apk, not apt)
RUN apk update && apk add --no-cache \
    openjdk17-jre \
    wget \
    netcat-openbsd

# Create directory for H2
RUN mkdir -p h2/opt/h2-data

# Set the working directory
WORKDIR /h2

# Download H2 jar from Maven Central
RUN wget -O h2.jar https://repo1.maven.org/maven2/com/h2database/h2/2.2.222/h2-2.2.222.jar

# Expose TCP server and H2 console port
EXPOSE 9092
EXPOSE 8082

# Command: first force-create the DB file if necessary, then start TCP server
CMD sh -c "\
if [ ! -f /h2-data/payroll.mv.db ]; then \
    echo 'Pre-creating payroll database'; \
    java -cp h2.jar org.h2.tools.RunScript -url jdbc:h2:/h2-data/payroll -user sa -password '' -script /dev/null; \
fi; \
java -cp h2.jar org.h2.tools.Server \
  -tcp -tcpAllowOthers -tcpPort 9092 \
  -web -webAllowOthers -webPort 8082 \
  -baseDir /h2-data"
```

Since we already covered dockerfiles in the first part of this assignment, let's be brief and focus on the most relevant parts.

In summary, this dockerfile instructions are to pull a lightweight alpine image from Docker hub, install a Java runtime environment, `wget` and `netcat` create a directory for `h2-data`, set the working directory in `/h2`, download H2 from the Maven Repository and expose the TCP and H2 console ports.

Here comes que quirky part: on the first couple of tries, we weren't able to set up the persistence for the database. In fact, we were getting errors in Spring Boot because it was telling us that the payroll.mv.db file didn't exist! We tried several different ways to make this work, but ultimately decided to force open the door.

Our `CMD` section starts with a script to forcefully create the payroll.mv.db file in case it doesn't exist, by using H2's RunScript. This basically initializes the database, which is exactly what we want! If the culprit file already exists, it moves on to start the database server.

```
if [ ! -f /h2-data/payroll.mv.db ]; then \
    echo 'Pre-creating payroll database'; \
    java -cp h2.jar org.h2.tools.RunScript -url jdbc:h2:/h2-data/payroll -user sa -password '' -script /dev/null; \
fi; \
java -cp h2.jar org.h2.tools.Server \
  -tcp -tcpAllowOthers -tcpPort 9092 \
  -web -webAllowOthers -webPort 8082 \
  -baseDir /h2-data"
```

We understand that this is not the ideal modern way to run `CMD` commands (something like `CMD ["java", "-jar", "./app-1.0.0.jar"]` would be more graceful), but it was the only way that we could find that allowed us to put the H2 server up and running every time. It may not be pretty, but it turned out to be pretty reliable!

___

#### Step 3: _Application container setup_

Well, this part was pretty easy to set up. We used exactly the same Multi Stage build dockerfile for the Building REST Services with Spring app used in the first part of this assignment.

All the necessary information should have been in that section.

Moving on!

___

#### Step 4: _Validation and testing_

Now that we have all the pieces of the puzzle ready, it's time to test and validate!

Let's run our first `docker compose up` command! This will build our images first and run them after. Let's use the `-d` flag to run in detached mode, so we can use the shell afterwards:

```bash
docker compose up -d
```

After a long stream of logs, we got the following message:

```bash
[+] Running 6/6                                 
 ✔ ca4-part2-db                   Built                0.0s                                                                                                  
 ✔ ca4-part2-web                  Built                0.0s                                                                                                  
 ✔ Network ca4-part2_app_network  Created              0.0s                                                                                                  
 ✔ Volume ca4-part2_h2-data       Created              0.0s                                                                                                   
 ✔ Container db                   Healthy              3.0s                                                                                                  
 ✔ Container web                  Started              2.8s                                                                                                  
```

Great news! We successfully build our db and web images, created an `app_network` network and `h2-data` volume, and started the **web** container after the **db** container was diagnosed as healthy!

Now, the moment of truth, let's go to http://localhost:8080 and check if our app is working and accessible...

```html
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
      }
    ]
  },
  "_links": {
    "self": {
      "href": "http://localhost:8080/employees"
    }
  }
}
```

It lives!

Now for the persistence test. Let's first add a new employee to the list and confirm that it is correctly added to the database. Let's use a `curl POST` command:

```bash
curl -X POST http://localhost:8080/employees \
  -H "Content-Type: application/json" \
  -d '{
    "firstName": "Zuki",
    "lastName": "Pysku",
    "role": "dog"
  }'
```

Checking http://localhost:8080:

```html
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
        "firstName": "Zuki",
        "lastName": "Pysku",
        "role": "dog",
        "name": "Zuki Pysku",
        "_links": {
          "self": {
            "href": "http://localhost:8080/employees/3"
          },
          "employees": {
            "href": "http://localhost:8080/employees"
          }
        }
      }
    ]
  },
  "_links": {
    "self": {
      "href": "http://localhost:8080/employees"
    }
  }
}
```

Yes! Zuki was added successfully to the list!

Now, let's delete our containers by running `docker compose down` followed by another `docker compose up -d` to re-initialize our containers:

```bash
vitorbarros@Mac CA4-part2 % docker compose down
[+] Running 3/3
 ✔ Container web                  Removed              0.3s
 ✔ Container db                   Removed              0.7s   
 ✔ Network ca4-part2_app_network  Removed              0.2s   
```

Great! We have removed our containers. It's also worth noting that the down process followed the inverse up order. In this case it first shut down and removed the **web** container followed by the **db** one.

Okay, time for another `docker compose up -d` command:

```bash
[+] Running 2/2                                                                                               
 ✔ Container db                   Healthy              3.0s                                                                                                  
 ✔ Container web                  Started              2.8s  
```

We have proper container creation. Notice that this time, the images, network and volume weren't created, since they already exist since the first `docker compose up` command.

Time to check http://localhost:8080 again. And... Zuki is still in there! Success, we have confirmed that we have persistence in our containerized environment and that our data can be retained and reused across container restarts!

And, for a final health check on our containers, let's run `docker container ps`:

```
CONTAINER ID   IMAGE           COMMAND                   CREATED          STATUS                    PORTS                                                                                      NAMES
fd32d6464a3d   ca4-part2-web   "java -jar ./app-1.0…"    10 minutes ago   Up 26 seconds (healthy)   0.0.0.0:8080->8080/tcp, [::]:8080->8080/tcp                                                web
d556c3061802   ca4-part2-db    "/bin/sh -c 'sh -c \"…"   10 minutes ago   Up 29 seconds (healthy)   0.0.0.0:8082->8082/tcp, [::]:8082->8082/tcp, 0.0.0.0:9092->9092/tcp, [::]:9092->9092/tcp   db
```

Everybody is fit as lemon! Our containerized environment is ready to be enjoyed.

___

Now, let's just briefly discuss a different way to ensure that containers can resolve each other’s hostnames. Even though the success of our compose.yaml file already pretty much confirms that, since we inserted some health checks that require DNS resolution, we can run some `docker exec` commands to double check Docker's DNS resolution. So, let's do that!

Let's access the **web** container's shell with a `docker exec command`:

```bash
docker exec -it web sh
```

And, while inside the shell, let's ping 5 times the **db** container:

```bash
/ # ping -c 5 db
PING db (172.18.0.2): 56 data bytes
64 bytes from 172.18.0.2: seq=0 ttl=64 time=0.112 ms
64 bytes from 172.18.0.2: seq=1 ttl=64 time=0.153 ms
64 bytes from 172.18.0.2: seq=2 ttl=64 time=0.158 ms
64 bytes from 172.18.0.2: seq=3 ttl=64 time=0.135 ms
64 bytes from 172.18.0.2: seq=4 ttl=64 time=0.131 ms

--- db ping statistics ---
5 packets transmitted, 5 packets received, 0% packet loss
round-trip min/avg/max = 0.112/0.137/0.158 ms
```

It worked! Now let's do the same thing but from the **db** container's side:

```bash
vitorbarros@Mac CA4-part2 % docker exec -it db sh 
/h2 # ping -c 5 web
PING web (172.18.0.3): 56 data bytes
64 bytes from 172.18.0.3: seq=0 ttl=64 time=0.416 ms
64 bytes from 172.18.0.3: seq=1 ttl=64 time=0.146 ms
64 bytes from 172.18.0.3: seq=2 ttl=64 time=0.639 ms
64 bytes from 172.18.0.3: seq=3 ttl=64 time=0.068 ms
64 bytes from 172.18.0.3: seq=4 ttl=64 time=0.232 ms

--- web ping statistics ---
5 packets transmitted, 5 packets received, 0% packet loss
round-trip min/avg/max = 0.068/0.300/0.639 ms
```

Well, there were not a lot of doubts but there you have it, now we have none!

___

#### Step 5: _Image publication_

Alright! Since our images and containers are healthy and working properly, we should share the wealth by publishing them to Docker Hub! Let's do it.

First we need to login on Docker Hub:

```bash
docker login
```

Since it already knows my credentials, it returned a success message:

```bash
Authenticating with existing credentials... [Username: vtbarros]

i Info → To login with a different account, run 'docker logout' followed by 'docker login'


Login Succeeded
```

Afterwards, we need to properly tag our images with a repository tage. The format is always `docker tag LOCAL_IMAGE USERNAME/REPO_NAME:TAG`.

Let's first confirm our list of available images:

```bash
vitorbarros@Mac CA4-part2 % docker image ls
i Info →   U  In Use
IMAGE                  ID             DISK USAGE   CONTENT SIZE   EXTRA
ca4-part2-db:latest    9b24da023ebf        293MB           76MB    U   
ca4-part2-web:latest   d11754bfbfde        376MB          116MB    U  
```

So, let's tag properly both our images!

```bash
docker tag ca4-part2-db:latest vtbarros/ca4-web:1.0   # Tags the db image
docker tag ca4-part2-web:latest vtbarros/ca4-db:1.0   # Tags the web image
```

And now, all we have to do is to push the images to Docker Hub:

```bash
docker push vtbarros/ca4-web:1.0  # Pushes the web image to Docker Hub
docker push vtbarros/ca4-db:1.0   # Pushes the db image to Docker Hub
```

And off they went:

```bash
docker push vtbarros/ca4-web:1.0 && docker push vtbarros/ca4-db:1.0
The push refers to repository [docker.io/vtbarros/ca4-web]
4f4fb700ef54: Pushed 
f2e314535c34: Pushed 
700181b76796: Pushed 
c765ae84869f: Pushed 
e9c690b95b88: Pushed 
f3a7bb0ce7da: Pushed 
1.0: digest: sha256:9b24da023ebf17ebe6479b1072c9bfefcc10f0ec71638ccdf1c875c7f1256f98 size: 856
The push refers to repository [docker.io/vtbarros/ca4-db]
9fafef91d1ed: Pushed 
e877b684399d: Pushed 
c765ae84869f: Mounted from vtbarros/ca4-web 
c4e0a4035e1d: Pushed 
1.0: digest: sha256:d11754bfbfdef5db2d6cd9a3bf64829ebc7bebfce0640987d117f535957525e4 size: 855
```

Success! Our pushed images can be viewed in Docker Hub [here](https://hub.docker.com/r/vtbarros/ca4-db) and [here](https://hub.docker.com/r/vtbarros/ca4-web).

___

### Summary of part 2 of CA4 - Using Docker to create a two-container development environment for running Building REST Services with Spring app

In this Docker project tutorial we:

- Orchestrated a multi-container environment simulating real-world application and database separation;
- Built custom Docker images for the application (`web`) and database (`db`) services;
- Defined services and networking using Docker Compose, enabling communication between containers;
- Configured persistent storage for the H2 database using Docker volumes;
- Implemented health checks to ensure the database container is ready before the application container starts;
- Exposed necessary ports to allow external access to the REST API and H2 web console;
- Automated database initialization by using Java H2 tooling;
- Managed container dependencies with `depends_on` and `service_healthy` conditions in Docker Compose;
- Verified cross-container connectivity and DNS resolution for robust service orchestration;
- Prepared images and published them in Docker Hub;
- Ensured portability and reproducibility of the multi-container setup for development, testing, and learning purposes.

<hr style="height:2px; background-color:navajowhite;">

# Chapter 2 - An overview of alternative containerization tools

In Chapter 1, we explored what a container manager is and how it can simplify creating and managing development environments by using Docker as a case study.

Now, it’s time to look at other popular containerization tools and see how they compare to Docker in terms of:
- their container creation and management features;
- how they allow customization, automation, and orchestration;
- how these alternative tools could be used to achieve similar development workflows and project goals as those presented with Docker.

This chapter will provide a broader view of the options available, highlighting the trade-offs and strengths of each tool.

___

## Alternative containerization tools compared to Docker

Containers were developed to run applications consistently across different environments while avoiding the overhead of virtual machines, which require a full operating system for each instance. By sharing the host OS kernel, containers are lightweight, start almost instantly, and use far fewer resources than VMs, making them easier to scale, more portable, and better suited for modern, distributed applications.

Docker is a powerful, yet simple to use, container manager. But, as usual in software development, there are other tools that allow us to achieve the same goals.

Let's explore some alternatives to docker and list their strengths and weaknesses!

___

### Podman (2018)

Podman is a modern container management tool designed to be a daemonless, secure, and Docker-compatible container engine. It was developed to run OCI-compliant containers on Linux and, via lightweight virtual machines, on macOS and Windows.

It uses standard container images (Docker/OCI - Open Container Initiative) and commands very similar to Docker (podman run, podman build, etc.).

#### Podman features

Podman provides:

-	Creation, running, and stopping of containers;
-	Building container images from a Containerfile (Dockerfile-compatible);
-	Support for rootless containers (enhanced security);
-	Pod management (grouping multiple containers into pods);
-	Integration with systemd for service management;
-	Image signing and verification.

Podman does not:

-	Provide orchestration (like Kubernetes does);
-	Require a long-running daemon;
-	Impose a central server for container management;
-	Include a container volume manager beyond standard mounts (handled via the host).

Podman essentially replaces Docker for building, running, and managing containers, while providing extra security options and rootless execution. So much so, that if we would create an ali

#### Extended functionality

Podman can be extended in several ways that increase its flexibility in DevOps workflows.

For example, Podman Compose allows multiple containers to be orchestrated similarly to Docker Compose, providing an easy transition for users familiar with Docker workflows. Because Podman is fully OCI-compliant, it can pull and run container images from Docker Hub and other OCI registries without modification.

It can also generate systemd service units automatically, enabling seamless integration with Linux service management.

Rootless mode and fine-grained security contexts make Podman safer to use in multi-user environments, while its daemonless architecture allows it to fit neatly into existing CI/CD pipelines or automated scripts without the overhead of a central container server. Basically, Podman has a much smaller attack surface than Docker, granting improved security.

#### vs Docker

Podman differs from Docker primarily in architecture and security.

Unlike Docker, which relies on a central daemon, Podman runs containers as child processes of the user and supports rootless operation by default, reducing security risks.

Its CLI is largely compatible with Docker, so most Dockerfiles and scripts work without changes. While Docker integrates tightly with Docker Compose for orchestration, Podman uses podman-compose or Kubernetes for multi-container setups.

Overall, Podman can replace Docker for container management while offering stronger security and a daemonless design.

___

### containerd + nerdctl (2017)

containerd is a high-level container runtime that was originally developed as part of Docker but is now a standalone project under the Cloud Native Computing Foundation.

It focuses purely on managing the lifecycle of OCI-compliant containers, including image transfer, storage, and execution, without providing a daemon or full CLI experience like Docker.

nerdctl is a Docker-compatible CLI for containerd that allows developers to build, run, and manage containers using familiar commands such as nerdctl run or nerdctl build, bridging the gap between Docker workflows and the low-level container runtime.

Together, containerd and nerdctl provide a minimal, modular, and compliant container engine suitable for production and CI/CD pipelines.

#### containerd + nerdctl features

containerd with nerdctl provides the following container management features:

-	Pull and manage OCI-compliant container images from registries;
-	Build images from a Dockerfile or Containerfile;
-	Create, start, stop, and remove containers;
-	Run containers in isolated namespaces with configurable cgroups;
-	Support for rootless container execution for increased security;
-	Pod-like grouping of containers using nerdctl compose;
-	Snapshotting and storage management for container layers.

While containerd itself is a low-level runtime without a built-in CLI, nerdctl adds user-friendly Docker-compatible commands, allowing most Docker workflows to be executed directly on containerd.

#### Extended functionality

containerd + nerdctl is highly modular and can be extended in multiple ways.

nerdctl allows Dockerfile builds, Compose-style orchestration, and container image management without relying on a Docker daemon.

containerd also integrates directly with Kubernetes via the CRI (Container Runtime Interface), allowing production-grade orchestration and scaling.

Advanced users can script container lifecycle operations or integrate containerd directly into CI/CD pipelines for fully automated deployments.

Because containerd is focused purely on container execution and image management, it has less overhead than Docker but requires more knowledge of container concepts for advanced tasks.

#### vs Docker

Compared to Docker, containerd + nerdctl provides a lower-level, more modular approach to container management.

Docker uses containerd under the hood, but it adds a daemon, CLI, and integrated tools for image building, networking, and volume management.

nerdctl recreates most Docker CLI commands, making Docker workflows compatible, but advanced orchestration or network configuration may require additional setup.

Overall, containerd + nerdctl can replace Docker for building and running containers, offering reduced overhead and tighter integration with Kubernetes, though it may require more manual configuration for certain Docker features.

___

### CRI-O (2016)

CRI-O is a lightweight container runtime designed specifically for Kubernetes. It implements the Kubernetes Container Runtime Interface (CRI), providing a minimal and secure way to run OCI-compliant containers directly from Kubernetes pods. CRI-O focuses exclusively on container execution and image management, leaving orchestration, networking, and storage to Kubernetes.

It cannot operate as a standalone container manager outside of Kubernetes and requires a Kubernetes cluster to be functional. Unlike Docker or Podman, CRI-O is not designed as a general-purpose container engine for development workflows, making it more suitable for production clusters rather than single containers.

#### CRI-O features

CRI-O provides the following container management features:

-	Runs OCI-compliant containers and container images
-	Pulls and manages container images from registries
-	Creates, starts, stops, and deletes containers in Kubernetes pods
-	Supports namespaces, cgroups, and container isolation
-	Provides runtime hooks for advanced container lifecycle management
-	Integrates seamlessly with Kubernetes’ CRI for scheduling, health checks, and scaling

While CRI-O manages container execution efficiently, it does not include a general-purpose CLI for building or manually running containers outside Kubernetes. Its focus is on providing a stable runtime backend for Kubernetes clusters.

#### Extended functionality

CRI-O can be extended through Kubernetes configurations and runtime hooks. It allows advanced users to configure container security profiles, storage options, and network plugins via Kubernetes manifests.

Because it is modular and lightweight, CRI-O reduces overhead compared to running full Docker daemons inside each node. However, it is designed to be used in conjunction with Kubernetes; container management outside of Kubernetes requires additional tooling such as crictl or integration with other OCI-compatible runtimes.

#### vs Docker

Compared to Docker, CRI-O provides a minimal and Kubernetes-focused runtime rather than a general-purpose container engine.

Docker includes a daemon, CLI, image building, and orchestration tools, while CRI-O only manages container execution within Kubernetes pods.

It cannot be used easily as a standalone development container engine, and features like Docker Compose or CLI-driven image builds are absent.

In short, CRI-O replaces Docker only in the context of Kubernetes cluster workloads, offering lower overhead and tighter integration at the cost of general usability.


### LXD (2008)

LXD is a Linux-only container management tool that provides system containers rather than application-only containers.

Each container includes a full Linux userspace, allowing it to run almost any Linux distribution and behave like a lightweight virtual machine. LXD containers are managed with a command-line client or REST API, and they offer advanced features such as snapshots, live migration, and resource limits, making them suitable for both development and production environments.

Unlike Docker or Podman, LXD is designed to manage entire operating systems rather than single-application containers.

#### Podman features

LXD provides the following features for managing containers:

-	Launch, stop, and delete Linux system containers;
-	Fine-grained control over CPU, memory, and storage resources per container;
-	Creation of containers from images, snapshots, or templates;
-	Network configuration, including bridged networks and private networks;
-	Mounting host directories or disk volumes into containers;
-	Snapshots and live migration of containers between hosts;
-	Environment variable injection at container launch;
-	Running background processes inside containers, similar to lightweight VMs.

While LXD provides all the tools to manage containers as full Linux systems, it does not directly use Dockerfiles or the OCI image format, so application-specific automation and orchestration workflows differ from Docker’s workflow.

#### Extended functionality

LXD supports advanced functionality that goes beyond application containers.

Users can attach disk volumes or directories from the host to containers, enabling persistent storage for databases or configuration files. Containers can be connected to virtual networks, allowing complex multi-container topologies.

LXD also integrates with external orchestration tools such as MAAS or Kubernetes to scale clusters of system containers. Scripts and configuration files can automate container creation, initialization, and deployment, but because each container includes a full Linux userspace, image sizes and startup times are larger compared to Docker or Podman containers.

#### vs Docker

Compared to Docker, LXD focuses on system containers rather than single-application containers, giving each container a full Linux userspace.

LXD does not use Dockerfiles or the OCI image format, so automation is less portable and images are typically larger. While Docker emphasizes lightweight application isolation, LXD prioritizes full OS environments with more flexible resource and networking management.

In short, LXD can replace Docker for containerized workflows, but it requires more configuration and produces heavier containers, making it less “drop-in” than tools like Podman.

We can also affirm that LXD sits roughly half-way between a VM solution and a container solution, providing an interesting alternative when a full-fledged OS is needed, but still achieving a smaller computational overhead than a pure VM solution.

### Singularity / Apptainer (2015/2021)

Singularity, now maintained as Apptainer, is a container runtime designed primarily for high-performance computing (HPC) environments. In simple terms, HPC refers to using supercomputers or clusters of computers to perform very large, complex, or computation-intensive tasks that a normal desktop or server cannot handle efficiently (Scientific simulations, engineering tasks, data analysis, CGI rendering, etc.).

It focuses on running scientific and compute-intensive workloads securely, allowing users to package applications and their dependencies into portable container images.

Unlike Docker or Podman, Singularity containers are typically run in user space without requiring root privileges, and they integrate tightly with host filesystems and shared storage common in HPC clusters. Singularity emphasizes reproducibility and mobility of compute workloads rather than general-purpose application development.

#### Apptainer features

Singularity / Apptainer provides the following container management features:

-	Runs OCI-compliant or Singularity-specific container images
-	Builds containers from definition files or converts Docker images into Singularity images
-	Executes containers as unprivileged users by default
-	Integrates seamlessly with host filesystems, including shared network storage
-	Supports mounting directories, GPUs, and host resources inside containers
-	Allows reproducible and portable execution of scientific workflows

While Singularity supports image building and execution, it is not designed for microservice-style deployments and lacks advanced networking, daemon management, or multi-container orchestration features.

#### Extended functionality

Singularity / Apptainer can be extended through HPC-specific configuration and integration. It allows access to GPUs, MPI libraries, and shared storage environments, enabling complex scientific workflows across clusters.

Containers can be signed for provenance and reproducibility, and images can be converted from Docker images for compatibility.

However, because Singularity is optimized for HPC workloads, it does not provide general-purpose container orchestration, networking, or volume management typical of Docker, Podman, or LXD.

#### vs Docker

Compared to Docker, Singularity / Apptainer focuses on secure, reproducible, and user-space container execution for scientific computing rather than general-purpose application containers.

It does not run a central daemon, does not include Docker Compose-style orchestration, and provides minimal networking or volume management features.

While Docker is designed for microservices, CI/CD, and general software deployment, Singularity excels at portable HPC workflows.

In short, Singularity can replace Docker only in specialized compute or scientific environments, and it is not suitable as a general-purpose container manager.

___

## Situations where containerization tools might be used

| Tool                      | Type                     | Scope              | Automation Level          | OCI Compatible | Dockerfile Support | Best Use Case                                                      |
|---------------------------|--------------------------|--------------------|---------------------------|----------------|--------------------|--------------------------------------------------------------------|
| **Docker**                | Container engine         | Local / Cloud      | High                      | Yes            | Yes                | Standard container development and deployment                      |
| **Podman**                | Container engine         | Local / Cloud      | High                      | Yes            | Yes                | Secure, daemonless Docker replacement                              |
| **containerd + nerdctl**  | Container runtime + CLI  | Local / Cloud      | Medium–High               | Yes            | Yes                | Low-level container management and Kubernetes-aligned workflows    |
| **LXD (containers)**      | System container manager | Linux hosts        | Medium                    | No             | No                 | Full Linux system containers with VM-like behavior                 |
| **CRI-O**                 | Kubernetes runtime       | Kubernetes clusters| Low (outside Kubernetes)  | Yes            | No                 | Lightweight container runtime for Kubernetes nodes                 |
| **Singularity / Apptainer** | HPC container runtime   | HPC / Linux systems| Low–Medium                | Partial        | No                 | Scientific and HPC workloads requiring secure user-space execution |

___

## Design of solutions with alternative virtualization tools

### Podman

#### Using Podman to create separate images and containers
- Image creation: OCI-compliant images are built using Dockerfile syntax with `podman build`, supporting single-stage and multi-stage builds;
- Build strategies: The three required approaches (build inside the container, copy a pre-built JAR, and multi-stage builds) are implemented in the same way as with Docker;
- Runtime and networking: Containers run rootless by default, with explicit port mappings to allow host-based clients to connect;
- Inspection and monitoring: Image layers are inspected using `podman history`, and container resource usage is observed with `podman stats`;
- Image distribution: Images are tagged and published to Docker Hub using Podman’s native registry support.

#### Using Podman to create a containerized environment for running Building REST Services with Spring app
- Service orchestration: `podman-compose` is used as a Docker Compose–compatible tool to define the web and db services;
- Networking and dependencies: Podman creates an isolated container network with automatic DNS resolution and startup ordering via health checks;
- Configuration and persistence: Environment variables configure the Spring application, and volumes persist the H2 database outside the container.

Using Podman, the solution closely mirrors Docker while improving security through rootless containers and maintaining full compatibility with OCI images.

---

### containerd + nerdctl

#### Using containerd to create separate images and containers
- Runtime setup: containerd is used as the container runtime, with `nerdctl` providing a Docker-compatible CLI for building and running containers;
- Image builds: Existing Dockerfiles are reused without modification, including single-stage and multi-stage builds;
- Execution and access: Containers are executed with explicit port mappings, allowing host-based clients to connect to the running services;
- Image inspection: Layer composition is analyzed using `nerdctl history`, and runtime metrics are monitored with `nerdctl stats`;
- Image publishing: OCI images are tagged and pushed to Docker Hub using the registry support provided by nerdctl.

#### Using containerd to create a containerized environment for running Building REST Services with Spring app
- Composition: `nerdctl compose` is used to interpret Docker Compose files and launch the multi-container environment;
- Service communication: containerd provides networking and DNS-based service discovery between the web and db containers;
- Configuration and storage: Environment variables and named volumes are defined in the Compose file to configure the Spring application and persist the H2 database.

This solution replaces Docker entirely at the engine level while relying on OCI standards and a runtime commonly used in Kubernetes environments.

---

### LXD

#### Using LXD to create separate images and containers
- Linux VM creation: Since LXD only runs on Linux, our work needs to happen inside a Linux environment. For that we can either use Vagrant or VMware directly to create a Linux Virtual Machine to operate LXD;
- Instance creation: Linux system containers are launched from Ubuntu images, each providing a full Linux userspace;
- Provisioning and dependencies: Startup scripts install Java, Git, and Gradle, clone the project repository, and build or execute the application;
- Application execution: The chat and REST servers are started directly inside the container, exposing ports to the host system;
- Resource monitoring: CPU and memory usage are observed using `lxc info` and host-level monitoring tools.

#### Using LXD to create a containerized environment for running Building REST Services with Spring app
- Multi-container design: Separate LXD containers are created for the web application and the H2 database;
- Networking and startup order: Containers communicate via LXD-managed virtual networks, with startup sequencing enforced manually through scripts;
- Configuration and persistence: Environment variables are injected at container start, and database persistence can be achieved using mounted host directories.

Using LXD, the solution resembles lightweight virtual machines rather than traditional application containers, offering a full operating system environment at the cost of larger images and more manual orchestration.

---

### Summary

While Podman and containerd aim to be drop-in replacements for Docker at the container level, LXD follows a hybrid approach between containers and virtual machines, trading image size and simplicity for stronger isolation and a full Linux userspace.

<hr style="height:2px; background-color:navajowhite;">

# Chapter 3 - Podman

After seeing what is available to us, let's explore an alternative solution! For this class assignment, we opted for Red Hat's Podman as our alternative container manager.

We will be using Podman to achieve the objectives proposed in both parts of this assignment, highlighting any limitations, or upgrades against Docker that we might encounter along the way.

___

## What is Podman?

Podman is a container engine created by Red Hat in 2018 as a secure, daemonless, OCI-compliant alternative to Docker, emphasizing rootless containers, open standards, and tight integration with systemd (Linux init system and service manager) and Kubernetes concepts.

So, what does that exactly mean for us? Is it really worth it to replace a docker project for podman?

There are some noticeable differences that could influence the decision of choosing between Docker of Podman for a development project.

So, in this section, because of the high level of portability between docker and podman, instead of solely focusing on implementation for the alternative sections of our class assignments (as we have been tradicionally doing), let's take a deeper look into what makes podman unique when compared to docker.

Let's take a look!

___

### Architecture

Docker uses a central daemon (`dockerd`) running as root, and all created containers are managed through this daemon (all `build`,`run`,`stop` or `network`commands, to name a few), using a client-server model. The Docker CLI communicates with the daemon using a Socket. All containers are child processes of the daemon.

On the other hand, Podman is daemonless, with each container being a child process of the user running it (in other words, of the system itself!).

While Docker simplifies orchestration, it also exposes our system to a single point of failure (if the daemon crashes, all our containers may be affected). Podman, on the other hand, provides a daemonless, more modular and robust approach to a multi-container system, since all containers are child processes of the user and operate independently. If one of the containers in Podman crashes, that doesn't necessarily mean that any other container will crash.

In fact, Podman is implemented in such a way that, if after the creation of a few Podman containers we would decide to uninstall podman from our system, those containers would theoretically still be running (we're talking about Linux systems in this statement)! We won't be covering this extreme, since we couldn't simulate that on macOS, but it's a good indicator on how modular and process-isolated Podman is.

___

### Security model

In Docker, the Daemon usually runs permanently as root, which means that container operations have elevated system privileges. Although there is a rootless mode available, it's not Docker's default and provides some limitations. Docker requires careful configuration to avoid privilege escalation, as persistent privilege increases risk.

Since `dockerd` exposes a REST API and a Unix Socket (/var/run/docker.sock), anyone that gains access to that socket has effectively root privileges on the host system. This is a potencial large attack surface for Docker.

Podman runs rootless containers by default (although it also has a root mode), without any associated privileges. It also uses Linux user namespaces, cgroups and SELinux/AppArmor integration for strong isolation (this last one only being fully effective on Linux though), improving significantly it's security features.

So, with no centralized daemon, no always-open privileged API and with commands executing and exiting straight afterwards, Podman sports a smaller attack surface and shorter-lived privilege usage. Short-lived privileged processes are safer than permanent ones.

In summary:

| Domain                  | Docker   | Podman      |
|-------------------------|----------|-------------|
| Container isolation     | Same     | Same        |
| Privilege concentration | High     | Low         |
| Attack surface          | Larger   | Smaller     |
| Single point of failure | Yes      | No          |
| Rootless design         | Optional | First-class |

This makes Podman a safer alternative on shared servers, CI machines and multi-user systems. Docker can shine in development stages but, although easier to set up, can be riskier in environments that requires a tighter security system.

___

### Integration, process and lifecycle management

Docker relies on its own orchestration mechanisms, since all containers are owned and managed by the Docker daemon. It has minimal native integration with Linux system tools. All lifecycle and restart policies are handled by Docker itself. Kubernetes integration is indirect via Docker Compose, Minikube or Docker Desktop.

Regarding lifecycle management, if the Docker Daemon crashes:

- containers keep running;
- but, it cannot:
    - restart;
    - stop;
    - inspect;
    - manage networking;
    - etc.

The recovery requires a restart of the Daemon, which can lead to a state of corruption.

On the other hand, Podman has a more embedded system integration: its containers can be managed by `systemd` if requested. `podman generate systemd` creates native service files, and containers can thus be managed as totally standard Linux services. Podman's pods (that are conceptually similar to Kubernetes pods) can make multiple containers share network, Inter Process Communication (shared memory, semaphores or message queues) and PID namespaces. This makes Podman work naturally with other Linux tools and scripting, almost as if you would be natively part of the OS.

In Podman:

- there is no daemon to crash;
- each command failure is isolated;
- already running containers are absolutely not affected.

Docker is more suited in developer environments, especially cross-platform setups on macOS/Windows, but it has a potentially bigger failure scope, whereas Podman fits better in production Linux environments and workflows, by using systemd, with a more localized potencial failure radius.

___

### Networking

Another major difference worth noting is how Docker and Podman manage networking.

Docker relies on a *central bridge network* (`docker0`). It uses kernel-level NAT and iptables rules that provide very efficient networking performance at the cost of requiring elevated system privileges.

On the other hand, Podman in rootless mode, uses user-mode networking (`slirp4netns`), which allow containers to operate without the need of root privileges or direct manipulation of the kernel networking features. Also, because Podman is rootless, and henceforth does not possess higher privileges, it will not have permission to access to the system's "privileged ports" (all the ports < 1024) that are reserved for trusted system services (HTTP,HTTPS,SSH,SMTP, etc.). Docker does not have the same problem. Thus, the simpler approach for Podman would be to map the >=1024 ports on the host to the services that our containers are running (ex: `podman run -p 8080:80 nginx). As a trade-off, Podman's increased networking security features will translate into a bigger processing overhead.

In summary:

| Aspect | Docker (rootful, `docker0`) | Podman (rootless, `slirp4netns`) | vs Docker Impact / Disadvantage       |
|------|-----------------------------|----------------------------------|---------------------------------------|
| Networking model | Kernel bridge (`docker0`) | User-mode NAT | Podman adds user-space overhead       |
| Privileges required | Root / daemon | No root | Better security, weaker networking    |
| Packet path | Container → kernel bridge → host | Container → slirp → host → kernel | Higher latency in Podman              |
| Performance | Near native | Reduced | Noticeable under heavy load           |
| CPU usage | Low | Higher (user-space processing) | slirp can become a bottleneck         |
| L2 networking | Full (ARP, broadcast) | None | Breaks multicast, mDNS, some clusters |
| Shared bridge | Yes (central) | No (NAT per container/network) | Containers are not true peers         |
| Service discovery | Built-in DNS on bridge | Limited | Needs explicit networks               |
| Inter-container traffic | Kernel fast-path | User-space forwarding | Slower east–west traffic              |
| Port binding | Direct kernel bind | User-space port forwarding | Extra latency & quirks                |
| Privileged ports (<1024) | Supported | Not without helpers | Operational limitation                |
| Debugging tools | iptables, tcpdump, brctl | Limited visibility | Harder to troubleshoot                |
| Stability under load | Very stable | Can degrade | slirp saturation issues               |
| Production suitability | Excellent | Limited | Rootless not ideal for prod           |

Docker favors performance and simplicity through daemon-managed kernel networking, while Podman prioritizes security and rootless operation, even if that comes with some trade-offs in networking performance.

___

### Volumes and bind mounts

Let's take a look at the differences regarding volume behaviour.

#### Drivers

Docker and Podman use different storage drivers and, again, because podman runs in rootless by default, it will come with a small performance overhead.

In Docker, the default storage driver is overlay2, which is kernel-managed and provides near-native file I/O performance. In contrast, rootless Podman cannot use the kernel overlay without elevated privileges, so it typically relies on FUSE-based overlay (fuse-overlayfs). While functionally similar, this user-space implementation adds a small CPU and latency overhead for file operations, particularly when working with many small files, making rootless Podman slightly slower than Docker for I/O-heavy workloads.

#### Named volumes

Docker stores named volumes in `/var/lib/docker/volumes`, managed by the daemon, allowing seamless access and consistent permissions across containers. Rootless Podman, on the other hand, keeps volumes in the user’s home directory `$HOME/.local/share/containers/storage/volumes`, making them fully unprivileged and safer for multi-user environments (a user cannot accidentally overwrite system files). The trade-off is that these volumes are user-scoped, which can make sharing between different users or system services a more complicated task.

#### Bind mounts

In Docker, bind mounts directly map a host directory into a container using a command like `docker run -v /host/path:/container/path`. Permissions are mostly preserved, and containers can read and write files seamlessly.

In rootless Podman, bind mounts behave differently due to user namespace mapping:

-	host UID/GID ≠ container UID/GID, which can cause permission issues if host files are owned by root;
-	SELinux contexts may require explicit flags like :z (shared label, multiple containers can mount the same volume) or :Z (private label, only the container can access the volume) to allow container access;
- ex: `podman run -v /host/data:/container/data:z nginx` or `podman run -v /host/data:/container/data:Z nginx`;
-	file writes can be slightly slower because of FUSE translation in rootless mode.

Overall, bind mounts in rootless Podman are fully functional but require extra care with permissions and security labels, unlike Docker’s rootful environment where everything works out of the box.
___

### Systemd

The possibility of integrating Podman with Linux's systemd is one of the great advantages of picking Podman over Docker. Docker does **not** have native systemd integration.

In Podman, it's possible to generate systemd unit files for containers, by running the command `podman generate systemd mycontainer`. The resulting `.service` or `.socket`file can be enabled, started or restarted like any other systemd service (ex: `systemctl enable --now container-mycontainer.service`). That's true Linux integration!

So, with Podman + systemd:

- there is no long-running daemon required:
    - each container can be managed independently by systemd;
- automatic start/restart:
    - containers can start on boot automatically and use all of systemd's features;
- better resource management:
    - systemd handles cgroups for CPU/memory limits;
- user-mode management:
    - rootless podman can generate --user units;
- Security and process isolation:
    - systemd sees each container as a managed service.

However:

- is Linux-only;
    - we can't access these features natively on macOS or Windows hosts;
    - on macOS with Podman, we need a Linux VM to actually run systemd (and therefore only have these features in the VM);
- more complex:
    - each container requires a generated unit file (another step in the container management process);
    - requires deep understanding of systemd service management;
- slower iterative development:
    - lifecycle operations, like restarting, can be slightly slower than `podman run`;
- extra overhead for rootless:
    - user systemd instances can be trickier to debug;
- not as portable:
    - unit files tie containers to systemd.

Overall, Podman’s ability to integrate with systemd provides a powerful advantage for managing containers as true services, enabling automatic startup, resource control, and seamless rootless operation without a central daemon. In contrast, Docker relies on its daemon for container management, offering simplicity and portability but lacking native integration with systemd. This trade-off highlights Podman’s suitability for production environments and long-running services, while Docker remains more convenient for rapid development and cross-platform workflows.

___

### Performance differences

Let's now take a look at the overall performance differences between Podman and Docker.

As we covered before, networking will be the largest difference for Podman, especially under high traffic.

On all other aspects, there are some minor differences (mostly at container start-up and store) that will not be visible on most workloads.

In summary:

| Aspect | Docker | Podman (Rootless)               | Notes |
|--------|--------|---------------------------------|------|
| CLI startup | Lightweight | Slight overhead (forks runtime) | Usually <50ms |
| Container startup | Fast | Slightly slower                 | Rootless adds `conmon`/slirp init |
| Networking | Kernel bridge | User-space NAT (`slirp4netns`)  | Rootless suffers latency penalty |
| File I/O / volumes | overlay2 | Slight extra overhead           | Mostly negligible |
| CPU/mem isolation | Kernel (cgroups) | Kernel + userns mapping         | Tiny overhead in rootless |
| Memory footprint | Daemon memory | No daemon                       | Rootless CLI forks add small memory |
| Port binding | All ports | ≥1024 only by default           | Kernel restriction |

Even though our class assignment's applications will not provide enough of a load for us to notice any performance difference vs Docker, it is still important to reflect on what could differ in a heavy production environment.

___

### Quick comparison: Docker vs Podman

So, let's close this section with a general summary of the differences between Podman and Docker:

| Feature / Aspect          | Docker                                                                             | Podman                                              |
|---------------------------|------------------------------------------------------------------------------------|-----------------------------------------------------|
| Architecture              | Daemon-based (`dockerd`)                                                           | Daemonless, containers are child processes          |
| Security                  | Root daemon by default, rootless optional                                          | Rootless by default, no privileged daemon           |
| CLI Compatibility         | Standard Docker CLI                                                                | Docker-compatible CLI                               |
| systemd Integration       | No native support                                                                  | Native support (`podman generate systemd`)          |
| Pod / Multi-container     | No native pods                                                                     | Native pods, inspired by Kubernetes                 |
| Kubernetes Alignment      | Indirect via Compose / Minikube                                                    | Native concepts (pods, namespaces)                  |
| Ecosystem / Community     | Very large, mature tooling                                                         | Smaller, enterprise-focused                         |
| Windows/macOS Support     | Native via Docker Desktop                                                          | Requires Linux VM (`podman machine init/start`)     |
| Restart & Lifecycle       | Managed by Docker daemon                                                           | Can be managed via systemd                          |
| Image Compatibility       | OCI-compliant                                                                      | OCI-compliant                                       |
| Advantages                | Mature ecosystem, excellent desktop UX                                             | Secure, rootless, daemonless, systemd & pods support |
| Disadvantages             | Root daemon is a security risk (higher attack surface), less flexible with systemd | Smaller ecosystem, `podman-compose` less mature     |

During the phase of implementation, we will take a deeper look into some of Podman's commands, to try to dissect more palpable differences between both of these tools.

___

## How does Podman Work?

As we already noticed on the previous section, Podman runs containers and pods without a central daemon, using Linux kernel features directly, and can runs fully rootless by default.

For day to day use, Podman can often be used as a drop in replacement for Docker, since it's CLI is largely compatible with Docker's CLI.

So, how does Podman build and run a container? At the container runtime level, Podman and Docker are almost identical. The difference is who orchestrates the steps and how. Let's take a closer look:

___

### Step 1: Image handling

In this step, Podman and Docker behave almost identical. They both pull OCI images from the same registries, and both use the same layer concept.

> Some internal libraries differ, but it will be mostly invisible to users.

So, if we know how Docker works in this section, we already have a firm understanding of how Podman works.

___

### Step 2: Container setup

Now, we will start to see the differences between both platforms.

They will both:

- Create container metadata;
- Configure
    - Namespaces
    - Cgroups
    - Mounts
    - Capabilities

Docker performs these operations through its daemon (dockerd), while Podman, via its CLI, interacts directly with the container runtime and the operating system, without a long-running daemon.

All the differences of privilege, networking, volumes and bind-mounts that were already covered will be relevant in this stage.

___

### Step 3: Runtime execution

At runtime there are no differences. Both ultimately use the same OCI runtimes (`runc`for both Docker and Podman or `crun` for Podman).

The process isolation is identical at the kernel level

```
Docker or Podman -> runc/crun -> Linux Kernel
```

About the **container processes themselves**, both use the same kernel features, the same security model and the same isolation guarantees.

So, the main difference is in the **management** side of things.

Container management in Docker happens within the centralized Docker Daemon, which is always active, has root privilege and manages all containers, images, networks and volumes of the containers. **All containers are children of the Daemon** so, if it crashes, is misconfigured or is compromised in any way, it will affect all containers.

Podman has no Daemon and exits after starting the container. All containers created by Podman are **children of systemd (if configured that way) or the user session**.
___

#### Restart policy

Let's have a quick word about the restart policy of Podman vs Docker, since it's where one of the areas where they truly differ.

In Docker, container restart policies are built into the daemon and can be configured per container using options like `--restart=always` or `--restart=on-failure`. The daemon continuously monitors all containers and automatically restarts them according to the specified policy, including after host reboots, ensuring persistent uptime without user intervention.

Podman, being daemonless, does not have built-in restart management in the CLI. To achieve automatic restarts, Podman containers must be managed through systemd units or external scripts. When integrated with systemd, restart policies can be fully specified (Restart=always, RestartSec=5, etc.), allowing containers to automatically restart after crashes or system reboots, effectively replicating Docker’s behavior in a rootless or rootful environment.

___

In conclusion: Podman and Docker run containers using the same OCI runtimes and Linux kernel mechanisms. Again, the one major difference (with its pros and cons) that implies a lot of variance in features, is that Docker relies on a privileged daemon, while Podman starts containers directly without a daemon.
___

## Main Podman Commands

Now that we roughly know what Podman is and how it operates, let’s take a look at what it can do!

Podman provides a rich set of commands to manage containers, images, pods, and related resources. Many of these commands are intentionally compatible with Docker’s CLI, making Podman easy to adopt.

___

#### Podman machine initialization

On macOS and Windows, Podman runs containers inside a lightweight virtual machine.  
The `podman machine init` command is used to create and configure this VM.

- `podman machine init` - Creates a new Podman virtual machine with default settings.

- `podman machine init --name <machine>` - Creates a VM with a custom name.

- `podman machine init --cpus <n>` - Specifies the number of CPU cores allocated to the VM.

- `podman machine init --memory <size>` - Sets the amount of RAM for the VM (e.g., `4096` for 4 GB).

- `podman machine init --disk-size <size>` - Defines the disk size for the VM (in GB).

After initialization, the machine must be started before running containers:

- `podman machine start <machine>` - Starts the Podman virtual machine.

To inspect or manage the machine:

- `podman machine list` - Lists available Podman machines and their status.

- `podman machine stop <machine>` - Stops the running virtual machine.

- `podman machine rm <machine>` - Removes the virtual machine and all associated data.

- `podman machine init` - Is typically a **one-time setup step** per environment and is required only on platforms where Podman cannot run containers natively on the host operating system.

#### Container lifecycle

These commands are used to create, manage, and remove containers:

- `podman run <image>` - Creates and starts a new container from the specified image.

- `podman start <container>` - Starts an existing, stopped container.

- `podman stop <container>` - Gracefully stops a running container.

- `podman restart <container>` - Restarts a container.

- `podman rm <container>` - Removes a stopped container.

- `podman ps` - Lists running containers (use `-a` to include stopped ones).

---

#### Access and interaction

These commands allow interaction with running containers:

- `podman exec <container> <command>` - Executes a command inside a running container.

- `podman attach <container>` - Attaches to a running container’s standard streams.

- `podman logs <container>` - Displays logs produced by the container.

- `podman inspect <container>` - Shows detailed configuration and runtime information.

---

#### Image management

These commands handle container images:

- `podman pull <image>` - Downloads an image from a container registry.

- `podman images` - Lists locally available images.

- `podman history <image>` - Shows the history of an image’s layers and commands used to build it.

- `podman build -t <name> .` - Builds an image from a Containerfile or Dockerfile.

- `podman push <image>` - Pushes an image to a container registry.

- `podman rmi <image>` - Removes a local image.

---

#### Podman Compose

Podman Compose provides Docker Compose-like functionality for managing multi-container applications. It is compatible with `compose.yaml` files and allows orchestration of multiple containers and networks.

- `podman compose up` - Creates and starts all containers defined in the `compose.yaml` file.

- `podman compose down` - Stops and removes all containers, networks, and volumes created by `up`.

- `podman compose build` - Builds images for services defined in the compose file.

- `podman compose ps` - Lists the status of all containers in the compose project.

- `podman compose logs [service]` - Displays logs from all containers, or from a specific service if provided.

- `podman compose stop [service]` - Stops all containers, or a specific service if specified.

- `podman compose restart [service]` - Restarts all containers, or a specific service if specified.

- `podman compose pull` - Pulls images for all services defined in the compose file.

- `podman compose push` - Pushes images for all services defined in the compose file.

**Notes:**
- Podman Compose works with rootless Podman, making it easy to run multi-container setups without requiring root privileges.
- Existing `compose.yaml` files usually work without modification.

___

#### Pod and Kubernetes-related commands

Podman natively supports pods and integrates well with Kubernetes workflows:

- `podman pod create` - Creates a new pod.

- `podman pod ps` - Lists pods.

- `podman generate kube <pod|container>` - Generates Kubernetes YAML from a running pod or container.

- `podman play kube <file>.yaml` - Creates and runs pods from a Kubernetes YAML file.

---

#### Resource and system management

These commands provide information about and control over the Podman environment:

- `podman stats` - Displays live resource usage statistics for containers.

- `podman system prune` - Removes unused containers, images, and networks.

- `podman system info` - Shows system-wide Podman configuration and environment details.

- `podman system df` - Displays disk usage by images, containers, and volumes.

---

#### Version and help

To check Podman itself or get help:

- `podman version` - Shows the installed Podman version.

- `podman help` - Displays general help and a list of available commands.

___

## Installing and setting up Podman and Podman Compose

In typical fashion to other programs in macOS, the simplest way to install Podman and Podman Compose is by using homebrew.

```bash
brew install podman
brew install podman-compose
```

After installing both applications we can check the success of our operation by running:

```bash
podman-compose --version
```

For which we should get an output similar to this one:

```
podman-compose version 1.5.0
podman version 5.7.1
```

This confirms that we have both `podman` and `podman-compose` successfully installed on our system. Success!

___

## A Typical Podman project layout

Since Podman is fully OCI image compliant and can build and run containers from Dockerfiles, and Podman-compose is fully compatible with the compose.yaml script, we can use exactly the same layout as we would use for a Docker development environment. If you need additional info for this section, we recommend you to check the [typical Docker project layout](#) section.

___

## Images, build and run containers

We already know by now that Podman is fully OCI compliant and that it's CLI is mostly compatible with Docker. So, the process of managing images, build and run containers [is exacty the same as in Docker](#), with one (not so small) small caveat:

### Podman machine

The Podman Machine is a lightweight virtual machine (VM) that Podman uses to run Linux containers on systems that are not natively Linux, like macOS or Windows. On macOS/Windows, Linux kernel features like `namespaces` or `cgroups` don’t exist, so Podman creates a small VM (that uses QEMU under the hood) to provide a Linux environment. In Podman fashion, this VM is used strictly when needed.

So, in our current macOS host system, we need to create a Podman VM by using `podman machine init`, and we always need to start it up (`podman machine start`) before building or running our containers.

In contrast, Docker has it's daemon and VM active at all times.

___

Apart from the Podman machine, we will still need to pay attention to build arguments (for environment variables, such as our `$TOKEN`), during a `podman build` command, or to port-forwarding flags during a `podman run` commands such as we would in Docker. Business as usual!
___

## Using Podman to create separate images and containers

Let's enter the implementation phase of the chosen alternative technology for this class assignment - Podman.

As mentioned in the beginning, the actual process of implementation in this section will be almost identical to what we did in [docker](#using-docker-to-create-separate-images-and-containers). So, we'll fast track through some stages that have direct translatability and instead put a magnifying glass on the analysis of the differences.

___

### Initial Setup

This time, we actually need to run a few commands before we start to create Podman containers on macOS.

Since we don't have a running daemon (or a "podman desktop" application that would take care of that for us), and macOS can't run containers natively, we need to create a Linux virtual machine so that we can run the containers we create in their correct Linux environment. If this VM is not running, `podman run` will fail.

So, as mentioned [before](#initial-setup), we need to create a VM!

For that we run `podman machine init`. We could name it, but without that argument the machine will just be called `podman-machine-default`:

```
vitorbarros@MacBook-Air-de-Vitor-3 devops2526-1251995-1252009 % podman machine init
Looking up Podman Machine image at quay.io/podman/machine-os:5.7 to create VM
Extracting compressed file: podman-machine-default-arm64.raw: done  
Machine init complete
To start your machine run:

        podman machine start
```

Good! After that, as the previous command suggested, we just need to start it using `podman machine start`:

```
vitorbarros@MacBook-Air-de-Vitor-3 devops2526-1251995-1252009 % podman machine start
Starting machine "podman-machine-default"

This machine is currently configured in rootless mode. If your containers
require root permissions (e.g. ports < 1024), or if you run into compatibility
issues with non-podman clients, you can switch using the following command:

        podman machine set --rootful

API forwarding listening on: /var/folders/ql/f5wmyrc950550j5x0xtvhl5h0000gn/T/podman/podman-machine-default-api.sock

The system helper service is not installed; the default Docker API socket
address can't be used by podman. If you would like to install it, run the following commands:

        sudo /opt/homebrew/Cellar/podman/5.7.1/bin/podman-mac-helper install
        podman machine stop; podman machine start

You can still connect Docker API clients by setting DOCKER_HOST using the
following command in your terminal session:

        export DOCKER_HOST='unix:///var/folders/ql/f5wmyrc950550j5x0xtvhl5h0000gn/T/podman/podman-machine-default-api.sock'

Machine "podman-machine-default" started successfully
```

The success of this command tells us a lot of useful information, many of which that we already covered before:

- it states that podman is configured in rootless mode (better security!);
- it alerts us for root permission operations regarding ports (that we can't access ports < 1024), and that some docker-compatible tools might behave differently;
- it exposes a docker compatible API socket (allows tools like Compose to talk to podman as if it were docker);
- info about an optional helper installation to improve compatibility with docker API on macOS;

For our implementation this will be enough, and we don't need to do any extra action. Time to implement!

___

### Analysis of the problem

Since the translatability between podman and docker is so high, there will be few to no differences in the way that we need to approach the analysis of this problem. Reading the [analysis of the problem for docker](#analysis-of-the-problem), will already give you the correct framework on how to address the podman implementation for this alternative solution.

___

### Design of the Solution

The same principle applies for the design. If we replace `docker` for `podman` in our commands we will pretty much have the exact [same design solution as for the docker part](#design-of-the-solution), given that we already started our podman VM.

___

### Implementation

So, by yet again following the same logic, the implementation and verifications with podman will be exactly the same as in Docker.

Assuming that our podman VM is running, we can just replace all of our "docker" commands for "podman" commands. For example, `docker build` and `docker run` commands would be run as `podman build` and `podman run`. 

So, congratulations! We already know how to implement podman simply by [following the tutorial of part 1](#using-docker-to-create-separate-images-and-containers).

Let's not stop here though. Let's get our hands dirty and really find palpable proof of the differences in architecture, security, networking and integration that truly makes these two container managers different!

#### Identifying differences between Podman and Docker

Let's begin. We decided to choose the multi-stage build of the spring boot application to serve as the backdrop of our comparison.

From this point onwards we are assuming that we have both our docker daemon process and our podman VM running.

##### Identified difference #1: Build stage

So, to begin, we built a docker and a podman image of the same docker file:

```bash
docker build -f springBoot.Dockerfile --build-arg TOKEN=$TOKEN -t sprinboot:1.0 .
podman build -f springBoot.Dockerfile --build-arg TOKEN=$TOKEN -t sprinboot:1.0 .
```

Let's compare the images build! First, let's run `docker image ls`:

```
IMAGE                      ID             DISK USAGE   CONTENT SIZE   EXTRA
springbootmultistage:1.0   16770f940b28        381MB          118MB    U   
```

Let's now compare it with podman, by running `podman image ls`:

```
REPOSITORY                         TAG         IMAGE ID      CREATED       SIZE
localhost/springbootmultistage     1.0         c1ca4c2772ce  2 hours ago   260 MB
<none>                             <none>      dd6b2d918c07  2 hours ago   960 MB
docker.io/library/eclipse-temurin  17-jdk      32380a04c852  8 days ago    456 MB
docker.io/library/alpine           3.20        1e03d7e192cc  3 months ago  9.12 MB
```

Wow! What's all this?

Podman reports a slightly smaller disk size (260 mb) for our springbootmultistage container than the docker version (381MB). Well, this is not an identical metric, since docker reports **virtual size** and podman reports **actual disk size**. But nevertheless, podman is able to create slightly leaner containers, because it uses leaner OCI-native layers, avoids a daemons and kernel-level overheads, and re-uses shared layers more aggressively than docker.

But now, let's address the elephant in the room. What are all those extra images?

Docker automatically eliminates the intermediary images that are not referenced in the final stage of multi-stage build processes. For Docker, the "builder" stage of our .dockerfile is temporary and therefore eliminated after completion. 

Docker’s reasoning:
- Multi-stage builds are meant to produce only the final runtime image;
- Eliminating intermediate layers saves disk space and avoids cluttering the image list with “useless” builder layers.

However, podman keeps them all in cache! This allows us to see **all** layers from each building stage.

Podman's reasoning:
- Podman prioritizes reproducibility and caching efficiency. Keeping intermediate layers allows faster rebuilds if you modify only the later stages;
- We can also reuse the intermediate stages for other images without rebuilding them.

If we would like podman to behave like docker in this regard, we would need to manually remove the intermediary stages via `podman image prune --filter label=stage=intermediate`, or run `podman build --rm` during the build process.

Docker prioritizes disk efficiency that produce slower rebuilds, and Podman prioritizes faster rebuilds, at the cost of disk space.

##### Identified difference #2: Architecture and security

Let's now find proof if Podman is really rootless. 

Firstly, let's fire up some containers:

```bash
docker run -p 8080:8080 springbootmultistage:1.0
podman run -p 8081:8080 springbootmultistage:1.0
```

We mapped different host ports to not get issues and make sure everything is up and running on both containers (by checking http://localhost:8080/employees and http://localhost:8081/employees repectively).

Since we are running Podman in macOS (and consequently in a Podman Linux VM), we need to take a look inside the VM to find out if Podman truly runs rootless on his host or not. Let's get inside the VM:

```bash
podman machine ssh
```

And let's run `ps aux` to check our running processes. We found some interesting ones:

```
core        3845  0.3  2.5 1753760 51496 ?       Ssl  17:31   0:01 /usr/bin/podman --log-level=info system service
core        3923  0.0  0.1   7364  2692 ?        Ss   17:31   0:00 /usr/bin/conmon --api-version 1 -c 0c86600baf0a784402ebf6b4662c9bca7f213099002807ae1764ee921911564f -u 0c86600baf0a784402ebf6b4662c9bca7f21309900280
core        3925  2.8 11.1 2214656 222748 ?      Ssl  17:31   0:10 java -jar ./app-1.0.0.jar
```

So, the first line of code corresponds to the podman system service running (Ssl = sleeping in background with signal handling), and we confirm that this process is owned by our user (core) and not root! On macOS/Linux, this is effectively acting like the “daemon” but only for the CLI API. Containers themselves are child processes.

The middle line of code corresponds to `conmon`, our container monitor, also owned by core.

The last line of code is more familiar, it's our actual container running our spring boot app! And guess what? It's also run by core.

This really confirms not only rootless podman processes running, but also the execution of our rootless container!

Before moving forward, let's run a `ps aux | grep docker` command in our host machine to check out what's going on with Docker:

```
vitorbarros      18438   0.7  0.9 414343552  72400   ??  R     5:20PM   0:28.08 /Applications/Docker.app/Contents/MacOS/com.docker.backend services
vitorbarros      18462   0.0  0.1 412993600  10240   ??  S     5:20PM   0:00.96 /Applications/Docker.app/Contents/MacOS/com.docker.virtualization --kernel /Applications/Docker.app/Contents/Resources/linuxkit/kernel --cmdline init=/initd loglevel=1 root=/dev/vdb rootfstype=erofs ro vsyscall=emulate panic=0 eth0.dhcp eth1.dhcp linuxkit.unified_cgroup_hierarchy=1 console=hvc0   virtio_net.disable_csum=1 vpnkit.connect=connect://2/1999 --boot /Applications/Docker.app/Contents/Resources/linuxkit/desktop.img --disk /Users/vitorbarros/Library/Containers/com.docker.docker/Data/vms/0/data/Docker.raw --networkType gvisor --cpus 4 --memoryMiB 4096 --console-log /Users/vitorbarros/Library/Containers/com.docker.docker/Data/log/vm/console.log --watchdog --virtiofs /Users --virtiofs /Volumes --virtiofs /private --virtiofs /tmp --virtiofs /var/folders --rosetta
vitorbarros      18457   0.0  0.1 412090496   4880   ??  S     5:20PM   0:00.35 /Applications/Docker.app/Contents/MacOS/com.docker.build --log-no-timestamp
vitorbarros      18439   0.0  0.1 412128048   6192   ??  S     5:20PM   0:00.38 /Applications/Docker.app/Contents/MacOS/com.docker.backend fork
vitorbarros      18435   0.0  0.1 412126704   8384   ??  S     5:20PM   0:00.85 /Applications/Docker.app/Contents/MacOS/com.docker.backend
root               677   0.0  0.0 411900720    896   ??  Ss   Mon05PM   0:00.97 /Library/PrivilegedHelperTools/com.docker.vmnetd
vitorbarros      20476   0.0  0.0 410059408    224 s004  R+    5:42PM   0:00.00 grep docker
vitorbarros      19371   0.0  0.1 411946544   5216 s003  S+    5:30PM   0:00.16 docker run -p 8080:8080 springbootmultistage:1.0
```

Most of the processes of docker are also being run as my user vitorbarros, but let's zoom in on this line:

```
root               677   0.0  0.0 411900720    896   ??  Ss   Mon05PM   0:00.97 /Library/PrivilegedHelperTools/com.docker.vmnetd
```

Voilà! There we have it. This is a low-level helper vmnetd that is running as root. Docker Desktop needs root helpers for networking and virtualization tasks.

This is the main difference: Podman can run containers without touching root at all, while Docker always relies on VM/root helpers, increasing its security vulnerability.

##### Identified difference #3: Networking

Let's analyse the networking differences between docker and podman. Let's run `podman/docker network ls` commands:

In docker:

```
vitorbarros@Mac gradle_basic_demo % docker network ls
NETWORK ID     NAME      DRIVER    SCOPE
4edf001670b5   bridge    bridge    local
a9ede403ea78   host      host      local
e2a7448e436f   none      null      local
```

This shows us that docker always create three implicit networks:

- bridge: the default network for containers, managed by `dockerd` with NAT + iptables handles centrally;
- host: container shares the host network namespace. There's no isolation and no port mapping and exists even if never used;
- none: container gets no network at all.

These networks exist because Docker has a long-running daemon that predefines infrastructure up front.

In podman:

```
vitorbarros@Mac gradle_basic_demo % podman network ls
NETWORK ID    NAME        DRIVER
2f259bab93aa  podman      bridge
```

It shows us exactly one bridge network. The Default bridge network is created only when needed, is rootless-compatible and is implemented using `netavark` for networking and `pasta`/`slirpnetns` for rootless forwarding.

if we run `podman network inspect podman`:

```json
[
     {
          "name": "podman",
          "id": "2f259bab93aaaaa2542ba43ef33eb990d0999ee1b9924b557b7be53c0b7a1bb9",
          "driver": "bridge",
          "network_interface": "podman0",
          "created": "2026-01-24T23:33:58.373549576Z",
          "subnets": [
               {
                    "subnet": "10.88.0.0/16",
                    "gateway": "10.88.0.1"
               }
          ],
          "ipv6_enabled": false,
          "internal": false,
          "dns_enabled": false,
          "ipam_options": {
               "driver": "host-local"
          },
          "containers": {
               "48a49db1d9ff6d41fb1830018a19e37bdd60b8624d753f45eee729b193e18b22": {
                    "name": "springboot",
                    "interfaces": {
                         "eth0": {
                              "subnets": [
                                   {
                                        "ipnet": "10.88.0.2/16",
                                        "gateway": "10.88.0.1"
                                   }
                              ],
                              "mac_address": "0e:f0:6f:c3:89:9b"
                         }
                    }
               }
          }
     }
]
```

By looking at the `"driver": "bridge"`, we can attest that it's a bridge network. We also know that `netavark` handles rootless bridge networks in Podman since version 4. `"podman0"` is the virtual bridge interface created by `netavark`.

In summary: Podman does not pre-create conceptual networks like `host` or `none`. The main difference is that in Docker the central daemon owns the networking (with root privilege) and the networks exists even if unused, whereas in Podman the networking is designed to be rootless by default, created on demand and only real networks exist.

##### Identified difference #4: Integration

Let's first address what we have already noticed in terms of integration. Although Docker and Podman share a largely compatible CLI and can execute the same container workflows, the experiments above reveal different integration philosophies with the host system.

Docker integrates tightly with the operating system through a centralized, long-running daemon and a set of privileged helper services. Even on macOS, where containers run inside a Linux VM, Docker Desktop relies on root-owned components (such as `com.docker.vmnetd`) to manage networking, virtualization, and port forwarding. This daemon-centric approach leads Docker to predefine infrastructure upfront — such as implicit networks (`bridge`, `host`, `none`) and automatic cleanup of intermediate build stages — prioritizing convenience and disk hygiene at the cost of deeper system coupling and elevated privileges.

Podman, in contrast, integrates with the system in a minimal and user-scoped manner. As demonstrated inside the Podman VM, all relevant processes — the Podman service, the container monitor (`conmon`), and the application container itself — are executed under a non-root user, confirming Podman’s rootless-by-default model. Rather than relying on a permanent daemon, Podman spawns processes on demand, and its integration points (storage, networking, and process lifecycle) are bound to the user’s context rather than the system’s global state.

This difference is also visible in networking integration. Docker’s daemon pre-creates multiple conceptual networks regardless of usage, reflecting its assumption of centralized control and privileged execution. Podman, by contrast, exposes only a single real bridge network, created when needed and implemented using modern, rootless-friendly components (`netavark`, `pasta`, `slirp4netns`). Networking is thus an explicit capability rather than an always-on service.

___

###### Inside podman's VM

However, there is something we still haven't explored yet. Podman can integrate deeper with Linux through systemd services.

So, since we are running macOS and not linux, we can only generate a systemd service for our container *inside* the podman VM. The Podman VM will run systemd. The structure would take this form:

```
macOS
 └── podman machine (Linux VM)
      └── systemd (inside the VM)
           └── podman (rootless, user-scoped)
                └── containers
```

With systemd container integration we can do cool things such as autostart containers, manage container lifecycle and run Podman as a user-level service. However, we can **not** manage the VM lifecycle itself: that will be handled by `podman machine` on macOS.

So, let's give it a go and try to create a systemd service for our container!

Firstly let's ssh into the VM and run `systemctl --user status` to confirm that systemd is in there:

```bash
● localhost.localdomain
    State: running
    Units: 133 loaded (incl. loaded aliases)
     Jobs: 0 queued
   Failed: 0 units
    Since: Sat 2026-01-24 17:19:27 WET; 4h 14min ago
  systemd: 258.1-1.fc43
   CGroup: /user.slice/user-501.slice/user@501.service
           ├─app.slice
           │ └─podman.service
           │   ├─3845 /usr/bin/podman --log-level=info system service
           │   ├─3907 rootlessport
           │   └─3914 rootlessport-child
           ├─init.scope
           │ ├─1640 /usr/lib/systemd/systemd --user
           │ └─1642 "(sd-pam)"
           ├─session.slice
           │ └─dbus-broker.service
           │   ├─1698 /usr/bin/dbus-broker-launch --scope user
           │   └─1699 dbus-broker --log 10 --controller 9 --machine-id 600cf1447437446880a6e4d4a77a657d --max-bytes 100000000000000 --max-fds 25000000000000 --max-matches 5000000000
           └─user.slice
             ├─libpod-0c86600baf0a784402ebf6b4662c9bca7f213099002807ae1764ee921911564f.scope
             │ └─container
             │   └─3925 java -jar ./app-1.0.0.jar
             ├─libpod-conmon-0c86600baf0a784402ebf6b4662c9bca7f213099002807ae1764ee921911564f.scope
             │ └─3923 /usr/bin/conmon --api-version 1 -c 0c86600baf0a784402ebf6b4662c9bca7f213099002807ae1764ee921911564f -u 0c86600baf0a784402ebf6b4662c9bca7f213099002807ae1764ee921911564f -r /usr/bin/crun -b /var>
             ├─podman-pause-9d17f9ce.scope
             │ └─1686 catatonit -P
             └─rootless-netns-6f00a4a4.scope
```

Awesome! This is unambiguous proof of rootless operation, since all processes belong to user 501 (which is our mac0s user mapped into the VM).

Also, this section:

```bash
├─app.slice
│ └─podman.service
│   ├─3845 /usr/bin/podman --log-level=info system service
│   ├─3907 rootlessport
│   └─3914 rootlessport-child
```

Shows us that podman.service runs under systemd and lives in the app.slice, not system.slice. Another strong proof of rootless operation.

Also `└─rootless-netns-6f00a4a4.scope` clearly gives us proof of rootless operation.

And just to top it off before advancing:

```bash
└─user.slice
  ├─libpod-0c86600baf0a784402ebf6b4662c9bca7f213099002807ae1764ee921911564f.scope
  │ └─container
  │   └─3925 java -jar ./app-1.0.0.jar
```

Here's our container in all of its rootless glory, being a child of our user session. This shows that our Java process is a normal linux process. No daemons running it and no indirection.

Time to generate the service! Let's stop and delete our current container to start from scratch:

```bash
podman stop 0c86600baf0a
podman rm 0c86600baf0a
```

Now it's time to move inside Podman's VM. Then, let's start our container once manually:

```bash
podman run --name springboot -d -p 8081:8080 localhost/springbootmultistage:1.0 java -jar /app-1.0.0.jar
```

Let's generate a systemd unit for it:

```bash
podman generate systemd --name springboot --files --new
```

We get a message telling us that this is a deprecated command and that we should Quadlets instead (note from the authors: we tried and couldn't!), but it also generates us a `/container-springboot.service` file in our current directory:

```
DEPRECATED command:
It is recommended to use Quadlets for running containers and pods under systemd.

Please refer to podman-systemd.unit(5) for details.
/var/home/core/.config/containers/quadlets/container-springboot.service
```

Let's move the generated file to our user systemd folder:

```bash
mv container-springboot.service ~/.config/systemd/user/springboot.service
```

Reload our systemd units:

```bash
systemctl --user daemon-reload
```

And then start it!

```bash
systemctl --user enable --now springboot.service
```

We get this result:

```
Created symlink '/var/home/core/.config/systemd/user/default.target.wants/springboot.service' → '/var/home/core/.config/systemd/user/springboot.service'.
```

Promising! Let's check the springboot service status:

```bash
systemctl --user status springboot.service
● springboot.service - Podman container-springboot.service
     Loaded: loaded (/var/home/core/.config/systemd/user/springboot.service; enabled; preset: ::disabled)
    Drop-In: /usr/lib/systemd/user/service.d
             └─10-timeout-abort.conf
     Active: active (running) since Sat 2026-01-24 22:59:35 WET; 8min ago
 Invocation: ec39fb791c95496aa4424dd4aa011405
       Docs: man:podman-generate-systemd(1)
   Main PID: 3366 (conmon)
      Tasks: 16 (limit: 2139)
     Memory: 19.2M (peak: 35.1M)
      Tasks: 16 (limit: 2139)
     Memory: 19.2M (peak: 35.1M)
        CPU: 186ms
     CGroup: /user.slice/user-501.slice/user@501.service/app.slice/springboot.service
             ├─3350 rootlessport
             ├─3357 rootlessport-child
             └─3366 /usr/bin/conmon --api-version 1 -c dafa565cc7bb8f32986e0ac4d7c72a73630d175d697fdb7cba4f7ce8b2cf0a8b -u dafa565cc7bb8f32986e0ac4d7c72a73630d175d697fdb7cba4f7ce8b2cf0a8b -r /usr/bin/crun -b /var/h
```

Success!!! Our `springboot.service` is loaded from our user systemd directory, and it will now start automatically with our user session!

Let's test it!

```bash
podman machine stop
```

Expectedly, we get no output in http://localhost:8081/employees.

```bash
podman machine start
```

Let's check it again http://localhost:8081/employees:

```Json
{"_embedded":{"employeeList":[{"id":1,"firstName":"Bilbo","lastName":"Baggins","role":"burglar","name":"Bilbo Baggins","_links":{"self":{"href":"http://localhost:8081/employees/1"},"employees":{"href":"http://localhost:8081/employees"}}},{"id":2,"firstName":"Frodo","lastName":"Baggins","role":"thief","name":"Frodo Baggins","_links":{"self":{"href":"http://localhost:8081/employees/2"},"employees":{"href":"http://localhost:8081/employees"}}}]},"_links":{"self":{"href":"http://localhost:8081/employees"}}}
```

Here are our favourite hobbits!

Take that Docker, this is **NATIVE LEVEL**, rootless Linux integration!

___

In summary, Docker integrates as a background platform service, abstracting complexity behind a privileged daemon, while Podman integrates as a native user tool, favoring transparency, security, and composability. The commands and outputs observed throughout this comparison provide concrete, observable proof that these differences are architectural rather than merely philosophical.

___

## Summary of part1-alt of CA4

In this Podman project tutorial we:

- Built a multi-stage Podman image for the Spring Boot application, achieving slightly leaner image sizes compared to Docker;
- Verified rootless container execution inside the Podman VM, confirming enhanced security without requiring privileged daemons;
- Explored Podman’s daemonless architecture, where containers are managed as regular user processes;
- Integrated the container with systemd, enabling automatic startup, restart, and lifecycle management under the user session;
- Examined networking differences, highlighting Podman’s on-demand bridge network and rootless-friendly implementations (`slirp4netns` and `netavark`) versus Docker’s pre-defined networks;
- Managed container builds and caching, observing Podman keeps intermediate layers for reproducibility and faster rebuilds, while Docker cleans intermediates for disk efficiency;
- Compared Docker and Podman integration philosophies, showing Podman prioritizes transparency, security, and composability, while Docker relies on a central daemon and privileged helpers;
- Validated container functionality post-VM restart, confirming systemd-managed Podman containers auto-start without manual intervention;
- Provided a hands-on comparison of container behavior, performance, and system integration between Docker and Podman in a development scenario.

___

## Using Podman to create a two-container development environment for running Building REST Services with Spring app

In this part 2, we will continue the implementation phase of the chosen alternative technology for this class assignment - Podman.

Much of the implementation will mirror what we did in Docker￼. Therefore, we’ll move quickly through the directly translatable steps and focus our attention on analyzing the key differences and nuances that Podman introduces.

___

### Initial setup

No additional setup is required for this part, as the Podman VM and all necessary system configurations were already completed in Chapter 3 Part.

___

### Analysis of the problem

Since Podman and Docker share highly compatible workflows, the problem analysis from Docker still applies. We can use the same reasoning to define container interactions and dependencies, now adapting it for multi-container orchestration with Podman Compose.

___

### Design of the Solution

The same principle applies for the design. If we replace `docker compose` with `podman-compose` in our commands, we will essentially have the exact same [design solution as in the Docker part](#design-of-the-solution)￼, now running under our Podman environment.

___

### Implementation

By following the same approach, the implementation and verification of a two-container development environment with Podman is almost identical to Docker.

With the Podman VM already running, we can replace all `docker compose` commands with their `podman-compose` equivalents, allowing us to build and run the multi-container setup seamlessly.

In this part, we will focus on exploring the differences between Docker Compose and Podman Compose, as well as how volumes and bind mounts behave in Podman compared to Docker.

#### Identifying differences between Podman and Docker

##### Identified difference #4: compose

There are two ways to run multi-container setups with Podman: podman-compose (hyphenated) and the newer integrated podman compose (no hyphen). 

Both can read standard `compose.yaml` files, but they differ significantly in architecture, integration, and handling of volumes and networks.

We’ll observe container creation, networking, volume handling, and any errors.

___

###### podman-compose

The legacy podman-compose is a standalone Python tool that translates Compose files into Podman commands.

Run the command:

```bash
podman-compose up
```

Observed output:

```bash
podman-compose up
7998f853560373242d5f9f4588446e6d47db867bd70392b7fb8ac7dbbd6ec254
96d36345cdc485e76fe18fbf35f65ad3327f60acf5f40fcd19cdafee43d8f914
[db]  | TCP server running at tcp://10.89.0.10:9092 (others can connect)
[db]  | Web Console server running at http://10.89.0.10:8082 (others can connect)
```

What this shows:
- containers start correctly and services are reachable;
- container IDs are printed directly, reflecting manual orchestration;
- networking is created indirectly and may persist across runs;
- cleanup and reuse of names or networks can require manual intervention.

This confirms that `podman-compose works for existing Compose files, but behavior depends on the external wrapper rather than Podman itself.

###### podman compose

Introduced in Podman 3.x and later, is the official Compose implementation, built directly into Podman. Run:

```bash
podman compose up
```

Expected output:

```bash
podman compose up
>>>> Executing external compose provider "/usr/local/bin/docker-compose". Please see podman-compose(1) for how to disable this message. <<<<

[+] Running 2/2
 ✔ Container db   Created                                                                    0.1s 
 ✔ Container web  Created                                                                    0.0s 
Attaching to db, web
db  | TCP server running at tcp://10.89.0.12:9092 (others can connect)
db  | Web Console server running at http://10.89.0.12:8082 (others can connect)
```

What this output shows:
- containers are created and tracked cleanly by Podman;
- status output is structured and similar to Docker Compose;
- networking is created automatically and reliably.
- volumes and bind mounts are user-scoped, matching Podman’s rootless model.
- fewer edge-case errors related to container naming or stale networks.

This demonstrates that podman compose is more predictable, maintainable, and closely aligned with Podman’s internal architecture.

___

###### Comparison 


| Feature | Docker Compose | podman-compose (legacy) | podman compose (modern) |
|--------|----------------|--------------------------|--------------------------|
| How it works | Uses a central Docker service (daemon) | Python tool that calls Podman | Built directly into Podman |
| Runs as root? | Yes (daemon runs as root) | No, runs as your user | No, runs as your user |
| Compose file support | Native Docker Compose files | Works with older Docker files | Works like Docker Compose v2 |
| Networking | Automatically created by Docker | Created when needed, sometimes tricky | Automatically created and reliable |
| Volumes | Managed globally by Docker | Stored in user space | Stored in user space, predictable |
| SELinux support | Mostly hidden from user | Often needs `:z` or `:Z` flags | Clear and consistent behavior |
| Container control | Docker daemon manages everything | Python wrapper manages containers | Podman manages containers directly |
| Maintenance | Actively maintained | Mostly legacy | Actively maintained |
| Stability | Very stable | Can have small issues | Most stable option in Podman |
| When to use | Standard Docker environments | Keeping old Docker workflows | Recommended for Podman users |

- docker Compose: Central daemon with privileged helpers for networking and volumes; simple and predictable but requires root-level components;
- podman-compose: Useful for maintaining existing Docker Compose workflows;
- podman compose: Preferred for reliable, fully rootless multi-container setups with tight integration into Podman’s networking, volumes, and lifecycle.

In our project, we use `podman-compose up` to maintain compatibility with the existing Docker Compose files while taking advantage of Podman’s rootless architecture.

___

##### Identified difference #5: Bind mounts and volumes

Since we are running a volume in our `compose.yaml` file for our database's persistence, let’s explore and demonstrate how Docker and Podman handle volumes and bind mounts. We’ll run containers with the same setup and inspect the differences.


###### Running containers with mounts

We start by running the same Spring Boot container with a volume and a bind mount:

```bash
# Docker
docker run -d --name sb_docker \
  -v springboot_data:/app/data \
  -v /Users/marcelosirocha/springboot_bind:/app/bind \
  -p 8080:8080 springboot:1.0

# Podman
podman run -d --name sb_podman \
  -v springboot_data:/app/data \
  -v /Users/marcelosirocha/springboot_bind:/app/bind \
  -p 8081:8080 springboot:1.0
```

Here we mapped:
- `springboot_data:/app/data` volume for engine-managed persistent storage that survives container removal;
- `/Users/...:/app/bind` bind mount for direct access to host files (live updates from host to container and back).
- ports (8080 Docker, 8081 Podman) avoids conflicts when running both containers simultaneously.

___

###### Inspecting mounts

Let’s see what Docker and Podman report for our mounts:

```bash
# Docker
docker inspect sb_docker --format '{{json .Mounts}}'

# Podman
podman inspect sb_podman --format '{{json .Mounts}}'
```

Docker output snippet:

```json
[
  {"Type":"volume","Source":"/var/lib/docker/volumes/springboot_data/_data","Destination":"/app/data","RW":true},
  {"Type":"bind","Source":"/host_mnt/Users/marcelosirocha/springboot_bind","Destination":"/app/bind","RW":true}
]
```

Podman output snippet:

```json
[
  {"Type":"volume","Source":"/home/core/.local/share/containers/storage/volumes/springboot_data/_data","Destination":"/app/data","RW":true},
  {"Type":"bind","Source":"/Users/marcelosirocha/springboot_bind","Destination":"/app/bind","RW":true}
]
```

Looking at the outputs, we notice a key difference:
- docker volumes are stored under `/var/lib/docker/volumes/...`, managed by the Docker daemon. Docker handles persistence, permissions, and storage isolation. Volumes survive container removal;
- podman volumes are stored under `~/.local/share/containers/storage/volumes/...` because Podman is rootless by default. Behavior is similar, but the user owns the files directly, improving security.

Bind mounts are identical in both engines (although Podman might require some explicit flags), the host path is mapped directly into the container (/Users/...:/app/bind). Changes inside the container immediately reflect on the host, making them ideal for development.

___

###### Testing persistence

Now we’ll test how volumes and bind mounts behave by creating files inside each container:

```bash
# Podman
podman exec sb_podman sh -c "echo 'Podman Volume' > /app/data/test.txt"
podman exec sb_podman sh -c "echo 'Podman Bind' > /app/bind/test.txt"

# Docker
docker exec sb_docker sh -c "echo 'Docker Volume' > /app/data/test.txt"
docker exec sb_docker sh -c "echo 'Docker Bind' > /app/bind/test.txt"
```

Here we wrote to both the volume `/app/data` and the bind mount `/app/bind` in each container.

___

Now, let’s check the files on the host to see where the data actually lives:

```bash
# Docker volume
ls /var/lib/docker/volumes/springboot_data/_data
# Podman volume
ls ~/.local/share/containers/storage/volumes/springboot_data/_data
# Bind mounts
ls /Users/marcelosirocha/springboot_bind
```

We can see:
- volume files persist even after container removal;
- bind mount files are directly visible and editable on the host;
- the only real difference is the storage path of volumes.

###### Removing containers

Now let’s test persistence by stopping and removing the containers. This will show us whether the data in volumes and bind mounts survives container removal:

```bash
docker stop -f sb_docker
docker rm -f sb_docker

podman stop -f sb_podman
podman rm -f sb_podman
```

Next, let’s check the host directories again:

```bash
ls /var/lib/docker/volumes/springboot_data/_data
ls ~/.local/share/containers/storage/volumes/springboot_data/_data
ls /Users/marcelosirocha/springboot_bind
```

We can see that:
- volume files remain intact, proving they persist independently of the container;
- bind mount files are still visible on the host, showing direct host access;
- the main difference remains the volume storage path;

This shows the main difference between the two mount types: volumes are managed by Docker or Podman and keep their data even if the container is deleted, while bind mounts directly use files from the host.

Both types keep the data after removing the container, but ownership behaves differently: Docker volumes are owned by root inside the container, whereas Podman volumes usually keep the same user as the host, because Podman runs rootless by default. Bind mounts always keep the host’s file ownership, so changes are immediately reflected on the host.

##### Analysing network implementation

Even though it's not exactly an identified difference, but to really just to really top it off, let's analyse Podman's network status now, via `podman network ls`:

```
NETWORK ID    NAME                   DRIVER
92422348bcfb  ca4-part2_app_network  bridge
2f259bab93aa  podman                 bridge
```

As we can see, this time podman created a new network specifically for our orchestration (that was defined in our compose file), called "ca4-part2_app_network". This will be the network our created containers will share to communicate with each other (the app with the database).

Let's now inspect the network itself, via `podman network inspect ca4-part2_app_network`:

```json
[
     {
          "name": "ca4-part2_app_network",
          "id": "92422348bcfb839f9ccd701d73cbce6cc1427354c7a1190ab963b6bcb67b43ab",
          "driver": "bridge",
          "network_interface": "podman1",
          "created": "2026-01-25T20:56:41.276110166Z",
          "subnets": [
               {
                    "subnet": "10.89.0.0/24",
                    "gateway": "10.89.0.1"
               }
          ],
          "ipv6_enabled": false,
          "internal": false,
          "dns_enabled": true,
          "labels": {
               "com.docker.compose.config-hash": "7e25ab8675557a284d733dc185748e51f14b3c0604dc48dacf418759e730e03e",
               "com.docker.compose.network": "app_network",
               "com.docker.compose.project": "ca4-part2",
               "com.docker.compose.version": "2.40.3"
          },
          "options": {
               "isolate": "true"
          },
          "ipam_options": {
               "driver": "host-local"
          },
          "containers": {
               "0551f7a64c33b147db28eaf824f6481f42f17ddde485424c7659153eb6ff6495": {
                    "name": "web",
                    "interfaces": {
                         "eth0": {
                              "subnets": [
                                   {
                                        "ipnet": "10.89.0.3/24",
                                        "gateway": "10.89.0.1"
                                   }
                              ],
                              "mac_address": "da:fc:51:6a:19:2a"
                         }
                    }
               },
               "14fc5612ba2af15cbe85c3b28674db78420a08815777bc41578d79d49954bd51": {
                    "name": "db",
                    "interfaces": {
                         "eth0": {
                              "subnets": [
                                   {
                                        "ipnet": "10.89.0.2/24",
                                        "gateway": "10.89.0.1"
                                   }
                              ],
                              "mac_address": "06:94:cf:79:54:d3"
                         }
                    }
               }
          }
     }
]
```

Great! So, we have a new "podman1" network interface, using the `bridge` driver (which is a strong rootless indicator) created specifically for our web and db containers!

So, all of this is expected from what we have seen before from the theory and the implementation of part 1 of Podman.

___

## Summary of part2-alt of CA4

In this Podman tutorial we:
- Ran a multi-container Spring Boot + H2 setup using podman-compose (legacy) and podman compose (modern), highlighting reliability and integration differences;
- Compared Docker vs Podman mounts: volumes persist after container removal, bind mounts reflect host files live, and ownership differs;
- Verified data persistence, container communication, and port mapping (8080 Docker, 8081 Podman);
- Demonstrated Podman’s rootless, daemonless model, fully compatible with standard Compose files;
- Verified Podman networking: a dedicated bridge enables container communication with isolated, predictable IPs.

___

# Conclusion and self-evaluation

Given the distribution of work, each team member contributed roughly equally between writing the report and implementing container manager workflows, resulting in a 50% / 50% workload split.

As part of a class assignment focused on technologies that improve software automation and team productivity, we explored and applied the core concepts behind container management tools. We examined several solutions for provisioning and managing containers, including tools that abstract and automate container creation, networking, and lifecycle management. Through this work, we gained an understanding of how these tools simplify environment setup, ensure consistency across development and deployment systems, and reduce manual configuration errors. We also implemented and used container management tooling in practice, building and launching real containerized environments, coordinating networking and shared resources between containers, and integrating these environments into our application workflow and the production of this technical report.
