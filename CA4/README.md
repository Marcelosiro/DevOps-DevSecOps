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

In this section, we first dive deeper into Docker’s architecture ...  BLABLBALBLABLALLABLBALBA

### Docker architecture

```
 ┌─────────────────────────────┐  
 │  Client                     │  
 │                             │  
 │                             │  
 │                             │  
 │                             │  
 │                             │  
 │                             │  
 │                             │  
 │                             │  
 │                             │  
 │                             │  
 │                             │  
 │                             │  
 │                             │
 │                             │
 │                             │  
 │                             │  
 └─────────────────────────────┘



┌─────────────────────────────┐    ┌─────────────────────────────┐    ┌─────────────────────────────┐
│        Docker Client         │    │         Docker Host         │    │       Docker Registry        │
│                             │    │                             │    │                             │
│   docker build             │    │     ┌─────────────────┐     │    │       [Ubuntu]             │
│     docker pull  ⬇           │────▶│     │ Docker Daemon   │     │◀───│       [Docker]             │
│  ▶ docker run                │────▶│     └─────────────────┘     │    │       [Images]             │
│                             │    │          │           │          │    │                             │
└─────────────────────────────┘    │          v           v          │    └─────────────────────────────┘
                                   │   ┌─────────────┐ ┌─────────────┐ │
                                   │   │ Containers  │ │   Images    │ │
                                   │   └─────────────┘ └─────────────┘ │
                                   └─────────────────────────────────┘
                                   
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


Here’s a detailed diagram showing multiple containers created from the same image and with shared layers:
```
                     ┌─────────────────────────┐
                     │       Docker Image       │
                     │  (Blueprint for App)    │
                     └─────────────────────────┘
                               │
             ┌─────────────────┼─────────────────┐
             │                 │                 │
       ┌────────────┐    ┌────────────┐    ┌────────────┐
       │  Base OS   │    │ Libraries  │    │ App Code & │
       │  (Ubuntu)  │    │ & Binaries │    │ Config     │
       └────────────┘    └────────────┘    └────────────┘
             │                 │                 │
             └───────────Layers (immutable)──────┘
                               │
                        Version Tags: v1.0, v1.1
                               │
      ┌────────────────────────┴─────────────────────────┐
      │             Running Containers (Instances)       │
      └────────────────────────┬─────────────────────────┘
             ┌────────────────┴───────────────┐
             │                                │
    ┌─────────────────────┐          ┌─────────────────────┐
    │   Container A        │          │   Container B        │
    │   (App running)      │          │   (App running)      │
    │  PID/Network/FS isolated │      │  PID/Network/FS isolated │
    └─────────────────────┘          └─────────────────────┘
             │                                │
   Shares layers with image (Base OS, Libraries, App code)
             │                                │
     Independent runtime state (logs, runtime data)
             │                                │
             └───────── Same host OS kernel ─────────────┘
```
Containers A and B, run independently of the same image, sharing layers but maintaining separate runtime states. They share the host OS kernel but remain isolated in processes, network, and filesystem, combining efficiency, portability, and reliable isolation.

#### Dockerfile
A Dockerfile is a plain text file that contains a set of instructions to build a Docker image. Think of a Dockerfile as a **recipe** for Docker image!

Dockerfiles make **image creation repeatable, automated, and versionable**. Instead of manually installing software, copying files, or configuring environments every time we want a container, we write it once in a Dockerfile, and Docker handles the rest. This makes your builds repeatable, predictable, and easy to share.

##### How a Dockerfile works

When we run `docker build`, Docker reads our Dockerfile **line by line** and executes each instruction, creating a layer in the image for every step. These layers are stacked, cached, and reusable, which is why builds can be fast and efficient.

Here are the most common type of instructions in a Dockerfile:









dockerfile syntax


multi-stage builds

___

### Containers 


#### Commands

docker build

```
docker build -t myapp:latest .
```




___

#### persisting data

___

### Installing and setting up Docker

___

### A typical Docker project layout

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

falar do --no-cache
___

#### Step 2: _Version2_

___

#### Step 3: _Version3_

criar o jar com gradlew bootjar, para conseguirmos ter o executavel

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









