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

Docker can be understood by focusing on three key aspects, each highlighting a crucial part of its functionality:
- **Docker Architecture** – Understanding how the client, daemon, and registries work together;
- **Docker Images** – How applications are packaged, versioned, and reused;
- **Docker Containers** – How containers are created, configured, run, and managed at runtime.

Together, these areas reveal how Docker builds, distributes, and runs applications efficiently, a foundation to explore and master!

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

___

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

```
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


adicionar esquema !!!!!!!!!!!!!!!!!!!!!!!!!!!!!! SE HOUVER TEMPO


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

### Compose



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

> Note: Some are explained in more detail in the [runtime configuration](#runtime-configuration) on Docker Containers.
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

```
brew install --cask docker
```

Alternatively, Docker can be installed by downloading it directly from the official website: https://www.docker.com/products/docker-desktop/.

After installation, start Docker Desktop and verify it by running:

```
docker --version
```

To confirm everything is working, run a test container:

```
docker run hello-world
```

Docker will download the image from Docker Hub if it’s not already present and run a container that prints a welcome message.

___

### A typical Docker project layout

A typical Docker project is centered around a `Dockerfile`, which defines how an image is built and how containers based on that image run. 

Depending on the application’s complexity, the project structure can range from very simple to more organized and modular.

#### Single container project (one Dockerfile)

For small apps, one container is enough, and everything can live in a single folder:

```
my-docker-project/
│
├── Dockerfile              # Image build instructions
├── .dockerignore           # Files to exclude from the build
├── src/                    # Application source code
└── README.md               # Project notes
```

Alternatively, for projects with different environments, multiple `Dockerfiles` can coexist in the same folder, each with a unique name to build the desired version easily:

```
my-docker-project/
│
├── Dockerfile.dev          # Dockerfile for development
├── Dockerfile.test         # Dockerfile for testing
├── Dockerfile.prod         # Dockerfile for production
├── .dockerignore           # Files to exclude from builds
├── src/                    # Application source code
└── README.md               # Project notes
```

This setup keeps the project organized and makes it easy to build images for different environments with commands like:
```
docker build -f Dockerfile.dev -t myapp:dev .
```
It’s necessary to specify the `Dockerfile` name.

___

#### Multi-container project (multiple services)

For more complex apps with multiple services (like a web server and a database), each service gets its own folder and Dockerfile. Docker Compose ties everything together:

```
my-docker-project/
│
├── compose.yml      # Starts and connects all containers
│
├── app/
│   ├── Dockerfile           # Builds the application container
│   └── src/
│
├── db/
│   └── Dockerfile          # Builds the database container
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

Before we start building Docker images and running containers, we need to prepare our workspace. First, we create a dedicated folder `CA4/CA4-part1` in your repository to keep the assignment organized.

The next step is to initialize Docker for our project. Docker provides a convenient `docker init` command that generates all the necessary configuration files with sensible defaults.

The output should look like this:
```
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

```
? What application platform does your project use? Java
? What's the relative directory (with a leading .) for your app? .
? What version of Java do you want to use? 17
? What port does your server listen on? 8080
```
>Note: For this assignment, it’s recommended to follow these same answers.

The port is now important we can change it later.
___

After the confirmation, Docker generates the files:
```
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
  1. Build inside the container: The server is cloned and compiled entirely within the Docker image using a single Dockerfile;
  2. Build on the host: The server is built on the host machine first, and the resulting artifact (JAR file) is copied into the Docker image;
  3. Multi-stage builds: The build and runtime stages are separated to produce a smaller and more efficient final image;
  
- Additional tasks include:
  - Inspecting the images with docker history to understand how each command affects the image layers and overall size;
  - Monitoring container resource usage in real time (CPU, memory, network, and disk I/O) to evaluate performance and efficiency.

>Note: We did a deep analysis and work on Spring Boot and Rest service on our previous assignment, but just as a quick reminder: Spring Boot is a framework that simplifies building and running Java applications by providing embedded servers, automatic configuration, and pre-packaged dependencies. In this project, it hosts a REST service, which exposes application functionality over HTTP endpoints, allowing clients to interact with resources without directly accessing the database. 

___

### Design of the solution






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

```
# syntax=docker/dockerfile:1
FROM ubuntu:22.04
```
Defines the Dockerfile syntax and sets Ubuntu 22.04 as the base image. This provides a minimal Linux operating system on which all other `Dockerfile` instructions will run.

___

```
RUN apt-get update && apt-get install -y git openjdk-17-jdk
```

First updates the package list and installs the required software.  
Git is required to clone the project repository, and `openjdk-17-jdk` provides the Java compiler and runtime needed to build and run the server. Both commands are combined to reduce the number of image layers.

___

```
ARG TOKEN
ENV TOKEN=$TOKEN
```
Declares a build-time variable named `TOKEN`. This value is passed when building the image and is not hardcoded into the `Dockerfile`;  
Converts the build argument into an environment variable so it can be used by later commands during the image build process.

> Note: This is the same environment variable used in the others class assignments. 
___

```
RUN git clone "https://x-access-token:${TOKEN}@github.com/devops2526-1251995-1252009/devops2526-1251995-1252009.git"
```

The repository is downloaded directly into the container during the build, which means the application is compiled and executed entirely inside the image.

___

```
WORKDIR /devops2526-1251995-1252009/CA2/CA2-part1/gradle_basic_demo
```  

Sets the working directory inside the container to the folder that contains the Gradle project. All following commands (including CMD) are executed from this location.

___
```
Expose 59001
```
 
The application listens on port 59001. This does not publish the port by itself but signals which port should be mapped when the container is run.

___

```
CMD ["./gradlew", "runServer"]
```

Executed the command when the container starts. It uses the Gradle wrapper included in the project to build and run the server automatically.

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

With the `hatServer.Dockerfile` completed, the next step is to build the image and run a container to verify that the server starts correctly and can be accessed from the host.

___

##### Validation

First we need to build the Docker image. Since the `Dockerfile` has a custom name, it must be specified explicitly with `-f`:

```
docker build -f chatServer.Dockerfile --build-arg TOKEN=<GITHUB_TOKEN> -t chatserver:1.0 .
```

Explanation:
- `--build-arg TOKEN=<GITHUB_TOKEN>` passes the Git access token as a build-time argument;
- `-t chat-server:v1` tags the resulting image as chat-server:v1;
- `.` uses the current directory as the build context.

The output should look like this:

```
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

```
docker build --no-cache -f chatServer.Dockerfile --build-arg TOKEN=<GITHUB_TOKEN> -t chatserver:1.0 .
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
```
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

To connect to the chat server, open another terminal and run:
```
nc localhost 59001
```
or equivalently:
```
nc 127.0.0.1 59001
```

Then, the server will then ask for a name:
```
SUBMITNAME
Marcelo
NAMEACCEPTED Marcelo
ola
MESSAGE Marcelo: ola
```

The chat server is running correctly in Docker and client connections work as expected. Great job!

___

#### Step 2: _Version1: Building the Spring application inside the container_

As this `Dockerfile` follows the same approach of step1, some instructions are similar to the `chatServer.Dockerfile` (base image, installing dependencies, setting the token). Those will not be repeated here.

We will focus on the instructions that differ or are specific to building and running the Spring Boot REST service.

___

```
RUN git clone "https://x-access-token:${TOKEN}@github.com/devops2526-1251995-1252009/devops2526-1251995-1252009.git" && \
    cd devops2526-1251995-1252009 && \
    git switch CA2-part2
```
Clones the repository and switches to the branch containing the Spring Boot project.

___

```
WORKDIR /devops2526-1251995-1252009/CA2/CA2-part2
```

Sets the working directory to the Spring Boot project folder. 

___

```
RUN ./gradlew build
```
Compiles the project and generates the Spring Boot JAR file inside the container.

___

```
EXPOSE 8080
```
Signals that the application listens on port 8080. 

___

```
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


First, build the image by specifying the `Dockerfile` and the Git token variable:
```
docker build -f springBoot.Dockerfile --build-arg TOKEN=<GITHUB_TOKEN> -t springboot:1.0 .
```

The output should look like this:
```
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

After the build completes, we can run a container and map the container port to the host:

```
docker run -p 8080:8080 springboot:1.0
```

The output should look like this:

```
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

Success! 

The Spring Boot REST service is now running and can be accessed at http://localhost:8080. Everything is up and ready to interact with!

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

```
# syntax=docker/dockerfile:1
FROM alpine:3.20
```

Uses Alpine Linux 3.20 as the base image.  
Alpine is extremely lightweight (around 5 MB), which makes the final Docker image smaller and faster to download. Since this version only needs a Java runtime to run the pre-built JAR, a minimal base is sufficient.

___

```
RUN apk update && apk add --no-cache openjdk17-jre
```
Installs OpenJDK 17 runtime only, **no compiler needed**:
- the JRE (Java Runtime Environment) is enough because the application has already been compiled into a JAR on the host;
- `--no-cache` ensures package indexes are not saved in the image, reducing its size.

___

```
COPY ./basic_demo-0.1.0.jar .
```

Copies the pre-built JAR file into the container:
- The JAR must include all compiled classes and dependencies needed to run the server;
- By copying a ready-to-run JAR, the container doesn’t need to compile code or fetch dependencies.

___

```
EXPOSE 59001
```

Declares that the server listens on port 59001. It **doesn’t publish the port** by itself,  the mapping happens with the `-p flag during docker run.

___

```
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

```
docker build -f chatServerHostBuild.Dockerfile -t chatserver:2.0 .
```

Expected output:
```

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

To run the container, map the container port to the host and start it:
```
docker run -p 59001:59001 chatserver:2.0
```

The output should be simple, indicating the server is running:
```
The chat server is running...
```

___

#### Step 4: _Version 2: Spring Boot built on the host_

This approach is similar to step 3, it is compiled on the host machine, producing a JAR file that is copied into a lightweight container. 

Since most sections are similar to the `chatServerHostBuild.Dockerfile`, so only the key differences will be explained.

Below is a section-by-section explanation of the `springBootHostBuild.Dockerfile`.

___

```
COPY ./app-1.0.0.jar .
```

Copies the pre-built Spring Boot JAR into the container.

Note: Before building this image, the JAR must be created on the host using:

```
./gradlew bootJar
```

This creates a fully **executable JAR**: it includes all compiled classes, bundles all dependencies.

___

```
EXPOSE 8080
```

Update the port 8080  the application listens on.

___

```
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

First, build the Docker image using the host-built JAR:
```
docker build -f springBootHostBuild.Dockerfile -t springboot:2.0 .
```

The output should look like this:

```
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

___

Now, to run the container, map the container port to the host and start it:

```bash
docker run -p 8080:8080 springboot:2.0               
```

The server starts, and the output should show Spring Boot initializing:

```bash

  .   ____          _            __ _ _
 /\\ / ___'_ __ _ _(_)_ __  __ _ \ \ \ \
( ( )\___ | '_ | '_| | '_ \/ _` | \ \ \ \
 \\/  ___)| |_)| | | | | || (_| |  ) ) ) )
  '  |____| .__|_| |_|_| |_\__, | / / / /
 =========|_|==============|___/=/_/_/_/
 :: Spring Boot ::                (v3.2.5)

2026-01-19T04:34:46.851Z  INFO 1 --- [           main] payroll.PayrollApplication               : Starting PayrollApplication v1.0.0 using Java 17.0.16 with PID 1 (/app-1.0.0.jar started by root in /)
2026-01-19T04:34:46.854Z  INFO 1 --- [           main] payroll.PayrollApplication               : No active profile set, falling back to 1 default profile: "default"
2026-01-19T04:34:47.354Z  INFO 1 --- [           main] .s.d.r.c.RepositoryConfigurationDelegate : Bootstrapping Spring Data JPA repositories in DEFAULT mode.
2026-01-19T04:34:47.406Z  INFO 1 --- [           main] .s.d.r.c.RepositoryConfigurationDelegate : Finished Spring Data repository scanning in 47 ms. Found 2 JPA repository interfaces.
2026-01-19T04:34:47.707Z  INFO 1 --- [           main] o.s.b.w.embedded.tomcat.TomcatWebServer  : Tomcat initialized with port 8080 (http)
2026-01-19T04:34:47.718Z  INFO 1 --- [           main] o.apache.catalina.core.StandardService   : Starting service [Tomcat]
2026-01-19T04:34:47.718Z  INFO 1 --- [           main] o.apache.catalina.core.StandardEngine    : Starting Servlet engine: [Apache Tomcat/10.1.20]
2026-01-19T04:34:47.750Z  INFO 1 --- [           main] o.a.c.c.C.[Tomcat].[localhost].[/]       : Initializing Spring embedded WebApplicationContext
2026-01-19T04:34:47.751Z  INFO 1 --- [           main] w.s.c.ServletWebServerApplicationContext : Root WebApplicationContext: initialization completed in 819 ms
2026-01-19T04:34:47.772Z  INFO 1 --- [           main] com.zaxxer.hikari.HikariDataSource       : HikariPool-1 - Starting...
2026-01-19T04:34:47.925Z  INFO 1 --- [           main] com.zaxxer.hikari.pool.HikariPool        : HikariPool-1 - Added connection conn0: url=jdbc:h2:file:./data/payrolldb user=SA
2026-01-19T04:34:47.927Z  INFO 1 --- [           main] com.zaxxer.hikari.HikariDataSource       : HikariPool-1 - Start completed.
2026-01-19T04:34:47.940Z  INFO 1 --- [           main] o.s.b.a.h2.H2ConsoleAutoConfiguration    : H2 console available at '/h2-console'. Database available at 'jdbc:h2:file:./data/payrolldb'
2026-01-19T04:34:48.068Z  INFO 1 --- [           main] o.hibernate.jpa.internal.util.LogHelper  : HHH000204: Processing PersistenceUnitInfo [name: default]
2026-01-19T04:34:48.122Z  INFO 1 --- [           main] org.hibernate.Version                    : HHH000412: Hibernate ORM core version 6.4.4.Final
2026-01-19T04:34:48.179Z  INFO 1 --- [           main] o.h.c.internal.RegionFactoryInitiator    : HHH000026: Second-level cache disabled
2026-01-19T04:34:48.354Z  INFO 1 --- [           main] o.s.o.j.p.SpringPersistenceUnitInfo      : No LoadTimeWeaver setup: ignoring JPA class transformer
2026-01-19T04:34:48.894Z  INFO 1 --- [           main] o.h.e.t.j.p.i.JtaPlatformInitiator       : HHH000489: No JTA platform available (set 'hibernate.transaction.jta.platform' to enable JTA platform integration)
2026-01-19T04:34:48.920Z  INFO 1 --- [           main] j.LocalContainerEntityManagerFactoryBean : Initialized JPA EntityManagerFactory for persistence unit 'default'
2026-01-19T04:34:49.125Z  WARN 1 --- [           main] JpaBaseConfiguration$JpaWebConfiguration : spring.jpa.open-in-view is enabled by default. Therefore, database queries may be performed during view rendering. Explicitly configure spring.jpa.open-in-view to disable this warning
2026-01-19T04:34:49.405Z  INFO 1 --- [           main] o.s.b.w.embedded.tomcat.TomcatWebServer  : Tomcat started on port 8080 (http) with context path ''
2026-01-19T04:34:49.416Z  INFO 1 --- [           main] payroll.PayrollApplication               : Started PayrollApplication in 2.872 seconds (process running for 3.331)
2026-01-19T04:34:49.605Z  INFO 1 --- [           main] payroll.LoadDatabase                     : Preloaded Employee{id=1, firstName='Bilbo', lastName='Baggins', role='burglar'}
2026-01-19T04:34:49.606Z  INFO 1 --- [           main] payroll.LoadDatabase                     : Preloaded Employee{id=2, firstName='Frodo', lastName='Baggins', role='thief'}
2026-01-19T04:34:49.611Z  INFO 1 --- [           main] payroll.LoadDatabase                     : Preloaded Order{id=1, description='MacBook Pro', status=COMPLETED}
2026-01-19T04:34:49.611Z  INFO 1 --- [           main] payroll.LoadDatabase                     : Preloaded Order{id=2, description='iPhone', status=IN_PROGRESS}
2026-01-19T04:34:58.230Z  INFO 1 --- [nio-8080-exec-1] o.a.c.c.C.[Tomcat].[localhost].[/]       : Initializing Spring DispatcherServlet 'dispatcherServlet'
2026-01-19T04:34:58.230Z  INFO 1 --- [nio-8080-exec-1] o.s.web.servlet.DispatcherServlet        : Initializing Servlet 'dispatcherServlet'
2026-01-19T04:34:58.241Z  INFO 1 --- [nio-8080-exec-1] o.s.web.servlet.DispatcherServlet        : Completed initialization in 10 ms

```

Another success! The Spring Boot REST service is running inside the container and is accessible at http://localhost:8080.

___

#### Step 5: _Analyzing Image Layers and Efficiency_





___

#### Step 6: _Version 3: Multi-stage build for Chat Server_

This approach uses a multi-stage Dockerfile to clearly separate build-time responsibilities from runtime responsibilities.

Instead of producing a single image that both builds and runs the application, the process is split into **two distinct stages**: builder and runtime.

In this step, we focus on why the stages are separated, how instructions are organized, and what each stage produces or exposes.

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

The builder stage is responsible only for compilation, later is discarted. only the runtime comunicates with the exteriror

Uses eclipse-temurin:17-jdk (full JDK) because we need compilation, Gradle, and Git.
•	All build instructions live here: clone the repo, set arguments, define the working directory, and run ./gradlew jar.
•	Purpose: generate the executable JAR. Nothing here is meant to run the server.
•	EXPOSE is not used—this stage does not communicate with the outside world.

Nothing produced here is meant to be executed directly, its only purpose is to generate the JAR file.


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

Explain better the image


It uses a tiny Alpine image with just the Java runtime (JRE), because the app is already built. Here we:
•	install the JRE,
•	copy the JAR from the builder stage,
•	open the port for the server,
•	and tell the container how to start the chat server.

Only the runtime instructions appear here because this stage is for running the app, not building it.

be more specific about the this stage thing taht you think are necessary

this is the stage taht communitcste with the exteroior so we had the expose, things taht are specific in this projet and in this stage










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





___

#### Step 7: _Version 3: Multi-stage build for Spring boot_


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







___

### Last considerations

Use docker history to inspect each image’s layers and the commands that created them  
    - Observe how build choices affect image size and layer composition, and briefly explain the differences



Monitor your container’s resource usage in real time  
    - Observe CPU, memory, network, and disk I/O activity while the container runs



___

### Summary of part 1 of CA4 - Docker Images and Containers





<hr style="height:2px; background-color:navajowhite;">

## Using Docker to create a containerized environment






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

## Situations where containerization tools might be used

| Tool                      | Type                     | Scope              | Automation Level          | OCI Compatible | Dockerfile Support | Best Use Case                                                      |
|---------------------------|--------------------------|--------------------|---------------------------|----------------|--------------------|--------------------------------------------------------------------|
| **Docker**                | Container engine         | Local / Cloud      | High                      | Yes            | Yes                | Standard container development and deployment                      |
| **Podman**                | Container engine         | Local / Cloud      | High                      | Yes            | Yes                | Secure, daemonless Docker replacement                              |
| **containerd + nerdctl**  | Container runtime + CLI  | Local / Cloud      | Medium–High               | Yes            | Yes                | Low-level container management and Kubernetes-aligned workflows    |
| **LXD (containers)**      | System container manager | Linux hosts        | Medium                    | No             | No                 | Full Linux system containers with VM-like behavior                 |
| **CRI-O**                 | Kubernetes runtime       | Kubernetes clusters| Low (outside Kubernetes)  | Yes            | No                 | Lightweight container runtime for Kubernetes nodes                 |
| **Singularity / Apptainer** | HPC container runtime   | HPC / Linux systems| Low–Medium                | Partial        | No                 | Scientific and HPC workloads requiring secure user-space execution |

## Design of solutions with alternative virtualization tools

### Podman

### LXD

### containerd + nerdctl

<hr style="height:2px; background-color:navajowhite;">

# Chapter 3 - Podman









