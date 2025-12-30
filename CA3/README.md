# Class Assignment 3 - Virtualization
#### Devops2526-1251995-1252009
Authors: Marcelo Rocha and Vítor Hugo Barros

<hr style="height:2px; background-color:navajowhite;">

# Overview

This technical report is aimed at delivering a comprehensive guide to understanding the role, functionalities and application of virtualization in software development.

This document is divided in three chapters:

- Chapter 1 - Vagrant
- Chapter 2 - An overview of alternative virtualization tools
- Chapter 3 - Multipass

This technical report is shaped like a tutorial. We invite the reader to only refer to the chapters and subchapters needed. If any additional info is needed to perform or understand a task, links will be provided for other parts of this document.

>Note: All the members of this group use Mac computers, so every command and action taken on this technical report are based on the assumption that the reader is on a macOS environment.

<hr style="height:2px; background-color:navajowhite;">

# Table of contents

- [Overview](#overview)
- [Table of contents](#table-of-contents)
- [Before everything - What is virtualization?](#before-everything---what-is-a-build-tool)
    - [Infrasctructure as Code](#infrastrucure-as-code-iac)
    - [Virtual Machine Managers](#virtual-machine-managers)
    - [Summary of VM manager benefits](#summary-of-virtual-machine-managers-benefits)
- [Chapter 1 - Vagrant](#chapter-1---vagrant)
    - [What is Vagrant?](#what-is-vagrant)
    - [How does Vagrant work?](#how-does-vagrant-work)
      - [Vagrantfile](#vagrantfile)
      - [Main Vagrant commands](#main-vagrant-commands)
      - [Installing and setting up vagrant](#installing-and-setting-up-vagrant)
      - [A typical Vagrant project layout](#a-typical-vagrant-project-layout)
    - [Using Vagrant to set up a virtualized development environment in one VM](#using-vagrant-to-set-up-a-virtualized-development-environment-in-one-vm)
        - [Initial setup](#initial-setup)
        - [Analysis of the problem](#analysis-of-the-problem)
        - [Design of the solution](#design-of-the-solution)
        - [Implementation](#implementation)
            - [#Step 1: Vagrant initialization](#step-1-_vagrant-initialization_)
            - [#Step 2: Host-VM interaction](#step-2-_hostvm-interaction_)
            - [#Step 3: Database persistence](#step-3-_database-persistence_)
            - [#Step 4: Provisioning and dependency installation](#step-4-_provisioning-and-dependency-installation_)
            - [#Step 5: Repository management inside the VM](#step-5-_repository-management-inside-the-vm_)
            - [#Step 6: Build and execution of applications](#step-6-_build-and-execution-of-applications_)
            - [#Step 7: Success messages](#step-7-_success-messages_)
            - [Validation](#validation)
        - [Last considerations](#last-considerations)
    - [Summary of part 1 of CA3 - Vagrant with one VM](#summary-of-part-1-of-ca3---vagrant-with-one-vm)
    - [Using Vagrant to setup a virtual environment with two VMs](#using-vagrant-to-setup-a-virtual-environment-with-two-vms)
        - [Initial setup](#analysis-of-the-problem-1)
        - [Analysis of the problem](#analysis-of-the-problem-1)
        - [Design of the solution](#design-of-the-solution-1)
        - [Implementation](#implementation-1)
          - [Step 1: Vagrantfile setup and VM definition](#step-1-_vagrantfile-setup-and-vm-definition_)
          - [Step 2: Database VM provisioning](#step-2-_database-vm-provisioning_)
          - [Step 3: Application VM provisioning](#step-3-_application-vm-provisioning_)
          - [Step 4: Validation](#step-4-_validation_)
          - [Step 5: Secure SSH access configuration with custom SSH keys](#step-5-_secure-ssh-access-configuration-with-custom-ssh-keys_)
        - [Summary of part 2 of CA3 - Vagrant with two VMs](#summary-of-part-2-of-ca3---vagrant-with-two-vms)
- [Chapter 2 - An overview of alternative virtualization tools](#chapter-2---an-overview-of-alternative-virtualization-tools)
    - [Alternative virtualization tools compared to Vagrant](#alternative-virtualization-tools-compared-to-vagrant)
        - [Multipass](#multipass)
        - [Terraform (with VM providers)](#terraform-with-vm-providers)
        - [Lume CTL](#lume-ctl)
        - [VMware Workstation](#vmware-workstation)
        - [oVirt](#ovirt)
        - [Proxmox VE](#proxmox-ve)
      - [Situations where virtualization tools might be used](#situations-where-virtualization-tools-might-be-used)
    - [Design of solutions with alternative virtualization tools](#design-of-solutions-with-alternative-virtualization-tools)
        - [Multipass](#multipass)
        - [Terraform + provider](#terraform--provider)
        - [oVirt](#ovirt)
- [Chapter 3 - Multipass](#chapter-3---multipass)
    - [What is Multipass?](#what-is-multipass)
    - [How does Multipass work?](#how-does-multipass-work)
        - [YAML configuration file](#yaml-configuration-file)
    - [Main Multipass commands](#main-multipass-commands)
    - [Installing and setting up Multipass](#installing-and-setting-up-multipass)
    - [A typical Multipass project layout](#a-typical-multipass-project-layout)
    - [Using Multipass to set up a virtualized development environment in one VM](#using-multipass-to-set-up-a-virtualized-development-environment-in-one-vm)
        - [Initial setup](#initial-setup-2)
        - [Analysis of the problem](#analysis-of-the-problem-1)
        - [Design of the solution](#design-of-the-solution-1)
        - [Implementation](#implementation-1)
            - [#Step 1: Multipass initialization](#step-1-_multipass-initialization_)
            - [#Step 2: Host-VM interaction](#step-2-_hostvm-interaction_)
            - [#Step 3: Database persistence](#step-3-_database-persistence_-1)
            - [#Step 4: Provisioning and dependency installation](#step-4-_provisioning-and-dependency-installation_-1)
            - [#Step 5: Repository management inside the VM](#step-5-_repository-management-inside-the-vm_-1)
            - [#Step 6: Build and execution of applications](#step-6-_build-and-execution-of-applications_)
            - [#Step 7: Success messages](#step-7-_final-health-check-and-success-messages_)
            - [Validation](#validation-1)
        - [Last considerations](#last-considerations-1)
    - [Summary of part 1 of CA3 - Multipass with one VM](#summary-of-part-1-of-ca3---multipass-with-one-vm)
    - [Using Multipass to set up a virtualized development environment with two VMs](#using-vagrant-to-setup-a-virtual-environment-with-two-vms)
      - [Initial setup](#analysis-of-the-problem-3)
      - [Analysis of the problem](#analysis-of-the-problem-3)
      - [Design of the solution](#design-of-the-solution-3)
      - [Implementation](#implementation-3)
        - [Step 1: Script initialization and global configuration](#step-1-_script-initialization-and-global-configuration_)
        - [Step 2: Database VM provisioning](#step-2-_database-vm-provisioning_-1)
        - [Step 3: Application VM provisioning](#step-3-_application-vm-provisioning_-1)
        - [Step 4: Validation](#step-4-_validation_-1)
        - [Step 5: Secure SSH access configuration with custom SSH keys](#step-5-_secure-ssh-access-configuration-with-custom-ssh-keys_-1)
      - [Last considerations](#last-considerations-2)
      - [Summary of part 2 of CA3 - Vagrant with two VMs](#summary-of-part-2-of-ca3---vagrant-with-two-vms)
- [Conclusion and self-evaluation](#)

<hr style="height:2px; background-color:navajowhite;">

# Before everything - What is virtualization?

Very succinctly, virtualization is a technology that allows one physical computer (a host), to run multiple isolated virtual machines (guests), effectively behaving like a separate computer with its own CPU, memory, storage, network and operating system. Virtualization abstracts physical hardware into software-based resources, and this abstraction allows for different operating systems to co-exist safely on the same machine.

**So, why is this so important in software development?** 

Well, the main point is the **isolation** between the different VM's. Imagine we are developing a new piece of software and that crashed our own operational system. Yikes! Now we don't really have a computer to work on anymore!

Instead, what if we created a safe, fully isolated virtual machine for some new wacky features of a piece of software that we are developing and could completely obliterate our OS? Well, we would only lose a virtual machine in the process and our own host system would be left completely untouched!

There are other advantages of course, to test our applications in different OSes, we don't really need to physically have different machines running Windows, Linux, macOS, etc. We can just virtualize all the systems that we want inside one host machine! Also, it's really easy to snapshot the current state of one of those virtual machines and transfer it to another host machine.

At the center of this technology there is a **hypervisor**.

A hypervisor is a software that runs on the host, creates and manages virtual machines, allocates hardware resources to each virtual machine and ensures isolation between virtual machines.

There are two types of virtualization: Bare-metal and Hosted. Bare-metal runs directly on hardware and there is no host OS, whereas the hosted type runs on top of a host OS. We will be using the latter for the making of this assignment.

Virtualization brings a lot of flexibility and, as we have seen, we can scale the number and type of VMs to fit our projects needs. 

Now imagine that you need to individually source all the necessary installation files for each new VM, make sure that all the tools needed for the development of your software are installed and that all the necessary network parameters are properly set inside each individual machine. Since virtualization by itself is manual by default (we need to click and type away to set the things that we need), we can conclude that this could quickly become a very laborious task.

That is why in Devops we treat...

___

### Infrastrucure as Code (IaC)

IaC means that infrastructure (such as VMs, networks, storage, users and software) should be defined by using code and configuration files (not manual steps), to guarantee dependable, reproducible results every time we run them.

In this assignment's case, we will be using virtual machine managers, which essentially are IaC tools focused on virtual machines.

___

### Virtual Machine Managers

A VM manager is a tool that help us to define, create, configure and control virtual machine environments in an automated and repeatable way.

So, instead of manually create a VM with a GUI, choosing the hardware attributes, installing the OS, configure networks and install all the additional software we require, we can **describe** the entire VM environment in a configuration file, and the tool will take care of building it and manage it for us.

The "code" in Infrastructure as Code for this tool will mostly be text configuration files (written in several different languages, such as YAML, HCL, Ruby DSL, etc) that can be version controlled (ex. Git) and that are reviewable, reproducible and auditable.

Thus, a VM manager is responsible for managing the:

- Definition of the VM:
  - OS;
  - CPU, RAM, disk;
  - VM Provider when applicable (VMware, VirtualBox, UTM, cloud, etc).
- Provisioning:
  - Install software (JDK, git, build tools, databases, etc);
  - Install dependencies;
  - Copy configuration files;
  - Set environment variables;
  - Run scripts on first boot.
- Networking:
  - Private/public networks;
  - Port forwarding;
  - Access from host or other VMs.
- Shared resources:
  - Shared folders (between host and VM);
  - Persistent storage;
  - File synchronization.
- Lifecycle management:
  - Create, stop, destroy or recreate clean environments.

A VM environment manager is an implementation of IaC, usually on top of a hypervisor. So, a VM manager will *always* need to work alongside a provider (i.e. a Hypervisor).

---

### Summary of Virtual Machine managers benefits

So, to sum up this section, let's analyse the main benefits of VM managers:

| Benefit | What it means | Practical impact |
|-------|--------------|------------------|
| **Reproducibility** | VM environments can be destroyed and recreated from code | The same VM can be rebuilt at any time with identical configuration |
| **Consistency** | All users run the same environment definition | Eliminates configuration drift and “works on my machine” issues |
| **Versioning** | Infrastructure definitions are stored in Git | Changes are traceable and rollbacks to previous states are possible |
| **Automation** | VM creation and setup are fully automated | Faster onboarding and quicker CI/testing environment setup |

Now that are more familiar with what virtualization and virtual machine managers are, let's move on to our first tool!

<hr style="height:2px; background-color:navajowhite;">

# Chapter 1 - Vagrant

## What is Vagrant?

Vagrant is a virtual machine environment manager that was designed to create and manage reproducible environments by using IaC principles. It allows us to define an entire virtual machine setup in a single configuration file (the Vagrantfile), and then create and manage the lifecycle of that enviroment with the use of simple commands.

The ultimate goal is to end the "it works on my machine!" type of problems, by making sure that every VM is configured **as code** and thus resulting in the exact same enviroment for everyone.

___

## How does Vagrant work?

It was stated in the [before everything](#before-everything---what-is-virtualization) section of this document that a VM manager does not do virtualization by itself, and that it **always** needs a hypervisor in order to work.

So, the main role of a VM manager is **orchestration**. It will orchestrate VMs by using an existing hypervisor, pulling its strings to configure VMs to our exact needs.

So, to sum it up, here's the flow of things:

```
Vagrant -> Hypervisor (VMware/VirtualBox/UTM) -> Virtual Machine
```
___

### Vagrantfile

The Vagrant file is the core of Vagrant. It's a configuration file, written in a Ruby-based DSL, that fully defines the VM environment with:

- a provider, defining:
  - the base OS (box);
  - CPU and Memory;
- Networking
- Shared folders;
- Provisioning steps.

This file is at the heart of this IaC process. The Vagrantfile has a declarative intent. This way, it guarantees full reproducibility, can be version controlled (which is awesome for development), it doubles up as the documentation of the environment and is portable across different machines.

Let's take a closer look to some of the attributes this file defines:

___

#### Boxes

A Box is a preconfigured base image used to create a virtual machine. 

It contains:

- an operating system;
- minimal system configurations;
- Vagrant-specific optimizations (SSH user and keys).

What it **does not** contain is the specific software needed for our projects and, obviously, the application code.

Boxes provide a fast, clean, consistent and known starting point for the VM creation process.

Vagrant Cloud is the official repository for boxes, but you can also import custom or private boxes from somewhere else.

This is how the box definition looks like in the Vagrantfile:

```ruby
config.vm.box = "ubuntu/jammy64"
```

___

#### Providers

A provider is the backend hypervisor needed to run our virtual machines and Vagrant acts as an abstraction layer on top of the providers.

Some common providers are VMware, Virtual box, Hyper-v or UTM.

> Note: UTM acts a little bit different from other hypervisors. It's more of a Virtual Machine manager for macOS (not in a Vagrant sense), that sits on top of existing virtualization techologies: Apple Hypervisor Framework, for hardware-accelerated virtualization, and QEMU, for emulation, even when the guest architecture differs from the host.

So, it's the responsibility of the provider to:

- create and run the VM;
- allocate CPU, Memory and Disk
- manage the VM lifecycle.

Providers are handy in the sense that allow Vagrant to work across multiple platforms, as we can switch providers with minimal changes to the Vagrantfile.

This is how we could explicitly declare a provider:

```Ruby
config.vm.provider "vmware_desktop" do |v|
  v.memory = 2048
  v.cpus = 2
end
```

We can omit this block if we have the corresponding hypervisor plugin installed in our system. That way, it would implicitly create a VM with provider defaults (something like 1 CPU / 1024 MB RAM).

However, for the sake of reproducibility (which is one of the core goals of Vagrant), it should be declared, so every machine has the exact same VM configuration. Also, this way the Vagrantfile doubles as documentation, since it explicitly defines the CPU, Memory and Disk attributes of our VM.

___

#### Provisioning

We took a look at the *providers*, and now we will delve into the *provisioning*.

Provisioning defines how software and configuration are installed inside the VM, once its created.

We typically need to setup everything that we need for our projects and apps to run, by:

- installing packages/dependencies (Git, Gradle, JDK, etc);
- configuring services;
- setting environment variables;
- copy configuration files;

All of our provisioning will run automatically everytime we set up a VM (`Vagrant up`), or manually (`Vagrant provision`).

We can use various provisioners, such as Ansible, Puppet or Chef, but the simplest and most common is by using the Shell.

This is how a typical Shell provisioning block would look like inside a Vagrantfile:

```Ruby
config.vm.provision "shell", inline: <<-SHELL
  apt update
  apt install -y openjdk-17-jdk git
SHELL
```

This command would 	update the package index on Debian/Ubuntu-based systems, and then proceed to install the Java Development Kit 17.

___

#### External Scripts

It's possible to create external scripts and then ask Vagrant to call them in the Vagrantfile. This is specially handy when dealing with complex scripts as we can keep some scripts separate for easier management. Obviously, these scrips must be located in our host machine.

In the Vagrantfile, it can look like this:

```Ruby
config.vm.provision "shell", path: "provisioning.sh"
config.vm.provision "shell", path: "cloneRun.sh", env: { "TOKEN" => ENV["TOKEN"] }
```

This block tells Vagrant to run the script provisioning.sh and cloneRun.sh by using Shell and in the latter, it also passes an environment variable TOKEN into the VM, but **only for this script**.

Also, a very important thing to know is that **provisioners run top to bottom**, in the order they appear. So, if the second script has features that depend on the first one, the order necessarly needs to be first, then second.

For other configuration blocks in the Vagrantfile, the order is generally not critical, since Vagrant parses the entire file before creating and configuring the VMs.

___

#### Networking

Vagrant simplifies VM networking, while keeping it flexible for further changes.

We can do Port Forwarding:

```Ruby
config.vm.network "forwarded_port", guest: 8080, host: 8080
```

Which is important to access services of the VM from our host.

We can also set up private networks, either by a fixed IP or by DHCP:

```Ruby
config.vm.network "private_network", ip: "192.168.56.10"
config.vm.network "private_network", type: "dhcp"
```

This way we can have stable IPs for services or databases.

Or, we can set public networks, to bridge the VM to the physical world:

```Ruby
config.vm.network "public_network"
```

Network configuration is extremely important, as it allows communication between the host and the VM, supports multi-VM setups and provides realistic test environments.

___

#### Shared Folders

Lastly, we can setup shared folders between our host and vm, allowing files and directories to be synchronized between guest and host.

Shared folders are extremely handy, as they allow us to:

- share source code between host and VM;
- persist project files outside the VM;
- allow IDEs/editors to run on the host;
- avoid copying files manually.

This is how we define them in our Vagrantfile:

```Ruby
config.vm.synced_folder "/sharedHost", "/sharedVagrant"
```

Without shared folders, we would need to edit code inside the VM with SSH editors or manually transfer files.

___

#### Summary

Let's sum it up! 

The Vagrantfile is the central configuration file in Vagrant that defines a virtual machine environment as code. 

It specifies the base operating system (box), VM resources like CPU and memory, provider settings for hypervisors, networking options such as port forwarding or private networks, shared folders to synchronize files between host and VM, and provisioning steps to install and configure software automatically. 

With these setting up steps, it's also possible to configure multiple VMs at once. If we need a multi-VM system to test our applications, we can configure them and start them all at the same time from a single Vagrantfile.

By consolidating all of these aspects into a single, version-controlled file, the Vagrantfile enables reproducible, consistent, and automated VM environments, making development and testing setups portable and reliable across different machines.
___

## Main Vagrant commands

Now that we roughly know what Vagrant **is**, lets check what it can **do**.

Vagrant includes commands for different types of environment management tasks:

___

#### Environment lifecycle

These commands are handy to create, manage and destroy VMs:

- `vagrant init`:
  - creates a `Vagrantfile` in the current directory (optionally, from a box);
- `vagrant up`:
  - creates and start the VM based on the `Vagrantfile` and runs provisioners on first startup;
- `vagrant halt`:
  - powers off the VM (gracefully shuts down);
- `vagrant reload`:
  - restarts the VM and applies configuration changes (with --provision reruns provisioners)
- `vagrant destroy`:
  - stops and deletes the VM entirely, but the box remains.

___

#### Access and interaction

These commands give us easy access to the VM:

- `vagrant ssh`:
  - SSH into the VM with no credentials needed;
- `vagrant ssh-config`:
  - prints SSH configuration, which is useful for external SSH clients.

___

#### Provisioning and configuration

To run or update the provisioning:

- `vagrant provision`:
  - runs the provisioners again without restarting the VM;
- `vagrant validate`:
  - checks the `Vagrantfile` for any syntax and configuration errors.

___

#### Boxes

To manage our boxes, we can use these commands:

- `vagrant add box <box>`:
  - download a box (ubuntu, debian, etc);
- `vagrant box list`:
  - lists the installed boxes;
- `vagrant box remove <box>`:
  - removes a box from your system;
- `vagrant box update`:
  - updates boxes to newer versions.

___

#### Status and environment info

To check the local and global status of our VMs:

- `vagrant status`:
  - shows the state of VMs in the current directory;
- `vagrant global-status`:
  - lists all Vagrant VMs on our machine;
- `vagrant version`:
  - shows Vagrant version and installed plugins.

___

#### Plugins and providers

And to install and list plugins:

- `vagrant plugin install <plugin>`:
  - installs a plugin (like, vagrant-vmware-desktop)
- `vagrant plugin list`:
  - lists the installed plugins.

___

## Installing and setting up vagrant

We will be using VMware Fusion as our VM provider for this assignment. So, the first step is [to access its website](https://www.vmware.com/products/desktop-hypervisor/workstation-and-fusion) and follow the steps for installation.

After we made sure that we have a suitable provider installed, we can proceed to install Vagrant. on macOS is as simple as running this on the terminal:

```bash
brew install vagrant
```

And confirm the installation by running `vagrant --version`

```
Vagrant 2.4.9
```

Success! But we are not done yet. If we want VMware to be our default provider, we need to install the corresponding VMware plugin for Vagrant.

For that we need to run:

```bash
vagrant plugin install vagrant-vmware-desktop
```

And we can confirm the installation success by running `vagrant plugin list`:

```
vagrant-vmware-desktop (3.0.5, global)
```

Great! That's it. Now, depending on what was defined in the Vagrantfile, Vagrant will automatically download the corresponding box and run our virtual machine!

___

## A typical Vagrant project layout

A typical Vagrant project layout needs to have a Vagrantfile. That's it really! 

We can define a shared folder inside our project (and for that we need to create it), and we can have some additional scripts to better organize our provisioning, but even those could be defined inside the Vagrantfile. 

A simple project layout would look similar to this:

```bash
my-vagrant-project/
│
├── Vagrantfile                               # Main provisioning file
├── additionalScript1.sh                      # Optional additional shell script
├── additionalScript2.sh                      # Optional additional shell script
├── shared                                    # Optional shared folder between a VM and host
```

This simplicity is the beauty of Vagrant (and IaC in general). It creates a higher level of abstraction to exactly set up our virtual machines and applications the same way, every time.

___

## Using Vagrant to set up a virtualized development environment in one VM

Now that we have a basic understanding of Vagrant and how it can be used to orchestrate virtual machine setups, let's put that knowledge into practice with a simple example.

For this case study, the assignment will be developed in two parts, both should be developed **using branches** in Git. For a more comprehensive Git explanation, please refer back to CA1.

___

### Initial setup

___

We don't require any initial setup, as everything we need will be automated from the Vagrantfile.

___

### Analysis of the problem

For this assignment, the task is to practice the use of Vagrant by recreating the projects developed in CA2 inside a virtualized environment, ensuring that the entire setup is automated and reproducible. Ww will need to:

- Create and configure a virtual machine using Vagrant;
- Automate the installation of required development tools using a provisioning script;
- Clone, build, and execute the previous assignment’s projects inside the VM by using Git;
- Enable interaction with the applications from the host machine through proper network configuration;
- Automate provisioning steps using environment variables to control execution;
- Configure the H2 database to persist data across VM restarts using a synced folder and an updated `application.properties` file.

This approach applies Infrastructure as Code principles to ensure a consistent and repeatable development environment.

___

### Design of the solution

To address the requirements of this assignment, the solution is organized around the creation of a Vagrant-based development environment capable of building and running the projects developed in CA2 inside **one** virtual machine.

> At this point we will assume that every new part of this class assignment will be managed in Git with its own branch, and we won't cover extended information about Git management.

Before automating the environment, it is important to understand how the applications behave in a non-virtualized setup. On the previous assignment we identified their runtime requirements, exposed ports, and any dependencies needed for proper execution.

For ease of implementation, we decided to divide the development of this assignment into several steps. We used GitHub's issues tool to create tasks and allocate them between the collaborators.

For this section of the assignment, the issues will include:

1. Using Vagrant to set up a virtualized development environment in one VM:

   1. Vagrant initialization:
      1. Create a `Vagrantfile` to define the virtual machine configuration (`Vagrant init`).
      2. Select a suitable base box and configure networking to allow access from the host machine.
      3. Configure synced folders between the host and the VM.

   2. Provisioning and dependency installation:
      1. Implement a shell provisioning script to automatically install all required tools (Git, JDK).
      2. Ensure provisioning is idempotent so the VM can be reprovisioned safely.

   3. Host–VM interaction:
       1. Expose the necessary ports to access the Chat and Spring application from the host browser (Port forwarding).

   4. Database persistence
       1. Configure the H2 database (of our Spring Boot app) to store data on disk instead of in memory.
       2. Use a synced folder between the host and the VM to ensure data persistence across restarts.
       3. Create or modify the `application.properties` file to define the correct database connection URL.

   5. Repository management inside the VM:
      1. Automate the cloning of our group’s repository during provisioning.
      2. Use environment variables (`TOKEN`) to control whether cloning should occur and to guarantee privacy.

   6. Build and execution of applications:
      1. Build and execute the Spring Boot app inside the VM and access it from our host's browser.
      2. Run the chat server inside the VM and execute chat clients on the host machine.
      3. Identify and document any limitations caused by the lack of a GUI.


Most of the configuration effort is concentrated in the `Vagrantfile` and the provisioning shell script, which together define the virtual environment, installed tools, application lifecycle, and data persistence strategy. This design ensures a repeatable and automated setup aligned with IaC best practices.

So, at the end of this part of this assignment what we ultimately want is to run `Vagrant up` and have everything set up, our applications running and ready to be interacted with.

As always... time to implement!

___

### Implementation

#### Step 1: _Vagrant initialization_

For this assignment we start from a totally blank slate. At this point, we created a folder in our project with exactly nothing inside.

According to the section [How does Vagrant work?](#how-does-vagrant-work), the heart of Vagrant lies in the Vagrantfile. So, we need one of those!

To create a Vagrantfile we run `Vagrant init` inside our working directory. And... boom! We have a Vagrantfile!

This generic Vagrantfile will have a large set of commented examples that look like so:

```bash
# -*- mode: ruby -*-
# vi: set ft=ruby :

# All Vagrant configuration is done below. The "2" in Vagrant.configure
# configures the configuration version (we support older styles for
# backwards compatibility). Please don't change it unless you know what
# you're doing.
Vagrant.configure("2") do |config|
  # The most common configuration options are documented and commented below.
  # For a complete reference, please see the online documentation at
  # https://docs.vagrantup.com.

  # Every Vagrant development environment requires a box. You can search for
  # boxes at https://vagrantcloud.com/search.
  config.vm.box = "base"

  # Disable automatic box update checking. If you disable this, then
  # boxes will only be checked for updates when the user runs
  # `vagrant box outdated`. This is not recommended.
  # config.vm.box_check_update = false

  # Create a forwarded port mapping which allows access to a specific port
  # within the machine from a port on the host machine. In the example below,
  # accessing "localhost:8080" will access port 80 on the guest machine.
  # NOTE: This will enable public access to the opened port
  # config.vm.network "forwarded_port", guest: 80, host: 8080

  # Create a forwarded port mapping which allows access to a specific port
  # within the machine from a port on the host machine and only allow access
  # via 127.0.0.1 to disable public access
  # config.vm.network "forwarded_port", guest: 80, host: 8080, host_ip: "127.0.0.1"

  # Create a private network, which allows host-only access to the machine
  # using a specific IP.
  # config.vm.network "private_network", ip: "192.168.33.10"

  # Create a public network, which generally matched to bridged network.
  # Bridged networks make the machine appear as another physical device on
  # your network.
  # config.vm.network "public_network"

  # Share an additional folder to the guest VM. The first argument is
  # the path on the host to the actual folder. The second argument is
  # the path on the guest to mount the folder. And the optional third
  # argument is a set of non-required options.
  # config.vm.synced_folder "../data", "/vagrant_data"

  # Disable the default share of the current code directory. Doing this
  # provides improved isolation between the vagrant box and your host
  # by making sure your Vagrantfile isn't accessible to the vagrant box.
  # If you use this you may want to enable additional shared subfolders as
  # shown above.
  # config.vm.synced_folder ".", "/vagrant", disabled: true

  # Provider-specific configuration so you can fine-tune various
  # backing providers for Vagrant. These expose provider-specific options.
  # Example for VirtualBox:
  #
  # config.vm.provider "virtualbox" do |vb|
  #   # Display the VirtualBox GUI when booting the machine
  #   vb.gui = true
  #
  #   # Customize the amount of memory on the VM:
  #   vb.memory = "1024"
  # end
  #
  # View the documentation for the provider you are using for more
  # information on available options.

  # Enable provisioning with a shell script. Additional provisioners such as
  # Ansible, Chef, Docker, Puppet and Salt are also available. Please see the
  # documentation for more information about their specific syntax and use.
  # config.vm.provision "shell", inline: <<-SHELL
  #   apt-get update
  #   apt-get install -y apache2
  # SHELL
end
```

For now, we have just two uncommented pieces of code. The first one corresponds to the standard way of starting a Vagrant configuration:

```bash
Vagrant.configure("2") do |config|
```

Deconstructing this bit of code:

- `Vagrant.configure("2")` specifies the configuration version, 2 in our case. Version 2 is the current, recommended version for modern Vagrant boxes. Using this version guarantees compatibility with all current providers (VMware, VirtualBox, etc) and features (synced folders, network, provisioning).
- `do |config| ... end` is a Ruby block syntax, meaning that everything we do inside this block defines the VM's configuration. It's in this space that we will set up:
  - `config.vm.box`: which box to use;
  - `config.vm.network`: the networking options;
  - `config.vm.synced_folder`: our folder sharing;
  - `config.vm.provider`: provider-specific options;
  - `config.vm.provision`: provisioning scripts.

The other uncommented block of code corresponds to:

```bash
config.vm.box = "base"
```
And we already know that this block corresponds to the box definition. `"base"` is just used as a placeholder name. So, we will need to define the real box name from Vagrant Cloud in order to set up a VM.

The Vagrantfile provide us with a lot of commented code, with handy blocks that require little setup to meet our needs. 

But for now, let's go part by part and define our VM setup:

___

##### Setting up a box

For our development environment, we decided to go with a Linux Ubuntu box. 

So, after checking which available boxes are in the Vagrant Cloud that are both compatible with our provider (VMware) and our system's architecture (arm64), we decided to go with an Ubuntu 22.04 bento box.

So, we need to remove the `"base"` placeholder in the Vagrantfile and add the correct configuration:

```bash
config.vm.box = "bento/ubuntu-22.04"
```
___

##### Defining a name

This is a simple step, where we defined the name the virtual machine is going to use externally (the name that will show up on ´vagrant status´ command).

To define a name for the virtual machine, we need to place all the vagrant configurations inside a code block like this:

```bash
config.vm.define "vm" do |vm|
    ...
end
```

If we don't define the name of the VM, it will be named `default`.

And we can set the name of the vm internally (what the vm calls itself, and the name we'll see when we ssh into it), like so:

```bash
config.vm.hostname = "vm"
```

This might seem like an irrelevant step for a single virtual machine, but it becomes extremely important when dealing with multi-VM setups.
___

##### Setting up a provider

Let's now configure our provider and the characteristics of our created virtual machine. We decided to name this machine "vm" (the name VMware will display externally for the vm) and go with 4 CPU cores and 4 GB of RAM:

```bash
config.vm.provider "vmware_desktop" do |v|
    v.memory = 4096               #4 GB RAM
    v.cpus = 4                    #4 CPU cores
end
```

One important thing to notice is that, with VMware, we cannot natively set or resize the root disk in Vagrant. There is only one viable solution for this limitation:

1. Use a custom box with an appropriately sized disk:
  - Create a VM manually in VMware;
  - Set disk size;
  - Package it as a Vagrant box.

The prebuilt boxes used in our Vagrant file should provide enough memory for our development, but if we really need to set up a disk in VMware, we should resort to use the VMware GUI and create a custom box. This goes against the nature of IaC, but it's the only workaround for exactly defining disks when using VMware as our provider.

___

Good! At this point, if we were to run `Vagrant up`, Vagrant would check if the box is downloaded, download it if required and create a VM with our chosen provider and characteristics (VMware, 4 CPU cores, 4GB RAM), albeit with no extra configurations needed for our applications.

If we wouldn't declaratively give any provider info, VMware would be our default provider, since we installed its plugin.

___

#### Step 2: _Host–VM interaction_

We now have sort of a viable virtual machine definition, but if we don't configure ways it can interact with the host, it will not be of much use to us!

We know, from Class Assignment 2, that our chat server uses port 59001 and our Spring Boot application uses port 8080, and both launch on the localhost.

In Vagrant, it’s possible to do port forwarding, which is the mapping of a port on the host machine to a port on the VM, allowing the host to access services running on the VM, with responses from the VM sent back through the same port.

So, let's configure the forwarding of our ports in the Vagrantfile:

```bash
config.vm.network "forwarded_port", guest: 8080, host: 8080
config.vm.network "forwarded_port", guest: 59001, host: 59001
```

Great! Now we should be able to listen, in our host, to the services running in our virtual machine.

But **wait a second**, we didn't set up any fixed IP, or defined an automatic attribution via DHCP!

That's true, but everytime we do port forwarding, Vagrant automatically configures the NAT network of the VM, and this allows the VM to share the host's network interface. Vagrant sets up the mapping so that any traffic to the host port 8080 and 59001 are forwarded to the VM port 8080 and 59001, regardless of the VM’s internal IP address.

A fixed IP would only matter when we would want the VM to be reachable directly on the network host (without port forwarding), or if we wanted multiple VMs to communicate with each other over a predictable IP.

So, all good! Let's deal with...

___

#### Step 3: _Database persistence_

One of the objectives of this class assignment is to configure the H2 database (of the Spring Boot app) to store data on disk, and make it persistent by using a synced folder between the VM and host machine.

So, we are actually dealing with two different problems.:

1. By default, the H2 database may use volatile in-memory storage, meaning all data is lost when the application stops or restarts. We need to change this behavior in the `application.properties` file so that the database stores its data on disk;
2. Even when stored on disk inside the VM, the resulting `payrolldb.mv.db` file would be lost if the VM is destroyed. To make the data truly persistent across VM destruction, we must configure H2 to create its database file in a folder that is shared between the host and the VM.

Let's dive into it:

___

##### Configuring the H2 database behaviour for database disk storage

This step implies the configuration of the `application.properties` file, present in the `app/src/resources` directory of our Spring Boot app.

We already set up this database up for persistence in Class Assignment 2, along with the extra configuration of the H2 console (for ease of browsing and managing data), for which we recommend a consultation if extra information is required. 

The only major difference here is that we need to set our `spring.datasource.url` to point to the shared folder between our host and VM.

Our `application.properties` file will look like this:

```properties
#This is a property file to persistently save data to the disk.
app.name=Payroll App
app.environment=dev
app.version=@VERSION@
app.buildTime=@BUILD_TIME@

# Use H2 file-based database
spring.datasource.url=jdbc:h2:file:/shared/payrolldb
spring.datasource.username=sa
spring.datasource.password=
spring.datasource.driver-class-name=org.h2.Driver

# Let Hibernate update the schema automatically
spring.jpa.hibernate.ddl-auto=update

# Optional: enable H2 console for browsing data
server.address=0.0.0.0
server.port=8080
spring.h2.console.enabled=true
spring.h2.console.settings.web-allow-others=true
spring.h2.console.path=/h2-console
```

This will set the proper location of our `payrolldb.mv.db` database file, in this case inside a directory named "shared" located in the root of our VM, to guarantee full persistence of our data.

___

##### Setting up a shared folder between host and VM

Ensuring that H2 saves the database data on disk in a predefined directory will not guarantee persistence by itself. We still need to ensure that a shared folder between the host and VM exists.

And... that's Vagrant's job! In the Vagrantfile we can define the name and location of our shared directory between the host and VM:

```bash
config.vm.synced_folder "./shared", "/shared"
```

It's important to note that VMware's Vagrant provider sets up the shared folder in the created virtual machines but **does not** automatically create the shared host folder if it's missing. For that we simply need to create it before initializing the VMs, as it was defined in the Vagrantfile:

```bash
mkdir -p ./shared
```

With this configuration we defined a directory name "shared" in the working directory of Vagrant (located in our host machine), and another directory named "shared" located in the root directory of the VM. 

This step gave us both the needed configurations for our H2 server and infrastructure for our Spring Boot app's database persistence!

___

#### Step 4: _Provisioning and dependency installation_

Now that we have defined the *structural* side of our virtual machine, let's move into the "furnishing"!

Our applications will need some dependencies in order to run because the VM that we will be creating comes plain without any extra bells and whistles.

As mentioned [before](#provisioning), we can use several provisioners to achieve this objective, but for this assignment we will be using shell scripts.

We can do it in two different ways, either by passing the script directly on the Vagrantfile, or by creating an external script and invoke it into the Vagrantfile. We decided to implement the latter technique, as this is a cleaner way to deal with more complex scripts, without the need to edit the Vagrantfile constantly.

So, we know that our applications are using Gradle as their build tool, and that Gradle will manage all the needed dependencies and JDK versions (if defined on the build.gradle file) for our projects by itself. A Gradle wrapper comes bundled with our projects, so we don't really need to provide our virtual machine with Gradle. We also know that Gradle itself needs a JDK to run properly, so that is what we will need to provide the VM. 

So, we can create a new bash script like so (we named ours `provisioning.sh`):

```bash
#!/bin/bash

set -e

# Installing dependencies
sudo apt-get update
sudo apt-get install -y openjdk-17-jdk
echo "Installation complete!"
```

And add a corresponding configuration in the Vagrantfile:

```bash
config.vm.provision "shell", path: "provisioning.sh"
```
This step allows us to have the necessary dependencies to run the applications, but we still need to provide the VM with our code!

___

#### Step 5: _Repository management inside the VM_

Now, lets take care of inserting our application's code inside our new virtual machine.

Since we have been working on all our assignments on a single GitHub repository, the best way to insert our code is by cloning our repo into the virtual machine.

___

##### Environment variables

That seems simple enough, but we need to be a bit careful about the security/privacy of our repo. That means that we can't just go and hard code into the script one of our GitHub tokens! That will give editing access to pretty much anyone with our provisioning script, and we really don't want that.

This is where **environment variables** come to the rescue!

An environment variable is a named value provided by the operating system to running programs, used to store configuration or contextual information (such as paths, ports, or secrets) that applications can read at runtime without hard-coding them into the code.

So, before moving forward, let's create a `TOKEN` variable in our terminal that will contain our personal access GitHub token. This environment variable will be essential to have access to and clone our group's repository.

To permanently define an environment variable in macOS, we can add it to our Z shell (zsh) configuration file `~/.zshrc` or bash configuration file `~/.bashrc`. Modern macOS tends to use the zsh as default, so we added our TOKEN variable to the `~/.zshrc` file, like so:

```bash
echo 'export TOKEN=<ghp_your_personal_GitHub_token>' >> ~/.zshrc
source ~/.zshrc
```

We redirected the output of the echo command into the `~/.zshrc` config file, followed by a source command to make the changes take effect immediately.

We can confirm the success of this operation by running `echo $TOKEN` in our terminal, and we should be getting:

```
<ghp_your_personal_GitHub_token>
```

Great! We have our environment variable `$TOKEN` set and ready to go. Let's script!

___

##### Adding repository management to the provisioning script

First things first: we **cannot** clone anything or work in Git if we don't have Git installed in our virtual machine!

Let's fix that by updating the dependencies installation:

```bash
# Installing dependencies
sudo apt-get update
sudo apt-get install -y git openjdk-17-jdk
echo "Installation complete!"
```

There! Much better.

Before moving directly to clone our repo into the VM, let's first check if the user running the script has set a `$TOKEN` environment variable:

```bash
# Validate Token
if [ -z "$TOKEN" ]; then
  echo "ERROR: TOKEN environment variable is not set"
  echo "Please set a TOKEN environment variable with your GitHub Token"
  exit 1
fi
```

If the user does not have a `$TOKEN` environment variable set, the script will stop and the user will receive a message where he'll be informed to set one.

Great! Now we are ready to clone our repo. 

To achieve this, we defined a REPO variable containing the URL of our GitHub repository, where the $TOKEN environment variable is expanded for authentication, and a REPO_DIR variable specifying the root directory of the repository inside the VM. The repository is cloned into the VM’s home directory.

Next, we implemented a conditional block that checks whether the repository already exists in the VM. If the directory is present, the script navigates to the repository’s root directory and executes a git pull to fetch and apply the latest changes. If the directory does not exist, the script clones the repository from GitHub using the personal access token stored in $TOKEN and then moves into the newly created repository directory.

Afterwards, we inform the user the location of the repo with a `pwd` command, and switch to the correct branch for this development phase (in our repo is CA3-part1, where we already applied the correct configurations of H2 in the `applications.properties` file).

This part of the provisioning script will look like this:

```bash
# Repo URL
REPO="https://x-access-token:${TOKEN}@github.com/devops2526-1251995-1252009/devops2526-1251995-1252009.git"
REPO_DIR="devops2526-1251995-1252009"

echo "==========================================================="
echo "Checking repo..."

# Clone or pull repository
if [ -d "$REPO_DIR" ]; then
  echo "Repo exists, pulling latest changes..."
  cd "$REPO_DIR"
  git pull
else
  echo "Repo not found, cloning..."
  git clone "$REPO"
  cd "$REPO_DIR"
fi

echo "Repo located at $(pwd)"
echo "==========================================================="

echo "Switching to correct branch..."
git switch CA3-part1

echo "==========================================================="
```

There is one important detail to address in the Vagrantfile. Since the provisioning script relies on an environment variable, we must explicitly pass it from the host to the VM. This is done by instructing Vagrant to forward the environment variable when invoking the shell provisioner, as shown below:

```bash
config.vm.provision "shell", path: "provisioning.sh", env: { "TOKEN" => ENV["TOKEN"] }
```

This configuration ensures that the TOKEN environment variable is available inside the provisioning script, allowing it to authenticate correctly when accessing the GitHub repository.

At this point we have the code inside the VM. All we need to do know is to execute our applications!

___

#### Step 6: _Build and execution of applications_

Let's execute our Chat Server and Spring Boot application!

Firstly, let's make sure that there are no existing Gradle processes running. This is not relevant for a first boot of the machine, but for reload or re-provisioning:

```bash
# Stop any existing Gradle processes
sudo pkill -f "bootRun" || true
sudo pkill -f "runServer" || true
```

Secondly, we need to move into the correct directories and use the Gradle Wrapper to run the tasks that will correctly initialize our applications:

- `./gradlew bootRun &` for the REST services with spring app;
- `./gradlew runServer &` for the Chat Server.

 The `&` operator is used to run both commands in the background. Otherwise, the provisioning script would block on the first task, as the process would continue running and occupy the terminal.

With this setup, both applications run independently in the background, and are accessible for monitoring or debugging using commands like `ps aux` or `top`. The fact that we can find and kill these processes is important for the idempotence goals for this part of the assignment.

The provisioning script block for this part will look like so:

```bash
# Stop any existing Gradle processes
sudo pkill -f "bootRun" || true
sudo pkill -f "runServer" || true

cd CA2/CA2-part2
echo "Switched to /CA2/CA2-part2 - REST services with spring"

#./gradlew build
echo "Starting REST services with spring in background..."
./gradlew bootRun &

cd ../CA2-part1/gradle_basic_demo
echo "Switched to CA2/CA2-part1/gradle_basic_demo - Chat application"

echo "Starting Chat Server in background..."
./gradlew runServer &

echo "==========================================================="
```

___

#### Step 7: _Success messages_

Lastly, we decided to incorporate some success messages, to let us know that our applications were successfully started and deliver us some important info about our apps. 

We also included some ASCII art because, why not?

```bash
echo "
                      __..._   _...__
                  _..-        Y       -.._
                  \  SwITch   |   CA3     /
                  \\  DEVOPS  |  Part 1  //
                  \\\         |         ///
                   \\\ _..---.|.---.._ ///
                    \\ _..---.Y.---.._ //

"

echo "All tasks started successfully!"
echo "==========================================================="
echo "Use port 8080 to access Building REST services with spring."
echo "==========================================================="
echo "Use port 59001 to access Chat server."
```
___

#### Validation

##### Final Vagrantfile and provisioning.sh files and first vagrant up command

Great! Everything is set up the way we need.

At this point our Vagrantfile looks like this:

```bash
Vagrant.configure("2") do |config|

    # Externally naming the VM
    config.vm.define "vm" do |vm|

        # Defining Box
        config.vm.box = "bento/ubuntu-22.04"

        # Internally naming the VM
        config.vm.hostname = "vm"

        # Virtual Machine's hardware characteristics
        config.vm.provider "vmware_desktop" do |v|
            v.memory = 4096              # 4 GB RAM
            v.cpus = 4                   # 4 CPU cores
        end

        # Forwarded ports and static IP
        config.vm.network "forwarded_port", guest: 8080, host: 8080
        config.vm.network "forwarded_port", guest: 59001, host: 59001

        # Shared folder
        config.vm.synced_folder "./shared", "/shared"

        # Provisioning script and environment variable parsing
        config.vm.provision "shell", path: "provisioning.sh", env: { "TOKEN" => ENV["TOKEN"] }

    end

end
```

And our `provisioning.sh` script like so:

```bash
#!/bin/bash

set -e

# Installing dependencies
sudo apt-get update
sudo apt-get install -y git openjdk-17-jdk
echo "Installation complete!"

# Validate Token
if [ -z "$TOKEN" ]; then
  echo "ERROR: TOKEN environment variable is not set"
  echo "Please set a TOKEN environment variable with your GitHub Token"
  exit 1
fi

# Repo URL
REPO="https://x-access-token:${TOKEN}@github.com/devops2526-1251995-1252009/devops2526-1251995-1252009.git"
REPO_DIR="devops2526-1251995-1252009"

echo "==========================================================="
echo "Checking repo..."

# Clone or pull repository
if [ -d "$REPO_DIR" ]; then
  echo "Repo exists, pulling latest changes..."
  cd "$REPO_DIR"
  git pull
else
  echo "Repo not found, cloning..."
  git clone "$REPO"
  cd "$REPO_DIR"
fi

echo "Repo located at $(pwd)"
echo "==========================================================="

echo "Switching to correct branch..."
git switch CA3-part1

echo "==========================================================="

# Stop any existing Gradle processes
sudo pkill -f "bootRun" || true
sudo pkill -f "runServer" || true

cd CA2/CA2-part2
echo "Switched to /CA2/CA2-part2 - REST services with spring"

#./gradlew build
echo "Starting REST services with spring in background..."
./gradlew bootRun &

cd ../CA2-part1/gradle_basic_demo
echo "Switched to CA2/CA2-part1/gradle_basic_demo - Chat application"

echo "Starting Chat Server in background..."
./gradlew runServer &

echo "==========================================================="
echo "
                      __..._   _...__
                  _..-       Y       -.._
                  \  SwITch  |   CA3     /
                  \\  DEVOPS  |  Part 1  //
                  \\\         |         ///
                   \\\ _..---.|.---.._ ///
                    \\ _..---.Y.---.._ //

"

echo "All tasks started successfully!"
echo "==========================================================="
echo "Use port 8080 to access Building REST services with spring."
echo "==========================================================="
echo "Use port 59001 to access Chat server."

```

Time to run our very first `vagrant up` command!

After getting a big output in our terminal with all the messages from the provider, dependencies install and messages from the provisioning script, we can verify if our VM is running by running `vagrant status` command. We should get:

```
Current machine states:

vm                        running (vmware_desktop)

The VM is running. To stop this VM, you can run `vagrant halt` to
shut it down, or you can run `vagrant suspend` to simply suspend
the virtual machine. In either case, to restart it again, run
`vagrant up`.
```

Great! This confirms that our VM (named vm) is up and running!

Now, let's see if our applications are working properly!

___

##### Testing Spring boot app

To test the Spring boot app and its persistence, we need to: 

- Verify that the app works;
- Edit the database, by adding or removing some entry;
- Destroy the VM, create it again and check if the edits remained.

To verify that the app works, let's use our host's browser and access http://localhost:8080/employees. We should see the database info:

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

Great! Our application and H2 server are playing along. At this moment we also notice the presence of a `payrolldb.mv.db` file in our shared folder, exactly how we defined in our `application.properties` file. 

Now let's add an extra employee. We could use the H2 console, but let's use a simple `curl POST` command:

```bash
curl -X POST http://localhost:8080/employees \
     -H "Content-Type: application/json" \
     -d '{
           "firstName": "Samwise",
           "lastName": "Gamgee",
           "role": "gardener",
           "name": "Samwise Gamgee"
         }'
```

Let's check the database again in http://localhost:8080/employees:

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
        "id": 1552,
        "firstName": "Samwise",
        "lastName": "Gamgee",
        "role": "gardener",
        "name": "Samwise Gamgee",
        "_links": {
          "self": {
            "href": "http://localhost:8080/employees/1552"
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

And alas! There's our most centered Hobbit employee, Sam!

Now, to truly test the persistence of our database, let's run a `vagrant destroy` command. After the VM is destroyed, let's create another one with a `vagrant up` command.

At this point we still see that we have a `payrolldb.mv.db` in our host's shared folder, which is promising!

After letting the VM start, let's check our database again in http://localhost:8080/employees and... Sam is still there, success!

The persistence of the database passed the fire test. Let's move on to...

___

##### Testing Chat client

In the provisioning file we have started a Chat Server application. To test if it's working, we need to run a Chat Client and see if we get the chat GUI along with a Screen name selection prompt.

For that, let's move into the correct folder, and execute Gradle's Chat Client process afterwards:

```bash
cd /Users/vitorbarros/switchdev/devopsCA/devops2526-1251995-1252009/CA2/CA2-part1/gradle_basic_demo
./gradlew runClient
```

And... Success! 

```
Starting a Gradle Daemon (subsequent builds will be faster)
> Task :compileJava UP-TO-DATE
> Task :processResources UP-TO-DATE
> Task :classes UP-TO-DATE
> Task :runClient

BUILD SUCCESSFUL in 1m 6s
3 actionable tasks: 1 executed, 2 up-to-date
```

We managed to access the chat server and confirm the success of our whole Vagrant operation for the first part of this assignment!

___

### Last considerations

This Vagrant setup turned out to be extremely successful, apart from one small detail.

When we run the provisioning script and start the applications, we do not have the terminal output we would have if we ran the applications in our host machine. This can be slightly troublesome, because we don't really have any execution information about our apps and do not know exactly when the service is ready. 

Many times, after starting the VM, the web interface of the Building REST services with Spring project would only be ready after 1 minute or so. This can be circumvented by applying health checks, and we will look deeper into that in the part 2 of this assignment.

Apart from that, with this setup, we managed to create a simple, effective and idempotent Vagrant project.

___

### Summary of part 1 of CA3 - Vagrant with one VM

_Presto_! With this Vagrant project tutorial we:

- Learned how to define and configure a virtual machine using Vagrant, including provider selection, hardware allocation, and VM naming;
- Explored port forwarding to allow interaction between host and VM, making services accessible without manually assigning fixed IPs;
- Configured database persistence for the Spring Boot app by combining H2 file-based storage with a shared folder between host and VM;
- Automated dependency installation and environment provisioning with shell scripts, ensuring an idempotent setup;
- Managed Git repositories inside the VM securely by leveraging environment variables to handle authentication tokens;
- Built and executed the Spring Boot and Chat Server applications in the background using Gradle Wrapper, while preserving terminal availability for further commands;
- Verified application functionality, including database persistence and chat server connectivity, demonstrating a reproducible development environment;
- Applied Infrastructure as Code principles to guarantee consistency, repeatability, and automated provisioning for the VM-based development environment.

With this setup, a single `vagrant up` command is enough to initialize the VM, install dependencies, clone repositories, and start all applications, fully prepared for interaction from the host machine.

<hr style="height:2px; background-color:navajowhite;">

## Using Vagrant to setup a virtual environment with two VMs

Building on the first part, this section demonstrates how to create a more complex Vagrant setup with two virtual machines: one for the Spring Boot application and another for the H2 database.

The goal is to provide a fully functional, isolated development environment where both VMs can communicate reliably while remaining independent. The setup covers VM configuration, provisioning scripts, health checks, and automated application deployment, all managed through Vagrant.

Each step is explained in detail, breaking down the configuration and provisioning processes to show how the environment is built from the ground up.

___

#### Initial setup

We don't require any initial setup, as everything we need will be automated from shell scripts and a .yaml configuration file.

___

#### Analysis of the problem

This part of the assignment focuses on setting up a virtual environment with Vagrant, creating two separate VMs: one that hosts the Spring Boot application (app) and another that runs the H2 database (db). This setup mirrors a real-world scenario where applications and databases run on different machines, allowing exploration of inter-service communication, dependency management, and service orchestration.

>Note: We did a deep analysis and work on Spring Boot and Rest service on our previous assignment, but just as a quick reminder:  Spring Boot is a framework that simplifies building and running Java applications by providing embedded servers, automatic configuration, and pre-packaged dependencies. In this project, it hosts a REST service, which exposes application functionality over HTTP endpoints, allowing clients to interact with resources without directly accessing the database.

By default, Spring Boot connects to an in-memory database. To simulate a more realistic scenario, the H2 database runs in server mode, and the Spring application connects as a client via JDBC. The application VM only starts once the database is fully up and running, ensuring reliable connectivity.

Resource management is also important: each VM is allocated sufficient CPU, memory, and disk space to run smoothly without performance issues. These resources are configured in the Vagrantfile according to the provider.

Finally, custom SSH keys are used to provide controlled, secure access to each VM, reducing the risk of unauthorized connections while supporting automated workflows and collaboration among multiple developers.

___

With a clear understanding of the problem, we can now move on to designing the solution!

___

#### Design of the solution

Let’s break down the requested task and our workflow into smaller parts, focusing on how to set up, configure, and orchestrate the two VMs that will host the Spring Boot application and the H2 database.

> At this point we will assume that every new part of this class assignment will be managed in Git with its own branch, and we won't cover extended information about Git management.

For ease of implementation, we decided to divide the development of this assignment into several steps. We used GitHub's issues tool to create tasks and allocate them between the collaborators.

For this section of the assignment, the issues will include:

2. Using Vagrant to setup a virtual environment with two VMs:

   1. `Vagrantfile` setup and VM definition:
      1. Set up two VMs: one for the Spring Boot application (app) and one for the H2 database (db), allocating sufficient CPU, memory, resources;
      2. Configure private networking and port forwarding to allow both internal VM communication and external access from the host machine;
      3. Introduce health checks so that the application VM only starts after the database VM is fully up and ready.
   
   2. Database VM provisioning:
      1. Create `provisioningDB` script;
      2. Automate the installation of dependencies and setup of the H2 database;
      3. Start the database in server mode and confirm that it is ready to accept connections.
   
   3. Application VM provisioning:
      1. Create `provisioningDB` script;
      2. Automate the installation of dependencies for the application VM;
      3. Clone or update the project repository, ensure correct environment configuration, and start the Spring Boot application only after the database is ready.
   
   4. Validation:
      1. Run vagrant up to start both VMs and trigger provisioning; 
      2. Confirm the database starts first and the application waits until the database is ready; 
      3. Verify the Spring Boot app launches without errors and is accessible at http://localhost:8080.

   5. Secure SSH access configuration with custom SSH keys:
      1. Generate a secure SSH key pair and store its path in an environment variable for easy reuse;
      2. Update the `Vagrantfile` to configure SSH access for each VM, replacing default keys with the custom key; 
      3. Create the `ssh_setup.rb` script to manage the provisioning of the custom key access for all VMs.

Having outlined the strategy, our focus now shifts to implement the proposed solution!

___

#### Implementation

This implementation will go through all the files and configurations created for this part of the assignment. The goal is to ensure that each component is correctly defined and functional. In Step 4, the setup will be validated. 

___

##### Step 1: _Vagrantfile setup and VM definition_

In this step, we create the virtual environment for Part 2 using Vagrant. This builds on Part 1, where we installed base software (Java, Git) and configured SSH access.

To begin, we need to create a project folder named CA3-part2 and initialize a Vagrant project inside it with:

```
mkdir CA3-part2
cd CA3-part2
vagrant init
```

This generates a `Vagrantfile` which serves as the blueprint for all virtual machines (VMs) in the project, including networking, resource allocation, and provisioning.

The explanation will be presented in sections: first covering the global configurations, followed by the individual setup for each VM.

###### Global Vagrant configuration

We first define global settings that will be shared by all virtual machines:

```ruby
Vagrant.configure("2") do |config|
  # Base box
  config.vm.box = "bento/ubuntu-22.04"
```

Explanation:
- `Vagrant.configure("2")` specifies the configuration syntax version used by Vagrant;
- `config.vm.box` defines the base image Ubuntu 22.04 environment across the project.

___

Since this project uses two VMs each requires specific settings for memory, CPU, hostname, networking, ports, and provisioning to ensure independent operation and reliable communication.

___

##### VM db configuration

###### Database machine definition

This section defines the database VM, assigns its identity, configures internal networking, and allocates the resources needed to run the H2 database reliably.

```ruby
# VM DB
config.vm.define "db" do |db|
db.vm.hostname = "database"
db.vm.network "private_network", ip: "192.168.56.10"

    # VMware resources
    db.vm.provider :vmware_desktop do |vmware|
      vmware.memory = 4096
      vmware.cpus = 2
      vmware.vmx["displayName"] = "DatabaseVM"
    end
```
Explanation:
- `config.vm.define "db"` creates a VM named db to host the database service;
- `db.vm.hostname` sets a hostname for the VM;
- `private_network` with a static IP guarantees reliable communication with the application VM;
- Inside the `vmware_desktop` provider block:
  - memory is allocated to support database operations; 
  - cpus are set to handle concurrent requests; 
  - displayName provides an easy-to-identify name in the virtualization interface.

Since the database workload is more memory intensive than CPU-bound, the resource allocation is adjusted to prioritize memory over processing power, reflecting the actual needs of the database service. **In vagrant, we cant define the disk resource.**

###### Port forwarding, shared storage, and provisioning

This block makes the database accessible from the host, ensures data persistence, and automates setup:
```ruby
db.vm.network "forwarded_port", guest: 8082, host: 8082, auto_correct: true
    db.vm.synced_folder "./shared", "/shared"
    db.vm.provision "shell", path: "provisioningDB.sh"
  end
```
Explanation:
- `forwarded_port` maps the H2 web console from the VM to the host machine so it can be accessed through the browser;
- `synced_folder` shares files between the VM and host, keeping database files persistent across reboots;
- `provision "shell"` automatically runs the database setup script when the VM is created or provisioned, **this script will created in step 2**.

___

##### VM app configuration

###### Database machine definition

As before this section defines the VM, in this case the application VM.

```ruby
# VM APP
config.vm.define "app" do |app|
app.vm.hostname = "webserver"
app.vm.network "private_network", ip: "192.168.56.11"

    # VMware resources
    app.vm.provider :vmware_desktop do |vmware|
      vmware.memory = 2048
      vmware.cpus = 4
      vmware.vmx["displayName"] = "AppVM"
    end
```
Explanation:
- as before, `config.vm.define "app"` creates the VM, this time responsible for hosting the Spring Boot application;
- `app.vm.network "private_network"` guarantees a static ip with a different host identifier within that network, `ip: "192.168.56.11"`;
-  resources are also configured specifically for this VM.

Since this VM runs the application, CPU resources are prioritized over memory to ensure it can efficiently handle incoming requests and process data. **In vagrant, we cant define the disk resource.**

###### Port forwarding, shared storage, and provisioning

This block exposes the REST service to the host and automates application setup and startup.

```ruby
app.vm.network "forwarded_port", guest: 8080, host: 8080
app.vm.provision "shell", path: "provisioningAPP.sh", env: { "TOKEN" => ENV["TOKEN"] }
end
```
Explanation:
- `forwarded_port maps the Spring Boot service to the host machine;
- `provision "shell"` runs the application provisioning script, **this script will be created in step 3**;
- `env` parameter securely injects environment variables without hardcoding sensitive values. This variable is the same used part1 of this assignment.

___

With all the configurations and VM definitions in place, the final Vagrantfile should look like this:

```bash
# -*- mode: ruby -*-
# vi: set ft=ruby :

# All Vagrant configuration is done below. The "2" in Vagrant.configure
# configures the configuration version (we support older styles for
# backwards compatibility). Please don't change it unless you know what
# you're doing.

Vagrant.configure("2") do |config|
  # Base box
  config.vm.box = "bento/ubuntu-22.04"

  # VM DB
  config.vm.define "db" do |db|
    db.vm.hostname = "database"
    db.vm.network "private_network", ip: "192.168.56.10"

    # VMware resources
    db.vm.provider :vmware_desktop do |vmware|
      vmware.memory = 4096
      vmware.cpus = 2
      vmware.vmx["displayName"] = "DatabaseVM"
    end

    db.vm.network "forwarded_port", guest: 8082, host: 8082, auto_correct: true
    db.vm.synced_folder "./shared", "/shared"
    db.vm.provision "shell", path: "provisioningDB.sh"
  end

  # VM APP
  config.vm.define "app" do |app|
    app.vm.hostname = "webserver"
    app.vm.network "private_network", ip: "192.168.56.11"

    # VMware resources
    app.vm.provider :vmware_desktop do |vmware|
      vmware.memory = 2048
      vmware.cpus = 4
      vmware.vmx["displayName"] = "AppVM"
    end

    app.vm.network "forwarded_port", guest: 8080, host: 8080
    app.vm.provision "shell", path: "provisioningAPP.sh", env: { "TOKEN" => ENV["TOKEN"] }
  end

  # The most common configuration options are documented and commented below.
  # For a complete reference, please see the online documentation at
  # https://docs.vagrantup.com.

  # Every Vagrant development environment requires a box. You can search for
  # boxes at https://vagrantcloud.com/search.
  # config.vm.box = "base"

  # Disable automatic box update checking. If you disable this, then
  # boxes will only be checked for updates when the user runs
  # `vagrant box outdated`. This is not recommended.
  # config.vm.box_check_update = false

  # Create a forwarded port mapping which allows access to a specific port
  # within the machine from a port on the host machine. In the example below,
  # accessing "localhost:8080" will access port 80 on the guest machine.
  # NOTE: This will enable public access to the opened port
  # config.vm.network "forwarded_port", guest: 80, host: 8080

  # Create a forwarded port mapping which allows access to a specific port
  # within the machine from a port on the host machine and only allow access
  # via 127.0.0.1 to disable public access
  # config.vm.network "forwarded_port", guest: 80, host: 8080, host_ip: "127.0.0.1"

  # Create a private network, which allows host-only access to the machine
  # using a specific IP.
  # config.vm.network "private_network", ip: "192.168.33.10"

  # Create a public network, which generally matched to bridged network.
  # Bridged networks make the machine appear as another physical device on
  # your network.
  # config.vm.network "public_network"

  # Share an additional folder to the guest VM. The first argument is
  # the path on the host to the actual folder. The second argument is
  # the path on the guest to mount the folder. And the optional third
  # argument is a set of non-required options.
  # config.vm.synced_folder "../data", "/vagrant_data"

  # Disable the default share of the current code directory. Doing this
  # provides improved isolation between the vagrant box and your host
  # by making sure your Vagrantfile isn't accessible to the vagrant box.
  # If you use this you may want to enable additional shared subfolders as
  # shown above.
  # config.vm.synced_folder ".", "/vagrant", disabled: true

  # Provider-specific configuration so you can fine-tune various
  # backing providers for Vagrant. These expose provider-specific options.
  # Example for VirtualBox:
  #
  # config.vm.provider "virtualbox" do |vb|
  #   # Display the VirtualBox GUI when booting the machine
  #   vb.gui = true
  #
  #   # Customize the amount of memory on the VM:
  #   vb.memory = "1024"
  # end
  #
  # View the documentation for the provider you are using for more
  # information on available options.

  # Enable provisioning with a shell script. Additional provisioners such as
  # Ansible, Chef, Docker, Puppet and Salt are also available. Please see the
  # documentation for more information about their specific syntax and use.
  # config.vm.provision "shell", inline: <<-SHELL
  #   apt-get update
  #   apt-get install -y apache2
  # SHELL
end
```

Summary of Vagrantfile:
- Defines two VMs: db for H2 database and app for Spring Boot application;
- Configures memory, CPU, hostnames, private networking, and port forwarding;
- Sets up a shared folder and provisioning scripts for each VM;
- Reuses key setups from Part 1 for software installation and SSH;
- Prepares both VMs to be ready and able to communicate reliably.

___

##### Step 2: _Database VM provisioning_

In this step we will setup database VM  by creating `provisioningDB.sh` script that:
- Installs dependencies (Java, networking tools);
- Downloads and configures H2 database in server mode;
- Starts H2 in the background with persistent storage;
- Performs a health check to ensure the database is ready before the application VM connects.

Each section of the script is explained to show its role in preparing the database environment.

___

##### Shebang and Error Handling

In the first section we define the script interpreter and guarantees safe execution.

```bash
#!/bin/bash
set -e
```

Explanation:
- `#!/bin/bash` tells the system to execute the script using the Bash shell;
- `set -e` makes the script exit immediately if any command fails, preventing partial or broken setups.

___

###### Dependencies installation

This section prepares the VM by installing all necessary software and tools that the database will depend on:

```bash
apt-get update -y
apt-get install -y openjdk-17-jdk wget net-tools curl
echo "DB provisioning complete!"
```

Explanation:
- `apt-get update -y` refreshes the package lists so the latest versions are available;
- `apt-get install -y`... installs the required software, including Java (needed to run H2), networking tools, and utilities for downloading files;
- finally, `echo`provides feedback that the initial setup step finished successfully. This simple feedback is helpful for monitoring progress and debugging during provisioning.

___

###### H2 Database Configuration

Next we set up the H2 database by defining the version, preparing the installation path, and downloading the database JAR if it’s not already present. 

```bash
H2_VERSION="2.2.224"
H2_JAR="/opt/h2-${H2_VERSION}.jar"

#Download H2 if Not Present
if [ ! -f "$H2_JAR" ]; then
  wget -q "https://repo1.maven.org/maven2/com/h2database/h2/${H2_VERSION}/h2-${H2_VERSION}.jar" -O "$H2_JAR"
  #chown root:root "$H2_JAR"
fi

echo "Starting H2 TCP server + Web Console..."
```

Explanation:
- `H2_VERSION` and `H2_JAR` define the version of H2 to install and the path where the JAR will reside;
- The `if` block checks if the H2 JAR already exists, preventing unnecessary downloads; 
- `wget -q` silently downloads the JAR if missing, keeping the installation automated and quiet; 
- The commented `chown` line could be used to set file ownership if needed; 
- lastly, `echo` outputs a message indicating that the database is about to start, helping track provisioning progress.

After setting up the H2 database, we need to configure the `application.proprieties`file in `app/src/resources` directory of our Spring Boot app.

Previously, in [configuring the H2 database behaviour](#configuring-the-h2-database-behaviour-for-database-disk-storage) part 1 of this assignment, the configuration was set for a single VM using a local, file-based database.

For a multi-VM setup, update the database connection to use a TCP URL pointing to the database VM’s IP and port:

```properties
spring.datasource.url=jdbc:h2:tcp://192.168.56.10:9092/payrolldb;
```

This ensures that the application VM can access the H2 database running on the separate database VM.

Additionally, disable the H2 web console to avoid exposing it remotely:

```properties
spring.h2.console.enabled=false
```

Our `application.properties` file will look like this:

```properties
#This is a property file to persistently save data to the disk.
app.name=Payroll App
app.environment=dev
app.version=@VERSION@
app.buildTime=@BUILD_TIME@

# Remote H2 server
spring.datasource.url=jdbc:h2:tcp://192.168.56.10:9092/payrolldb;
spring.datasource.username=sa
spring.datasource.password=
spring.datasource.driver-class-name=org.h2.Driver

# Let Hibernate update the schema automatically
spring.jpa.hibernate.ddl-auto=update

# No H2 web console
spring.h2.console.enabled=false
```

___

###### Start H2 Database in Server Mode

This section launches the H2 database as a server, enabling both TCP connections for applications and a web console for monitoring. It also logs output to a file and runs in the background to keep the VM ready for further provisioning.

```bash
# Start H2 in server mode (TCP + Web), baseDir=/shared
nohup java -cp "$H2_JAR" org.h2.tools.Server \
  -tcp -tcpAllowOthers -tcpPort 9092 -ifNotExists \
  -web -webAllowOthers -webPort 8082 \
  -baseDir /shared \
  > /shared/h2.log 2>&1 &
```

Explanation:
- `nohup` keeps the H2 server running in the background even after the provisioning script or shell session ends; 
- `java -cp "$H2_JAR" org.h2.tools.Server` runs the H2 server using the downloaded JAR; 
- `-tcp` starts the TCP server for client connections, and `-tcpAllowOthers` allows connections from other machines in the network; 
- `-tcpPort 9092` sets the TCP port for database access, and `-ifNotExists` prevents overwriting on existing databases; 
- `-web` enables the web console, and `-webAllowOthers` allows remote access to it on `-webPort 8082`(optional); 
- `-baseDir /shared` stores database files in a shared folder accessible from the host;
- `> /shared/h2.log 2>&1 &` redirects both standard output and errors to a log file and runs the process in the background, so provisioning can continue without waiting.

Lastly, make sure that the `shared` folder exists in your project directory, if not create it. The shared folder ensures H2 database files and logs are stored persistently and accessible from both the VM and host. **Without it, data and logs would be lost**.

___

###### Heath check

This section is crucial because it acts as a health check for the database VM. It repeatedly tests whether the H2 database has fully started and if it's ready to accept connections.

This guarantees the correct startup order of the virtual machines: the application VM should only attempt to connect to the database after it’s ready. Without this step, the Spring Boot application could fail to start or encounter errors connecting to the database.

```bash
# Wait for H2 TCP port 
MAX_RETRIES=60  # Max attempts before giving up
COUNT=0         # Attempt counter

until nc -z localhost 9092; do
  COUNT=$((COUNT+1))
  if [ "$COUNT" -ge "$MAX_RETRIES" ]; then
    echo "ERROR: H2 failed to start after $MAX_RETRIES retries. Check /shared/h2.log"
    exit 1  # Stop provisioning if DB isn't ready
  fi
  echo "Waiting for H2 to start... $COUNT/$MAX_RETRIES"
  sleep 2  # Pause between retries
done

# Success feedback
echo "H2 TCP server is UP on port 9092"        # DB is ready for connections
echo "H2 Web console available at http://localhost:8082"  # Access console
echo "Database files will be in /shared (e.g. /shared/payrolldb.mv.db)"  # Persistent storage
```

Explanation:
- `MAX_RETRIES` and `COUNT` set the number of connection attempts to prevent infinite waiting;
- `nc -z localhost 9092` checks if the database is listening on the TCP port;
- If the maximum retries are exceeded, the script exits with an error, stopping further provisioning to avoid cascading failures;
- lastly,`echo` messages provide real-time feedback, confirming that the database is fully up and showing where to access the console and data files.

___

With all dependencies, H2 configuration, server startup, and health checks in place, the `provisioningDB.sh` script should look like this:

```bash
#!/bin/bash
set -e

# Install dependencies
apt-get update -y
apt-get install -y openjdk-17-jdk wget net-tools curl
echo "DB provisioning complete!"

# H2 configuration
H2_VERSION="2.2.224"
H2_JAR="/opt/h2-${H2_VERSION}.jar"

if [ ! -f "$H2_JAR" ]; then
  wget -q "https://repo1.maven.org/maven2/com/h2database/h2/${H2_VERSION}/h2-${H2_VERSION}.jar" -O "$H2_JAR"
  #chown root:root "$H2_JAR"
fi

echo "Starting H2 TCP server + Web Console..."

# Start H2 in server mode 
nohup java -cp "$H2_JAR" org.h2.tools.Server \
  -tcp -tcpAllowOthers -tcpPort 9092 -ifNotExists \
  -web -webAllowOthers -webPort 8082 \
  -baseDir /shared \
  > /shared/h2.log 2>&1 &

# Wait for H2 TCP port
MAX_RETRIES=60
COUNT=0

until nc -z localhost 9092; do
  COUNT=$((COUNT+1))
  if [ "$COUNT" -ge "$MAX_RETRIES" ]; then
    echo "ERROR: H2 failed to start after $MAX_RETRIES retries. Check /shared/h2.log"
    exit 1
  fi
  echo "Waiting for H2 to start... $COUNT/$MAX_RETRIES"
  sleep 2
done

#Success messages
echo "H2 TCP server is UP on port 9092"
echo "H2 Web console available at http://localhost:8082"
echo "Database files will be in /shared (e.g. /shared/payrolldb.mv.db)"
```

Summary of `provisioningDB.sh`:
- installs required dependencies;
- sets up the H2 database;
- starts it in server mode with persistent storage;
- and finally Waits for the database to be ready before starting the application.

___

###### Notes

Since these parameters were already added to the Vagrantfile, the database provisioning script is executed automatically when the VM starts, and it uses the shared folder defined below:

```
db.vm.synced_folder "./shared", "/shared"
db.vm.provision "shell", path: "provisioningDB.sh"
```

Make sure that the `shared` folder exists in your project directory, if not **create it**. If this folder does not exist, the database will fail to store its data persistently, and logs may be **lost**.

Finally, let's make the script executable with:

```
chmod +x provisioningDB.sh
```

___

##### Step 3: _Application VM provisioning_

This step we will create the `provisioningAPP.sh` script that sets up the application VM: installs dependencies, configures the repository, waits for the database, and starts the Spring Boot app. The script is broken into sections to explain each part clearly.

___

###### Dependencies installation

Similar to `provisioningDB.sh`, this section prepares the VM by installing all the software and tools required for the application to run:

```bash
apt-get update
apt-get install -y git openjdk-17-jdk
echo "App provisioning complete!"
```

The main difference is that here, `apt-get install -y` installs Git for version control and Java JDK 17 for running Spring Boot;

___

###### Repository access setup

This section checks that the VM can access the project repository and prepares the necessary variables for cloning or updating it:

```bash
# Validate TOKEN
if [ -z "$TOKEN" ]; then
  echo "ERROR: TOKEN environment variable is not set"
  exit 1
fi

# Repo configuration
REPO="https://x-access-token:${TOKEN}@github.com/devops2526-1251995-1252009/devops2526-1251995-1252009.git"
REPO_DIR="/home/vagrant/devops2526-1251995-1252009"

echo "=== Checking repo ==="
```

Explanation:
- the script first checks if the `TOKEN` variable is set for secure GitHub access, exiting if missing. This is the same variable created for part 1 of the assignment;
- `REPO` holds the repository URL with the token for authentication;
- `REPO_DIR` sets the local path for cloning or updating;
- `echo` signals the start of the repository validation step.

___

###### Clone or update repository

Building on the previous section where repository variables and access were configured, this part ensures that the application code is present and up to date on the VM. It first checks if the repository has already been cloned:

```bash
# Clone or update repository
if [ -d "$REPO_DIR/.git" ]; then
  echo "Repo exists, pulling latest changes..."
  cd "$REPO_DIR"
  git pull
else
  echo "Repo not found, cloning..."
  git clone "$REPO" "$REPO_DIR"
fi
```

Explanation:
- If the repository already exists, it enters the folder and updates it with the latest changes;
- If it’s missing, it clones the repository from GitHub using the token for access.

Next, we set up the project workspace:

```bash
# Ensure correct ownership
#chown -R vagrant:vagrant "$REPO_DIR"
cd "$REPO_DIR/CA2/CA2-part2"
git switch CA3-part2
```

Explanation:
- `chown -R` is comment in case we need to recursively change file ownership within the repository directory;
- Enters the project subdirectory where the Spring Boot application resides;
- Switches to the correct branch (CA3-part2) to continue development.

___

###### Spring Boot application startup

This section implements a health check that delays the application startup until the database VM is reachable. 

This step guarantees that the Spring Boot application only starts after the database is fully operational, avoiding startup errors and ensuring proper inter VM communication.

```bash
# Wait for database availability
DB_HOST=192.168.56.10      # Database VM private IP
DB_PORT=9092               # H2 TCP server port
MAX_RETRIES=300            # Maximum number of connection attempts
COUNT=0                    # Retry counter

echo "Waiting for database at $DB_HOST:$DB_PORT ..."

# Loop until the database TCP port becomes reachable
while ! nc -z "$DB_HOST" "$DB_PORT"; do
  COUNT=$((COUNT + 1))
  # Stop provisioning if the database never becomes available
  if [ "$COUNT" -ge "$MAX_RETRIES" ]; then
    echo "ERROR: Database did not become available after $MAX_RETRIES attempts"
    exit 1
  fi
  echo "Database not ready yet... retry $COUNT/$MAX_RETRIES"
  sleep 5                           # Wait before retrying
done

echo "Database is UP!"

# Start Spring Boot in the background and log output
echo "Starting REST services with Spring Boot in the background..."
nohup ./gradlew bootrun --quiet \
  > spring.log 2>&1 &
```

Explanation:
- The database host and port are defined using the static private network address;
- `nc -z` checks if the database TCP port is open without sending data;
- The loop retries until the database becomes reachable or the retry limit is reached;
- Once the database is reachable, `nohup ./gradlew bootrun --quiet > spring.log 2>&1 &` launches the Spring Boot application in the background, logging output to spring.log.

___

###### Application Startup confirmation

Lastly, this section acts as a final health check, confirming that the Spring Boot application has started successfully and is reachable via its REST endpoint. Only after this confirmation does the script display the final success message, signaling that the application is running and ready for use.

```bash
# Health check: verifies if Spring Boot app is running
APP_URL="http://localhost:8080/employees"
MAX_RETRIES=120
COUNT=0

echo "Waiting for Spring Boot app to be reachable..."

#Continuously check the REST endpoint until it responds or times out.
until curl -sf "$APP_URL" > /dev/null; do
  COUNT=$((COUNT+1))
  if [ "$COUNT" -ge "$MAX_RETRIES" ]; then
    echo "ERROR: Spring Boot app did not start"
    exit 1
  fi
  echo "App not ready yet... $COUNT/$MAX_RETRIES"
  sleep 5
done

echo "Spring Boot app is UP!"
```

Once the endpoint responds, a success message confirms that the Spring Boot application is running:

```bash
echo "==========================================================="
echo "
                       _..._    _..._
                  _..-´       Y      `-.._
                  \  SwITch   |   CA3     /
                  \\  DEVOPS  |  Part 2  //
                  \\\         |         ///
                   \\\ _..---.|.---.._ ///
                    \\ _..---.Y.---.._ //
"
echo "All tasks started successfully!"
echo "==========================================================="
echo "Use port 8080 to access REST services."
```

___

The final provisioningAPP.sh script should look like this:

```bash
#!/bin/bash
set -e

# Provisioning
apt-get update
apt-get install -y git openjdk-17-jdk
echo "App provisioning complete!"

# Validate TOKEN
if [ -z "$TOKEN" ]; then
  echo "ERROR: TOKEN environment variable is not set"
  exit 1
fi

# Repo configuration
REPO="https://x-access-token:${TOKEN}@github.com/devops2526-1251995-1252009/devops2526-1251995-1252009.git"
REPO_DIR="/home/vagrant/devops2526-1251995-1252009"

echo "=== Checking repo ==="

# Clone or update repository
if [ -d "$REPO_DIR/.git" ]; then
  echo "Repo exists, pulling latest changes..."
  cd "$REPO_DIR"
  git pull
else
  echo "Repo not found, cloning..."
  git clone "$REPO" "$REPO_DIR"
fi

# Ensure correct ownership
#chown -R vagrant:vagrant "$REPO_DIR"
cd "$REPO_DIR/CA2/CA2-part2"
git switch CA3-part2

# Wait for database
DB_HOST=192.168.56.10
DB_PORT=9092
MAX_RETRIES=300
COUNT=0

echo "Waiting for database at $DB_HOST:$DB_PORT ..."

while ! nc -z "$DB_HOST" "$DB_PORT"; do
  COUNT=$((COUNT + 1))
  if [ "$COUNT" -ge "$MAX_RETRIES" ]; then
    echo "ERROR: Database did not become available after $MAX_RETRIES attempts"
    exit 1
  fi
  echo "Database not ready yet... retry $COUNT/$MAX_RETRIES"
  sleep 5
done

echo "Database is UP!"

# Start Spring Boot app
echo "Starting REST services with Spring Boot in the background..."
nohup ./gradlew bootrun --quiet \
  > spring.log 2>&1 &

# Verify Spring Boot app is running
APP_URL="http://localhost:8080/employees"
MAX_RETRIES=120
COUNT=0

echo "Waiting for Spring Boot app to be reachable..."

until curl -sf "$APP_URL" > /dev/null; do
  COUNT=$((COUNT+1))
  if [ "$COUNT" -ge "$MAX_RETRIES" ]; then
    echo "ERROR: Spring Boot app did not start"
    exit 1
  fi
  echo "App not ready yet... $COUNT/$MAX_RETRIES"
  sleep 5
done

echo "Spring Boot app is UP!"

echo "==========================================================="
echo "
                       _..._    _..._
                  _..-´       Y      `-.._
                  \  SwITch   |   CA3     /
                  \\  DEVOPS  |  Part 2  //
                  \\\         |         ///
                   \\\ _..---.|.---.._ ///
                    \\ _..---.Y.---.._ //
""
echo "All tasks started successfully!"
echo "==========================================================="
echo "Use port 8080 to access REST services."
```

Summary of `provisioningAPP.sh`:
- Installs necessary software on the application VM;
- Validates repository access and sets up project code;
- Waits for the database VM to be reachable;
- Starts the Spring Boot application in the background;
- Performs health checks to confirm the application is running.

___

###### Notes

As configured in the Vagrantfile, the application provisioning script is executed automatically when the application VM starts:

```ruby
app.vm.provision "shell", path: "provisioningAPP.sh", env: { "TOKEN" => ENV["TOKEN"] }
```

Make sure the `TOKEN` environment variable is set on the host machine. Otherwise, provisioning will fail when attempting to access the repository.

Finally, let's make the script executable with:

```
chmod +x provisioningAPP.sh
```

___

##### Step 4: _Validation_

With both virtual machines fully configured, the next step is to validate that the environment starts correctly and that all services are running as expected.

Before starting, confirm that your project directory follows this structure:

```
CA3-part2/
├── Vagrantfile
├── provisioningDB.sh
├── provisioningAPP.sh
└── shared/
```
- `Vagrantfile`, provisioning and helper scripts;
- `shared/` folder for shared data between host and VMs.

This validation will be performed by starting the environment and **analyzing the output** produced during provisioning. The messages printed by the scripts will confirm each step of the setup process and will make it easy to identify potential issues.
To start the environment, run:

```
vagrant up
```

As the command executes, observe the output carefully. It will show:
- the creation of both virtual machines;
- the execution of the database provisioning script;
- the startup and validation of the application VM;
- and the successful launch of the Spring Boot application.

```
vagrant up
Bringing machine 'db' up with 'vmware_desktop' provider...
Bringing machine 'app' up with 'vmware_desktop' provider...
==> db: Cloning VMware VM: 'bento/ubuntu-22.04'. This can take some time...
==> db: Checking if box 'bento/ubuntu-22.04' version '202510.26.0' is up to date...
==> db: Verifying vmnet devices are healthy...
==> db: Preparing network adapters...
==> db: Starting the VMware VM...
==> db: Waiting for the VM to receive an address...
==> db: Forwarding ports...
    db: -- 8082 => 8082
    db: -- 22 => 2222
==> db: Waiting for machine to boot. This may take a few minutes...
    db: SSH address: 127.0.0.1:2222
    db: SSH username: vagrant
    db: SSH auth method: private key
_   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _   

    # At this stage, Vagrant has finished creating the DB VM using Ubuntu 22.04
    # and is configuring networking, SSH access, and port forwarding.

_   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _  
==> db: Machine booted and ready!
==> db: Setting hostname...
==> db: Configuring network adapters within the VM...
==> db: Waiting for HGFS to become available...
==> db: Enabling and configuring shared folders...
    db: -- /Users/marcelosirocha/Documents/DEVOPS/Assignment/devops2526-1251995-1252009/CA3/CA3-part2/shared: /shared
    db: -- /Users/marcelosirocha/Documents/DEVOPS/Assignment/devops2526-1251995-1252009/CA3/CA3-part2: /vagrant
==> db: Running provisioner: shell...
_   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _    

    # The shared folder is mounted and the database provisioning script starts.
    # Dependencies are installed and the H2 database is configured.
    
_   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _
db: DB provisioning complete!
    db: Starting H2 TCP server + Web Console...
    db: Waiting for H2 to start... 1/60
    db: H2 TCP server is UP on port 9092
    db: H2 Web console available at http://localhost:8082
    db: Database files will be in /shared (e.g. /shared/payrolldb.mv.db)
    ==> db: Running provisioner: file...
_   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _
        
    # Database provisioning finished successfully.
    # The H2 database is running and ready to accept connections.
    # Database VM setup is complete.
    # Vagrant now proceeds to start the application VM.
    
_   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _  
==> app: Cloning VMware VM: 'bento/ubuntu-22.04'. This can take some time...
==> app: Checking if box 'bento/ubuntu-22.04' version '202510.26.0' is up to date...
==> app: Verifying vmnet devices are healthy...
==> app: Preparing network adapters...
==> app: Fixed port collision for 22 => 2222. Now on port 2200.
==> app: Starting the VMware VM...
==> app: Waiting for the VM to receive an address...
==> app: Forwarding ports...
    app: -- 8080 => 8080
    app: -- 22 => 2200
==> app: Waiting for machine to boot. This may take a few minutes...
    app: SSH address: 127.0.0.1:2200
    app: SSH username: vagrant
    app: SSH auth method: private key
_   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _  

    # The application VM is created using the same Ubuntu base image.
    # Port forwarding exposes the Spring Boot service to the host.

_   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _  
==> app: Machine booted and ready!
==> app: Setting hostname...
==> app: Configuring network adapters within the VM...
==> app: Waiting for HGFS to become available...
==> app: Enabling and configuring shared folders...
    app: -- /Users/marcelosirocha/Documents/DEVOPS/Assignment/devops2526-1251995-1252009/CA3/CA3-part2: /vagrant
==> app: Running provisioner: shell...
_   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _ 

    # Application provisioning begins.
    # Required software such as Git and Java is installed.
    
_   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _  
    app: App provisioning complete!
    app: === Checking repo ===
    app: Repo not found, cloning...
    app: Cloning into '/home/vagrant/devops2526-1251995-1252009'...
    app: Switched to a new branch 'CA3-part2'
    app: Branch 'CA3-part2' set up to track remote branch 'CA3-part2' from 'origin'.
_   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _ 

    # The project repository is cloned and the correct branch is checked out.

_   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _  
    app: Waiting for database at 192.168.56.10:9092 ...
    app: Database is UP!
_   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _      

    # The application waits for the database VM.
    # Spring Boot only starts after the database becomes available.

_   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _  
    app: Starting REST services with Spring Boot in the background...
    app: Waiting for Spring Boot app to be reachable...
    app: App not ready yet... 1/120
    app: App not ready yet... 2/120
    app: App not ready yet... 3/120
_   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _      

    # Spring Boot is starting and performing health checks.

_   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _  
    app: Spring Boot app is UP!
    app: ===========================================================
    app: 
    app:                       __..._   _...__
    app:                   _..-       Y       -.._
    app:                   \  SwITch  |   CA3     /
    app:                   \  DEVOPS  |  Part 2  //
    app:                   \\         |         ///
    app:                    \\ _..---.|.---.._ ///
    app:                     \ _..---.Y.---.._ //
    app: 
    app: All tasks started successfully!
    app: ===========================================================
    app: Use port 8080 to access REST services.
_   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _ 
    
    # The application is fully running and accessible from the host at:
    # http://localhost:8080

_   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _   _
==> app: Running provisioner: file...
    app: /Users/marcelosirocha/.ssh/my_vagrant_key.pub => /home/vagrant/.ssh/custom_vagrant_key.pub
==> app: Running provisioner: shell...
    app: Running: inline script
```

These messages confirm that each step from the VM creation, network setup, software installation, database startup, and application configuration, has completed successfully.

If an error occurs, identify the most recent echo message that ran successfully. From that point, check the corresponding section in the script to pinpoint the problem.

Once all VMs are running without errors, validate the setup by accessing the application in your browser at http://localhost:8080. A detailed explanation of how to test and interact with the Spring Boot application was already covered in Part 1 [Testing Spring boot app](#testing-spring-boot-app) of this assignment. We recommend referring back to that section.

___

##### Step 5: _Secure SSH access configuration with custom SSH keys_

In this step, we will configure Vagrant to use a custom SSH key instead of relying solely on the default insecure key.

The process will involve several key tasks:
- Generating a custom SSH key pair and storing its path in an environment variable;
- Updating the `Vagrantfile` to configure SSH access for each VM using a helper script;
- Creating the `ssh_setup.rb` script to handle the provisioning of the custom key;
- Testing the SSH connection to the VM's using the custom key to ensure everything works correctly.

Before we dive into the tasks, it is important to understand how Vagrant manages SSH connections by default and how the first login is handled. This foundation will help explain why we should create our custom SSH key to improve both security and automation.

###### SSH connections

SSH (Secure Shell) is the standard protocol for securely connecting to remote machines. In Vagrant, SSH is the primary channel for logging into a VM, running provisioning scripts, installing software, and managing configurations.

SSH relies on a key pair: a private key stays on the client machine, while the corresponding public key is stored on the VM in the ~/.ssh/authorized_keys file. The VM only grants access if the client proves ownership of the matching private key.

By default, Vagrant boxes come with a well-known “insecure” key pair to simplify the first login. This allows Vagrant to automatically connect to the VM on the initial vagrant up without requiring manual configuration.

Since Vagrant 1.7, this process has been enhanced for security:
- On the first boot, Vagrant generates a unique per-VM key pair to replace the insecure key;
- The private key is stored locally under the .vagrant/ directory in the project folder;
- The corresponding public key is uploaded to the VM and appended to ~/.ssh/authorized_keys.

This mechanism ensures that each VM has automated initial access, unique authentication for all subsequent logins, seamless integration with provisioning workflows, and isolation of VM credentials. Even if someone knows the default insecure key, it cannot be used after the first boot.

###### Custom SSH keys
While Vagrant’s built-in system works well for simple setups, in professional or multi-developer environments we often need more control over access. Custom SSH keys allow us to:
- Precisely control who can log in to each VM;
- Ensure consistency across multi-VM setups;
- Improve security and streamline automated workflows, including CI/CD pipelines.

___

To implement this, we will generate our own key pair and configure Vagrant to use it for all subsequent logins.

>Tip: When prompted for a passphrase, you can leave it empty to allow Vagrant to connect automatically without prompting for a password, which is ideal for automated provisioning and frequent VM restarts during development.

We will start by generating our custom SSH key pair using the following command:

```bash
ssh-keygen -t rsa -b 4096 -f ~/.ssh/my_vagrant_key
```

Here’s what each part of the command does:
- `ssh-keygen` generates SSH public/private key pairs;
- `-t rsa` specifies the key algorithm RSA public-key cryptography algorithm;
- `-b 4096` defines key length to bits, the bigger the number, the more cryptographic strength of the key;
- `-f ~/.ssh/my_vagrant_key` sets the file name and location for the key pair, this will create both `my_vagrant_key` a private key and `my_vagrant_key.pub` a public key;

>Note: As computing power continues to grow, cryptographic keys that were once considered strong gradually lose their security margin. While 2048-bit RSA keys are still secure today, using 4096-bit keys significantly increases the computational effort required to break the key, providing stronger long-term protection.

Next, we’ll set an environment variable with the absolute path to our custom SSH key. This lets Vagrant reference the key during provisioning, allowing any developer to run the project without modifying the `Vagrantfile`.

To create the environment variable, we recommend you to revisit the [Environment Variables](#environment-variables) topic.

Add this to your file:

```bash
#Custom SSH key
export SSH_KEY_PATH=~/path-to-the-file/my_vagrant_key
```

Make sure the variable is set with the command:

```bash
echo $SSH_KEY_PATH
```

___

As we talked about, during the first `vagrant up`, Vagrant will use the default insecure key to establish the initial SSH connection. Once the VM is running, we can replace this key with our custom key.

To do this, we update the `Vagrantfile` and use the helper script `ssh_setup.rb` to provision the key for each VM individually. The SSH setup cannot be global because:
- Each VM must determine whether it is the first boot and if the insecure key is still present.
- Only after the initial connection can the VM be provisioned with the custom public key and proper permissions.
- Although the provisioning steps are identical for all VMs, placing the logic in a separate script avoids repeating code in the Vagrantfile.

By centralizing the SSH setup logic in `ssh_setup.rb`, we can keep the `Vagrantfile` simple and easy to read. This approach also makes it easy for multiple developers to work with the project and for multiple VMs to share the same setup without duplicating code.

___

##### Vagrantfile

The changes we make to the `Vagrantfile` can be broken down into three sections:

###### Load the SSH helper

We start by importing the helper script `ssh_setup.rb`, which contains the configure_ssh function. This should go right after defining the box:

```bash
Vagrant.configure("2") do |config|
  config.vm.box = "bento/ubuntu-22.04"
  
    # Load the SSH helper
  load "./ssh_setup.rb"
```

___

###### Set the environment variable for the custom key

Next, we tell Vagrant where to find our custom SSH key using an environment variable:

```bash
  # Environment variable for the custom SSH key
  SSH_KEY = ENV["VAGRANT_SSH_KEY"]
  raise "VAGRANT_SSH_KEY is not set" if SSH_KEY.nil? || SSH_KEY.empty?
```

Using an environment variable makes the setup flexible. As we talked, any developer can run the project on their machine without changing the `Vagrantfile`, if the variable is correctly setup.

___

###### Call the helper for each VM

Finally, at the end of each VM’s configuration block, we call the configure_ssh function:

```bash
    # at the end of VM DB configuration
    configure_ssh(db, "db", SSH_KEY)
    # at the end of VM APP configuration
    configure_ssh(app, "app", SSH_KEY)
```

For each VM, we provide the VM itself, its name and the path to the custom SSH key.  
This guarantees that each VM handles its own SSH setup individually.

Our `vagrantfile` should look like this:

```bash
# -*- mode: ruby -*-
# vi: set ft=ruby :

# All Vagrant configuration is done below. The "2" in Vagrant.configure
# configures the configuration version (we support older styles for
# backwards compatibility). Please don't change it unless you know what
# you're doing.

Vagrant.configure("2") do |config|
  # Base box
  config.vm.box = "bento/ubuntu-22.04"

  # Load SSH helper
  load "./ssh_setup.rb"

  # Custom SSH key from env variable
  SSH_KEY = ENV["SSH_KEY_PATH"]
  raise "SSH_KEY_PATH is not set" if SSH_KEY.nil? || SSH_KEY.empty?

  # VM DB
  config.vm.define "db" do |db|
    db.vm.hostname = "database"
    db.vm.network "private_network", ip: "192.168.56.10"

    # VMware resources
    db.vm.provider :vmware_desktop do |vmware|
      vmware.memory = 4096
      vmware.cpus = 2
      vmware.vmx["displayName"] = "DatabaseVM"
    end

    db.vm.network "forwarded_port", guest: 8082, host: 8082, auto_correct: true
    db.vm.synced_folder "./shared", "/shared"
    db.vm.provision "shell", path: "provisioningDB.sh"

    # Setup custom SSH
    configure_ssh(db, "db", SSH_KEY)
  end

  # VM APP
  config.vm.define "app" do |app|
    app.vm.hostname = "webserver"
    app.vm.network "private_network", ip: "192.168.56.11"

    # VMware resources
    app.vm.provider :vmware_desktop do |vmware|
      vmware.memory = 2048
      vmware.cpus = 4
      vmware.vmx["displayName"] = "AppVM"
    end

    app.vm.network "forwarded_port", guest: 8080, host: 8080
    app.vm.provision "shell", path: "provisioningAPP.sh", env: { "TOKEN" => ENV["TOKEN"] }

    # Setup custom SSH
    configure_ssh(app, "app", SSH_KEY)
  end

  # The most common configuration options are documented and commented below.
  # For a complete reference, please see the online documentation at
  # https://docs.vagrantup.com.

  # Every Vagrant development environment requires a box. You can search for
  # boxes at https://vagrantcloud.com/search.
  # config.vm.box = "base"

  # Disable automatic box update checking. If you disable this, then
  # boxes will only be checked for updates when the user runs
  # `vagrant box outdated`. This is not recommended.
  # config.vm.box_check_update = false

  # Create a forwarded port mapping which allows access to a specific port
  # within the machine from a port on the host machine. In the example below,
  # accessing "localhost:8080" will access port 80 on the guest machine.
  # NOTE: This will enable public access to the opened port
  # config.vm.network "forwarded_port", guest: 80, host: 8080

  # Create a forwarded port mapping which allows access to a specific port
  # within the machine from a port on the host machine and only allow access
  # via 127.0.0.1 to disable public access
  # config.vm.network "forwarded_port", guest: 80, host: 8080, host_ip: "127.0.0.1"

  # Create a private network, which allows host-only access to the machine
  # using a specific IP.
  # config.vm.network "private_network", ip: "192.168.33.10"

  # Create a public network, which generally matched to bridged network.
  # Bridged networks make the machine appear as another physical device on
  # your network.
  # config.vm.network "public_network"

  # Share an additional folder to the guest VM. The first argument is
  # the path on the host to the actual folder. The second argument is
  # the path on the guest to mount the folder. And the optional third
  # argument is a set of non-required options.
  # config.vm.synced_folder "../data", "/vagrant_data"

  # Disable the default share of the current code directory. Doing this
  # provides improved isolation between the vagrant box and your host
  # by making sure your Vagrantfile isn't accessible to the vagrant box.
  # If you use this you may want to enable additional shared subfolders as
  # shown above.
  # config.vm.synced_folder ".", "/vagrant", disabled: true

  # Provider-specific configuration so you can fine-tune various
  # backing providers for Vagrant. These expose provider-specific options.
  # Example for VirtualBox:
  #
  # config.vm.provider "virtualbox" do |vb|
  #   # Display the VirtualBox GUI when booting the machine
  #   vb.gui = true
  #
  #   # Customize the amount of memory on the VM:
  #   vb.memory = "1024"
  # end
  #
  # View the documentation for the provider you are using for more
  # information on available options.

  # Enable provisioning with a shell script. Additional provisioners such as
  # Ansible, Chef, Docker, Puppet and Salt are also available. Please see the
  # documentation for more information about their specific syntax and use.
  # config.vm.provision "shell", inline: <<-SHELL
  #   apt-get update
  #   apt-get install -y apache2
  # SHELL
end
```

___

#### ssh_setup.rb script

The `ssh_setup.rb` script contains a single function, configure_ssh.

The `ssh_setup.rb` script will:
1.	Detect if it’s the VM’s first boot.
2.	Configure the VM to use the custom SSH key for future logins.
3.	Set correct permissions and prevent duplicate entries in `authorized_keys`.

Now we will see a section-by-section explanation of how the `ssh_setup.rb` script should be configured.

___

##### Detect first boot vs subsequent boots

This step detects if it’s the VM’s first boot and uses the default key, switching to the custom key on later boots.

```bash
def configure_ssh(vm, vm_name, ssh_key_path)
  # Detect if it's the first or a subsequent boot
  id_file = ".vagrant/machines/#{vm_name}/vmware_desktop/id"

  if !File.exist?(id_file)
    # First boot is allowed to use insecure key
    vm.ssh.insert_key = true
  else
    # Subsequent boots uses custom key
    # Disable Vagrant's default insecure key insertion
    vm.ssh.insert_key = false
    # Paths to the private key
    vm.ssh.private_key_path = [
      vm.ssh.private_key_path = File.expand_path(ssh_key_path)
  end
```

Explanation:
- `id_file` checks if the VM has been booted before by looking for a VMware ID file:
    - If the file does not exist, this is the first boot, so Vagrant allows the use of the default insecure key to connect automatically;
    - If the file exists, it is a subsequent boot, so the VM is configured to use our custom SSH key;
- `vm.ssh.insert_key` controls whether Vagrant should automatically insert a new key.

___

##### Copy the public key to the VM

This step sets up the VM so it will recognize and trust our custom key for all future SSH logins.

```bash
# Copy custom public SSH key to VM
  vm.vm.provision "file",
    source: "#{ssh_key_path}.pub",
    destination: "/home/vagrant/.ssh/custom_vagrant_key.pub"
```

Explanation:
- Copies the public SSH key we created onto the VM;
- The key is placed temporarily as `custom_vagrant_key.pub`;

___

##### Set permissions/ownership

This step ensures our custom public key is installed correctly on the VM, avoids duplicates, and sets proper ownership and permissions for secure SSH access.

```bash
vm.vm.provision "shell", inline: <<-SHELL
  mkdir -p /home/vagrant/.ssh
  grep -qxF "$(cat /home/vagrant/.ssh/custom_vagrant_key.pub)" /home/vagrant/.ssh/authorized_keys || \
      cat /home/vagrant/.ssh/custom_vagrant_key.pub >> /home/vagrant/.ssh/authorized_keys
  chown -R vagrant:vagrant /home/vagrant/.ssh
  chmod 700 /home/vagrant/.ssh
  chmod 600 /home/vagrant/.ssh/authorized_keys
SHELL
```

Explanation:
- `mkdir -p` ensures the `.ssh` directory exists
- `grep -qxF`... checks if the public key is already in `authorized_keys` to avoid adding it twice, if it isn’t there, it appends it to `authorized_keys.
- `chown -R` sets the correct ownership so the vagrant user owns the `.ssh` folder and its contents.
- `chmod` applies secure permissions:
    - 700 for the `.ssh` directory;
    - 600 for `authorized_keys`.

The final `ssh_setup.rb` script should look like this:

```bash
# Configures SSH keys for a Vagrant VM

def configure_ssh(vm, vm_name, ssh_key_path)
  # Detect if it's the first or a subsequent boots
  id_file = ".vagrant/machines/#{vm_name}/vmware_desktop/id"

  if !File.exist?(id_file)
    # First boot is allowed to use insecure key
    vm.ssh.insert_key = true
  else
    # Subsequent boots uses custom key
    # Disable Vagrant's default insecure key insertion
    vm.ssh.insert_key = false
    # Paths to the private key
    vm.ssh.private_key_path = [
      vm.ssh.private_key_path = File.expand_path(ssh_key_path)
  end

  # Copy custom public SSH key to VM
  vm.vm.provision "file",
    source: "#{ssh_key_path}.pub",
    destination: "/home/vagrant/.ssh/custom_vagrant_key.pub"
    
  # Set permissions/ownership
  vm.vm.provision "shell", inline: <<-SHELL
    mkdir -p /home/vagrant/.ssh
    grep -qxF "$(cat /home/vagrant/.ssh/custom_vagrant_key.pub)" /home/vagrant/.ssh/authorized_keys || \
      cat /home/vagrant/.ssh/custom_vagrant_key.pub >> /home/vagrant/.ssh/authorized_keys
    chown -R vagrant:vagrant /home/vagrant/.ssh
    chmod 700 /home/vagrant/.ssh
    chmod 600 /home/vagrant/.ssh/authorized_keys
  SHELL
end
```

Summary of what the script does
- Uses the insecure key for the first connection and switches to the custom key for all later boots.
- Copies the public key to the VM for authentication.
- Sets ownership and permissions to prevent unauthorized access.

This structure allows reusable SSH configuration for multiple VMs while keeping the Vagrantfile clean.

Finally, let's make the file executable:

```
chmod +x ssh_setup.rb

```

or add this to the first line of the file:

```
#!/usr/bin/env ruby
```

___

Once the SSH setup is in place, the next step is to verify that everything works as expected.

If your VMs are already running, apply the new SSH configuration and provisioning steps with:

```
vagrant reload --provision
```

This command restarts the virtual machine and re-runs all provisioners, including the SSH setup.

If the VMs are not yet created, or if we want to ensure a clean first and second boot sequence, we should run:

```
vagrant up
# after the VM is up and running
vagrant halt
vagrant up
```

This process is important because we are testing the second boot not the first.

If there is an issue with the SSH configuration, Vagrant will usually fail while trying to connect to the VM. A typical error looks like this:

```bash
vagrant reload --provision
==> db: Attempting graceful shutdown of VM...
    db: Guest communication could not be established! This is usually because
    db: SSH is not running, the authentication information was changed,
    db: or some other networking issue. Vagrant will force halt, if
    db: capable.
==> db: Stopping the VMware VM...
==> db: Checking if box 'bento/ubuntu-22.04' version '202510.26.0' is up to date...
==> db: Verifying vmnet devices are healthy...
==> db: Preparing network adapters...
==> db: Starting the VMware VM...
==> db: Waiting for the VM to receive an address...
==> db: Forwarding ports...
    db: -- 8082 => 8082
    db: -- 22 => 2222
==> db: Waiting for machine to boot. This may take a few minutes...
    db: SSH address: 127.0.0.1:2222
    db: SSH username: vagrant
    db: SSH auth method: private key
    db: Warning: Authentication failure. Retrying...
    db: Warning: Authentication failure. Retrying...
    db: Warning: Authentication failure. Retrying...
    ...
```

If you see this error, it means that the VM started successfully, but Vagrant was unable to authenticate over SSH. In this case, you should verify that your SSH keys and configuration files are correct.

If the VM starts successfully, we can manually confirm that the custom SSH key is working by connecting directly to it:

```
ssh -i ~/.ssh/my_vagrant_key -p <port> vagrant@<machine_ip>
```

Explanation:
- `ssh` starts an SSH client connection;
- `-i ~/.ssh/my_vagrant_key` tells SSH which private key to use for authentication;
- `-p <port>` specifies the SSH port on the host machine;
- `vagrant` is the username on the VM;
- `<machine_ip>` is the IP address of the virtual machine.

If your files are correctly configured, the output should look similar to the following:

```bash
ssh -i ~/.ssh/my_vagrant_key vagrant@192.168.56.10
Welcome to Ubuntu 22.04.5 LTS (GNU/Linux 5.15.0-160-generic aarch64)

 * Documentation:  https://help.ubuntu.com
 * Management:     https://landscape.canonical.com
 * Support:        https://ubuntu.com/pro

 System information as of Wed Dec 24 05:43:01 AM UTC 2025

  System load:  0.28               Processes:             235
  Usage of /:   22.3% of 29.82GB   Users logged in:       0
  Memory usage: 7%                 IPv4 address for eth0: 172.16.55.156
  Swap usage:   0%


This system is built by the Bento project by Chef Software
More information can be found at https://github.com/chef/bento

Use of this system is acceptance of the OS vendor EULA and License Agreements.
Last login: Wed Dec 23 20:32:20 2025 from 192.168.56.1
```

If the connection succeeds without asking for a password, the custom SSH key is correctly configured.

If you were able to connect, congratulations!  
You have successfully set up secure, key-based access to the virtual machine, improving both security and control over who can access it.

___

#### Summary of part 2 of CA3 - Vagrant with two VMs

With this Vagrant project tutorial we:
- Orchestrated a multi-VM environment simulating real-world application and database separation;
- Implemented health checks to ensure services (e.g., database) are fully operational before dependent VMs start;
- Defined multiple VMs in a single Vagrantfile with unique hostnames and static IPs;
- Configured private networking to enable reliable inter-VM communication;
- Set up port forwarding to expose services from each VM to the host machine;
- Allocated CPU, memory, and storage resources individually for each VM;
- Automated provisioning of software and applications via shell scripts;
- Created separate provisioning scripts for application and database VMs;
- Integrated monitoring and persistence for services (H2 web console, shared folders);
- Secured remote access using SSH, including custom key generation and management.

<hr style="height:2px; background-color:navajowhite;">

# Chapter 2 - An overview of alternative virtualization tools

In Chapter 1, we explored what a virtualization tool is and how it can simplify creating and managing development environments by using Vagrant as a case study.

Now, it’s time to look at other popular virtualization tools and see how they compare to Vagrant in terms of:
- their VM creation and management features;
- how they allow customization, automation, and orchestration;
- how these alternative tools could be used to achieve similar development workflows and project goals as those presented with Vagrant.

This chapter will provide a broader view of the options available, highlighting the trade-offs and strengths of each tool.

___

## Alternative virtualization tools compared to Vagrant

The success and simplicity of Vagrant sparked the development of alternative virtualization tools, as developers sought solutions tailored to different needs.

These alternative virtualization tools can be grouped into a few types, each with different strengths:
- **Developer-focused VM tools**, like Multipass or Lume, prioritize speed and simplicity, letting developers quickly create isolated VMs with minimal setup;
- **Desktop hypervisors**, such as VMware Workstation or VirtualBox, provide full virtualization and fine control over hardware, ideal for testing or personal development;
- **Infrastructure-oriented tools**, like Terraform, enable automated, reproducible creation and orchestration of multiple VMs, locally or in the cloud;
- **Enterprise or lab-scale platforms**, such as Proxmox VE or oVirt, manage clusters of VMs with advanced networking, orchestration, and backup features.

Each type balances control, automation, and simplicity, giving developers flexibility depending on workflow, project scale, and customization needs.

___

### Multipass

Multipass is a command-line tool from Canonical for quickly creating and managing full Linux virtual machines on Windows, macOS, and Linux. It provides real, isolated VMs with CPU, memory, and disk allocation, basic networking, snapshots, and cloud-init provisioning, aiming for ready-to-use Linux environments with minimal setup.

Compared to Vagrant, Multipass is simpler and more direct. Vagrant uses a declarative Vagrantfile, supports multiple hypervisors, advanced provisioning, and multi-VM setups, while Multipass launches VMs procedurally for faster use, making it less suited for complex environments with many machines.
Multipass and Vagrant differ mainly in system support, configuration, and how virtual machines are managed:
- Multipass is Linux-only and mainly uses Ubuntu images, resulting in a largely predefined environment. Vagrant supports more operating systems and greater flexibility;
- System configuration is more flexible in Vagrant thanks to provisioning scripts, while Multipass keeps setup lightweight through cloud-init or manual configuration;
- Managing multiple interconnected virtual machines is a core strength of Vagrant, Multipass is better suited for single VMs or small-scale setups;
- Vagrant hides much of the underlying virtualization complexity, whereas Multipass offers a more direct and transparent VM workflow.

Both tools rely on full virtualization with isolated virtual machines. Multipass sacrifices some of Vagrant’s flexibility and orchestration in favor of speed and simplicity, making it a practical choice for quickly working with Linux VMs.

___

### Terraform (with VM providers)

Terraform is an open-source infrastructure-as-code tool that lets users define and manage virtual machines declaratively. Instead of creating VMs manually, we describe the desired state in configuration files, and Terraform automatically creates or updates them.

A crucial point is that Terraform requires a provider, which determines how VMs are created and managed. For example:
- a local provider like libvirt (KVM) creates full virtual machines on your own computer, similar to Vagrant or Lume.
- a cloud provider like AWS launches EC2 instances, which are virtual servers in the cloud. These instances run entirely on AWS hardware, can scale up or down as needed, and allow you to work with cloud-based environments instead of local machines. The choice of provider shapes the workflow, features, and setup.

As an alternative to Vagrant, Terraform focuses on automation, reproducibility, and scalability, rather than rapid local VM creation, allows full declarative control and orchestration of multiple VMs, networks, and storage, either locally or in the cloud.

Both tools use full virtualization with isolated VMs. Terraform offers full control but requires explicit setup, with stronger multi-VM orchestration. Its flexibility depends on the provider: local providers behave like Vagrant, while cloud providers enable scalable environments. Terraform is ideal for automated, reproducible, and cloud-ready VM workflows, though it involves more setup and learning.

___

### Lume CTL

Lume is a lightweight, command-line interface (CLI) virtualization tool that offers a more direct way to work with full virtual machines, instead of relying on a single, high-level virtualization framework. It relies on the host system’s native virtualization capabilities and provides direct control over the VM lifecycle.

The main difference between Lume and Vagrant is how much abstraction it provides. Vagrant is designed to hide most of the complexity of virtualization. Using a declarative `Vagrantfile` and preconfigured boxes, it creates virtual machines that are immediately ready to use, which makes it very convenient for fast and reproducible development environments.

Lume, in contrast, treats virtual machines as real, independent systems, similar to creating a VM manually in a hypervisor. Users define CPU, memory, disk, and may handle the initial OS setup. This requires more involvement but gives greater transparency and control, ideal for learning, testing, or precise system configuration.

This setup isn’t always required, as Lume supports pre-made VM images, letting users create machines quickly without manually installing an OS. This enables a workflow similar to Vagrant’s ready-to-run model while retaining Lume’s transparent virtualization approach.

From a virtualization perspective, both tools use full virtualization with isolated VMs. Vagrant offers broader platform support and stronger orchestration, while Lume emphasizes simplicity, speed, and tight host integration, making it a practical alternative for workflows that value direct control and clarity.

___

### VMware Workstation

VMware Workstation lets you create and run multiple full virtual machines on a single computer, supporting a wide range of operating systems, snapshots, cloning, advanced networking, and precise resource allocation (CPU, memory, disk). It offers both a user-friendly GUI and command-line tools for more advanced automation. 

Unlike Vagrant, which automates VM creation through declarative files, VMware Workstation gives direct, hands-on control over each VM, providing flexibility, visibility, and the ability to fine-tune every aspect of the virtual environment, at the cost of more setup.

It differs from Vagrant in several ways: it supports multiple OSes and detailed resource management, multi-VM orchestration is mostly manual, and it exposes the full virtualization layer instead of abstracting it. 

Both rely on full virtualization, but VMware Workstation trades Vagrant’s simplicity for advanced features, control, and flexibility, making it ideal for desktop, lab, or development environments where precise configuration is needed.

___

### oVirt

oVirt is an open-source platform built on KVM that manages clusters of full virtual machines. It provides a centralized interface for creating, configuring, and managing VMs, with features like high availability, live migration, snapshots, and storage/network management.

Unlike Vagrant, which focuses on quickly spinning up local VMs, oVirt is designed for large-scale orchestration. Setting it up involves deploying a management server and configuring compute nodes, storage, and networks. While this requires more effort, it gives developers and administrators complete control and visibility over the environment.

oVirt and Vagrant differ mainly in scale, configuration, and workflow:
- oVirt manages clusters of VMs, while Vagrant is best suited for single or small numbers of local VMs;
- Enterprise features like live migration and high availability are available in oVirt, whereas Vagrant hides much of the underlying virtualization for simplicity;
- VM customization is more detailed in oVirt, while Vagrant relies on preconfigured boxes and provisioning scripts;
- Vagrant abstracts the virtualization layer, but oVirt provides full transparency and control.

___

### Proxmox VE

Proxmox VE is an open-source platform for managing clusters of virtual machines, built on KVM. It offers a web-based interface, advanced networking, storage management, snapshots, live migration, and high availability, making it suitable for lab, development, or enterprise environments.

Compared to Vagrant, Proxmox VE focuses on cluster management and large-scale orchestration rather than quick local VM creation. It provides detailed resource allocation, advanced features, and full control over multiple VMs, while Vagrant is simpler, using preconfigured boxes and automated provisioning for single or small-scale setups.

Both rely on full virtualization, but Proxmox VE trades Vagrant’s simplicity for scalability, orchestration, and enterprise-grade features, making it ideal for managing multiple VMs efficiently.

___

## Situations where virtualization tools might be used

| Tool                   | Type                               | Scope         | Automation Level       | Multi-VM Support | VM Setup Style                                | Best Use Case                                             |
|------------------------|------------------------------------|---------------|------------------------|------------------|-----------------------------------------------|-----------------------------------------------------------|
| **Vagrant**            | Developer VM tool                  | Local         | High, declarative      | Strong, built-in | Preconfigured boxes with provisioning scripts | Reproducible local development and multi-VM environments  |
| **Lume**               | Developer VM tool                  | Local         | Medium                 | Limited, manual  | Manual VM creation or pre-made images         | Learning virtualization, testing, fine-grained VM control |
| **Multipass**          | Developer VM tool                  | Local         | Low–Medium             | Limited          | Prebuilt Linux (Ubuntu) images                | Quickly launching simple Linux VMs                        |
| **Terraform**          | Infrastructure automation          | Local / Cloud | Very High, declarative | Very strong      | Provider-based VM definitions                 | Automated, reproducible, and scalable VM infrastructures  |
| **VMware Workstation** | Desktop hypervisor                 | Local         | Low                    | Manual           | Fully manual VM configuration                 | OS testing, labs, and detailed VM experimentation         |
| **oVirt**              | Enterprise virtualization platform | VM clusters   | High                   | Very strong      | Centralized cluster orchestration             | Enterprise or academic lab VM management                  |
| **Proxmox VE**         | Enterprise virtualization platform | VM clusters   | High                   | Very strong      | Web-based VM and cluster orchestration        | Managing clustered VMs in labs or data centers            |

___

## Design of solutions with alternative virtualization tools

This section explores three types of virtualization tools, focusing on how they create, configure, and manage VMs for the class assignment. We will highlight the implementation steps and note any simplifications or limitations:

### Multipass

- Part 1
  - Initialization: VMs are created via multipass launch using the CLI;
  - Provisioning & dependencies: Scripts are required to install Java, Git, and H2, as Multipass does not support declarative package installation.
  - Host–VM interaction & persistence: Port forwarding and folder mounts (--mount) provide connectivity and persistence;
  - Repository & build: Scripts clone the project repository and compile/run the Spring Boot application.

- Part 2
  - VM setup & orchestration: Dependencies between DB and app VMs are enforced manually via scripts;
  - DB & app provisioning: Scripts install H2 and other dependencies, clone the repository, and start services in order;
  - SSH configuration: Multipass provides a default key, custom keys must be transferred manually.

Using Multipass, almost all provisioning and orchestration requires scripts, and persistence is limited to mounted host folders.

___

### Terraform + provider

- Part 1
  - Initialization: `terraform init` sets up providers and prepares the environment;
  - Provisioning & dependencies: Remote exec scripts install Java, Git, and H2 only if the VM image does not already include them;
  - Host–VM interaction: Networking and port forwarding are defined in Terraform, folder syncing is optional and is skipped here;
  - Build & execution: Scripts compile and run the Spring Boot app, since Terraform does not manage runtime processes.
  
- Part 2
  - VM setup & orchestration: App and DB VMs are defined with `depends_on`, simple health checks makes sure the app waits for the DB;
  - Provisioning: Scripts handle missing dependencies, clone the repository, and start services, only if not already preconfigured;
  - SSH configuration: Custom SSH keys are applied via Terraform resources and a small helper script.

With Terraform, persistent storage is optional if the VM image provides it, folder sync is skipped, and repository cloning is integrated into provisioning.

___

### oVirt

- Part 1
  - Initialization: VMs are created from templates using the CLI or REST API;
  - Provisioning & dependencies: `Cloud-init` can install packages automatically, scripts are only needed for more complex tasks;
  - Host–VM interaction & persistence: Bridged networking provides connectivity, persistent disks handle storage, and folder sharing can be added via NFS or SMB if needed;
  - Repository & build: `Cloud-init` or SSH scripts can clone the project and build/run the Spring Boot app.
  
- Part 2
  - VM setup & orchestration: CLI commands control VM startup order and dependencies, no extra scripts are needed;
  - DB & app provisioning: `Cloud-init` handles installing and starting H2, dependencies, and the application, optional scripts can handle non-standard tasks;
  - SSH configuration: Keys are injected at VM creation, updates afterward must be manual.

Using oVirt, persistent storage comes with templates, folder sync is optional, and repository cloning can be integrated into provisioning, simplifying the workflow.

___

This section gave us a clear overview of how different virtualization tools can handle the creation, configuration, and management of virtual machines for our class assignment.

In the next chapter, we will focus on one of these tools and apply it.

___

# Chapter 3 - Multipass

Let’s now explore our alternative solution! For this class assignment, we opted for Canonical's Multipass as our alternative virtual machine manager.

We will be using Multipass to achieve the objectives proposed in both parts of this assignment, highlighting any limitation we might encounter along the way.

## What is Multipass?

Multipass is a lightweight VM manager designed to launch and manage Linux Ubuntu instances with minimal configuration. Unlike traditional VM managers, Multipass comes bundled with a lightweight hypervisor driver (e.g., HyperKit on macOS, Hyper-V on Windows, or KVM on Linux), so we don’t need to install a separate hypervisor manually.

The main goal of Multipass is to provide **quick, isolated, and reproducible Linux environments** for development and testing. We can launch an Ubuntu VM with a single command, manage its lifecycle, and run scripts inside it, all without worrying about low-level VM configurations.

It is particularly useful for testing software in a clean Ubuntu environment or for running Linux-only applications on macOS or Windows.

---

### Quick Comparison: Vagrant vs Multipass

| Feature       | Vagrant                                                        | Multipass                                                                     |
|---------------|----------------------------------------------------------------|-------------------------------------------------------------------------------|
| Primary focus | Multi-VM environments, reproducible setups, provisioning       | Quick Ubuntu VMs for development/testing                                      |
| Configuration | Vagrantfile (IaC)                                              | Command-line options / YAML (limited IaC)                                     |
| Hypervisor    | External provider required (VirtualBox, VMware, Hyper-V, etc.) | Built-in lightweight hypervisor (HyperKit, Hyper-V, KVM)                      |
| OS support    | Any OS supported by box                                        | Ubuntu only                                                                   |
| Provisioning  | Extensive: shell, Ansible, Puppet, Chef, Docker, etc.          | Limited: shell scripts only                                                   |
| Ease of use   | Medium (more setup)                                            | Very easy (launch with a single command)                                      |
| Best for      | Complex multi-VM environments                                  | Quick, isolated Ubuntu instances; multiple VMs possible but less feature-rich |

___

## How does Multipass work?

Similarly to Vagrant, the main role of Multipass is orchestration (in this case for lightweight Ubuntu VMs). It creates, configures and manages virtual machines according to our specifications, while relying on its internal hypervisor to actually run the VMs.

The flow of things would be similar to this:

```
Multipass -> Built-in Hypervisor -> Virtual Machine
```

However, there are several differences compared to Vagrant:

- Multipass does **not** have an equivalent to `vagrant init` that generates a prefilled configuration file with helpful comments.
- In Multipass, we need to manually create and write our configuration files (e.g., YAML for cloud-init) and provisioning scripts, and explicitly run commands to create or manage VMs.
- Orchestration can be done using shell scripts that execute Multipass commands (`launch`, `exec`, `mount`, etc.). We can also use a cloud-init YAML file for provisioning (installing dependencies, cloning repositories, and starting applications). Even within the YAML file, shell scripting is often needed for custom setup tasks.

As you can see, Multipass is slightly convoluted than Vagrant. However, it still allows us to fully configure VMs to our needs and automate most aspects of the development environment.

___

### YAML configuration file

Multipass also supports cloud-init YAML provisioning, allowing us to declare VM setup steps in a declarative way, which can include installing packages, running scripts, and configuring users automatically when the VM boots.

___

#### YAML

YAML (short for YAML Ain’t Markup Language) is a human-readable data serialization format. It’s widely used for configuration files because it’s simpler and cleaner than JSON or XML.

YAML supports indentation to represent hierarchy (much like Python), lists, dictionaries (key-value pairs), strings, numbers and booleans.

A quick example:

```YAML
name: vm
image: ubuntu:22.04
cpus: 2
memory: 4G
mounts:
  - ./shared:/shared
```

___

#### How is it used in Multipass

Multipass can use YAML cloud-init files to automate VM configuration at launch. A cloud-init file is a configuration file used to automatically initialize and configure cloud instances or virtual machines when they first boot, and Multipass supports it. This will roughly play the same role as Vagrant's provisioning scripts.

With a .yaml file we can declare a lot of different configurations for our VM.

We can install packages:

```YAML
packages:
  - git
  - openjdk-17-jdk
```

Run scripts at first boot:

```YAML
runcmd:
  - echo "Hello from Multipass VM"
  - mkdir -p /shared
```

Set environment variables:

```YAML
write_files:
  - path: /etc/profile.d/myenv.sh
    content: |
      export TOKEN=your_token_here
```

And even set up users:

```YAML
users:
  - name: ubuntu
    sudo: ['ALL=(ALL) NOPASSWD:ALL']
    groups: sudo
    shell: /bin/bash
```

After our YAML file is configured, we can provide it to the cloud-init when launching a Multipass vm:

```bash
multipass launch -n vm --cloud-init cloud-config.yaml
```

Multipass reads the YAML and applies all instructions during the first boot of the VM. This is similar to how Vagrant uses provisioning scripts!

The main difference is that Multipass has a more declarative approach. The emphasis is on what we want, not how to do it step by step. Vagrant, on the other hand, executes the provisioning scripts step-by-step, where the order of appearance of the scripts in the Vagrantfile matter.

## Main Multipass Commands

Now that we roughly know Multipass, let's check what it can do!

Multipass includes commands for different types of VM management tasks:

___

#### Environment lifecycle

These commands are handy to create, manage, and destroy VMs:

- `multipass launch <image> --name <instance>`  
  Creates and starts a VM with the given image and name.

- `multipass stop <instance>`  
  Powers off the VM gracefully.

- `multipass restart <instance>`  
  Restarts the VM.

- `multipass delete <instance>`  
  Deletes the VM but keeps the image cached.

- `multipass purge`  
  Deletes all stopped VMs permanently.

---

#### Access and interaction

These commands give us easy access to the VM:

- `multipass shell <instance>`  
  SSH into the VM with no credentials needed.

- `multipass exec <instance> -- <command>`  
  Run a command inside the VM directly.

- `multipass info <instance>`  
  Shows configuration and status information of the VM.

---

#### Resource management

These commands let us control the VM’s allocated hardware:

- `--cpus <n>`  
  Number of CPU cores assigned to the VM.

- `--mem <size>`  
  RAM assigned to the VM (e.g., 4G).

- `--disk <size>`  
  Disk size for the VM (e.g., 20G).

These options are usually specified at launch, for example:

    `multipass launch ubuntu:22.04 --name vm --cpus 4 --mem 4G --disk 20G`

---

#### Image management

To manage VM images:

- `multipass list` (or `multipass ls`)  
  Lists all instances and their status.

- `multipass find`  
  Lists available cloud images.

- `multipass delete <instance>` and `multipass purge`  
  Removes instances and frees resources.

---

#### Version and help

To check Multipass itself:

- `multipass version`  
  Shows installed Multipass version.

- `multipass help`  
  Shows general help and available commands.

## Installing and setting up Multipass

On macOS, the simplest way to install Multipass is by using Homebrew:

```bash
brew install --cask multipass
```

After installation, confirm that Multipass is working by running:

```bash
multipass version
```

```
multipass   1.16.1+mac
multipassd  1.16.1+mac
```

This shows that we have both the command line client (multipass) and the background daemon (multipassd) that handles the actual VM lifecycle (starts, stops, manages the hypervisor, etc).

Success! Multipass comes with a lightweight hypervisor built in (HyperKit on macOS), so there’s no need to install an extra provider. We are ready to start creating VMs!

___

## A typical Multipass project layout

A typical Multipass project layout is even simpler than Vagrant. The core requirement is, usually, a **cloud-init YAML file** that defines how the VM should be configured.

We can also have additional shell scripts for provisioning or VM lifecycle management, and a folder on the host to share with the VM if needed. A simple project layout might look like this:

```bash
my-multipass-project/
│
├── cloud-init.yaml                          # Main VM configuration and provisioning
├── up.sh                                    # Optional additional shell script (to start the VM and perform health checks for ex)
├── additionalScript2.sh                     # Optional additional shell script
├── shared                                   # Optional shared folder between VM and host
```

Multipass will take care of creating the VM, applying the cloud-init configuration, and mounting the shared folders. 

This allows, like Vagrant, for a simple and elegant IaC process. It provides us with fully configured VMs with minimal effort.

___

## Using Multipass to set up a virtualized development environment in one VM

Now that we have a basic understanding of Multipass and how it can be used to orchestrate virtual machine setups, let's put that knowledge into practice with a simple example.

For this case study, the alternative part of this assignment will be developed in two parts, and both should be developed **using branches** in Git. For a more comprehensive Git explanation, please refer back to Class Assignment 1.

___

### Initial setup

We don't require any initial setup, as everything we need will be automated from shell scripts and a .yaml configuration file.

___

### Analysis of the Problem

For this assignment, the task is to practice the use of **Multipass** by recreating the projects developed in CA2 inside a virtualized environment, ensuring that the entire setup is automated and reproducible. We will need to:

- Create and configure a virtual machine using Multipass;
- Automate the installation of required development tools inside the VM using cloud-init or shell scripts;
- Clone, build, and execute the previous assignment’s projects inside the VM using Git;
- Enable interaction with the applications from the host machine through proper network configuration;
- Automate provisioning steps using environment variables to control execution;
- Configure the H2 database to persist data across VM restarts by using a synced folder (`multipass mount`) and updating the `application.properties` file to point to the mounted directory.

This approach applies IaC principles to ensure a consistent, repeatable, and portable development environment using Multipass.

___

### Design of the Solution

To address the requirements of this assignment, the solution is organized around the creation of a Multipass-based development environment capable of building and running the projects developed in CA2 inside one virtual machine.

> At this point we will assume that every new part of this class assignment will be managed in Git with its own branch, and we won't cover extended information about Git management.

Before automating the environment, it is important to understand how the applications behave in a non-virtualized setup. On the previous assignment we identified their runtime requirements, exposed ports, and any dependencies needed for proper execution.

For ease of implementation, we decided to divide the development of this assignment into several steps. We used GitHub's issues tool to create tasks and allocate them between the collaborators.

For this section of the assignment, the issues will include:

1. Using Multipass to set up a virtualized development environment in one VM:

    1. Multipass initialization:
        1. Launch a new instance with a base Ubuntu image: `multipass launch 22.04 --name vm`.
        2. Configure networking by using the instance’s IP for host access.
        3. Mount synced folders between the host and the VM: `multipass mount ./project vm:/home/ubuntu/project`.

    2. Provisioning and dependency installation:
        1. Implement a provisioning shell script to automatically install all required tools (Git, JDK).
        2. Execute the provisioning script inside the VM by using the .yaml file.
        3. Ensure provisioning is **idempotent** so it can be safely rerun on the same VM.

    3. Host–VM interaction:
        1. Expose the necessary network configurations to access the Chat and Spring applications from the host machine (via the VM’s IP or forwarded ports).

    4. Database persistence:
        1. Configure the H2 database (of our Spring Boot app) to store data on disk instead of in memory.
        2. Use a mounted folder between the host and the VM to ensure data persistence across restarts.
        3. Create or modify the `application.properties` file to define the correct database connection URL pointing to the mounted folder.

    5. Repository management inside the VM:
        1. Automate the cloning of our group's repository during provisioning.
        2. Use environment variables (`TOKEN`) to control whether cloning should occur and to guarantee privacy.

    6. Build and execution of applications:
        1. Build and execute the Spring Boot app inside the VM and access it from the host’s browser.
        2. Run the chat server inside the VM and execute chat clients on the host machine.
        3. Identify and document any limitations caused by the lack of a GUI in the VM.

Most of the configuration effort is concentrated in the provisioning script, the .yaml script and the Multipass VM criation script setup, which together define the virtual environment, installed tools, application lifecycle, and data persistence strategy. This design ensures a repeatable and automated setup aligned with Infrastructure as Code (IaC) best practices.

At the end of this part of the assignment, the goal is to launch the VM from a single script and have everything set up, with our applications running and ready to be interacted with.

As always… time to implement!

___

### Implementation

#### Step 1: _Multipass initialization_

For this assignment we start from a totally blank slate. At this point, we created a folder in our project with exactly nothing inside.

As we have seen in the [How does Multipass work?](#how-does-multipass-work) section, there is no direct equivalent to a `vagrant init` command that will automatically generate our _orchestration_ file.

So, we will need to roll up our sleeves and start a bash script from scratch! We decided to name ours `up.sh`, and this will be the equivalent to our `vagrant up` command in the sense that it will start the VM and take care of the provisioning, health checks and environment variables management.

So, let's start our script by naming and defining the characteristics of the virtual machine that we want. Don't forget that we don't need to set up a provider as Multipass already takes care of that natively:

```bash
#!/usr/bin/env bash
set -e

# Define VM's properties
VM_NAME=vm
CPUS=4
MEM=4G
DISK=20G

# Delete VM if it exists (to allow re-provisioning)
if multipass list | grep -q "^$VM_NAME"; then
  echo "Deleting $VM_NAME virtual machine"
  multipass delete "$VM_NAME" --purge
fi

# Create VM
echo "Creating VM"
multipass launch 22.04 \
  --name "$VM_NAME" \
  --cpus "$CPUS" \
  --memory "$MEM" \
  --disk "$DISK"
```

So, with this part of the script we create a new Ubuntu 22.04 virtual machine named "vm", with 4 cpus, 4Gb of RAM and 20Gb of disk. 

Also, we have a conditional check at the beginning that, if the VM already exists, it will delete it in order to create a new one. We implemented this check because Multipass does **not** allow for reprovisioning the same way that Vagrant does (`vagrant provision` or `vagrant reload --provision`), and the only time that Multipass reads the yaml provisioning file is at the moment of the vm creation. So, if we need to reprovision our Multipass virtual machines, the only viable way is to delete the current VMs and create new ones.

Great, let's move on to...

___

#### Step 2: _Host-VM interaction_

Alright, in Vagrant fashion this is where we would configure port forwarding between our VM and the host but... uh-oh! We cannot do that natively on Multipass!

Unfortunately, Multipass does not provide user-configurable port forwarding. Instead, services running inside a VM are accessed directly via the VM’s IP address. Multipass manages its own virtual network (NAT on macOS and Windows, and typically a bridge on Linux) and dynamically assigns a private IP address to each instance. Since the VM is already reachable from the host through this private IP, explicit port forwarding is not required in most use cases.

So, no problem! Let's just work around this and do a check of the VM's network setting to inform us which IP to access. If we run the command `multipass info` we will get a lot of useful information about our vm. The result will be similar to this:

```
Name:           vm
State:          Running
Snapshots:      0
IPv4:           192.168.65.21
Release:        Ubuntu 22.04.5 LTS
Image hash:     f789a5f20ecf (Ubuntu 22.04 LTS)
CPU(s):         4
Load:           0.10 0.13 0.16
Disk usage:     2.8GiB out of 19.3GiB
Memory usage:   1.6GiB out of 3.8GiB
Mounts:         /Users/vitorbarros/shared => /shared
                    UID map: 501:default
                    GID map: 20:default
```

As we can see, we have the info about our IPv4. So we can extract this info by using a `awk` command to determine our IP in our script. We also decided to include a VM health checks, to verify if the VM is already running. This will ensure that we can extract the IP from the vm. This part of the script will look like so:

```bash
# Wait for the VM to report Running
echo "Waiting for VM to be running..."
until [ "$(multipass info "$VM_NAME" | awk '/State/ {print $2}')" = "Running" ]; do
    sleep 1
done

VM_IP=$(multipass info "$VM_NAME" | awk '/IPv4/ {print $2}')
```

Great! We have the IP of our VM and we also know the ports that our services are running (8080 and 59001).

___

#### Step 3: _Database persistence_

Let's now move to the database persistence! 

In the part 1 of this assignment we already [configured the H2 database behaviour for database disk storage](#configuring-the-h2-database-behaviour-for-database-disk-storage), so we can move directly the creation and mounting of a shared folder between the host and the VM.

___

##### Setting up a shared folder between host and VM

Since we are scripting "from scratch", we actually have a little bit more control now than in the Vagrantfile, since we are not hostages of the provider's limitations.

What we mean by this, is that we can actually just program the creation of a folder direct on the script, instead of needing to manually create one to guarantee that the Vagrantfile will work when performing a `vagrant up command`.

Afterwards, we need to declare in the `multipass launch` command, the mounting of the shared folder by using the `--mount <host shared dir>:<vm shared dir>` flag. Our script, at this point, will look like this:

```bash
#!/usr/bin/env bash
set -e

# Define VM's properties
VM_NAME=vm
CPUS=4
MEM=4G
DISK=20G

# Delete VM if it exists (to allow re-provisioning)
if multipass list | grep -q "^$VM_NAME"; then
  echo "Deleting $VM_NAME virtual machine"
  multipass delete "$VM_NAME" --purge
fi

# Define host and guest shared directories
HOST_SHARED_DIR="$HOME/shared"
VM_SHARED_DIR="/shared"

# Ensure shared folder exists
mkdir -p "$HOST_SHARED_DIR"

# Create VM
echo "Creating VM"
multipass launch 22.04 \
  --name "$VM_NAME" \
  --cpus "$CPUS" \
  --memory "$MEM" \
  --disk "$DISK" \
  --mount "$HOST_SHARED_DIR:$VM_SHARED_DIR"

VM_IP=$(multipass info "$VM_NAME" | awk '/IPv4/ {print $2}')
```

We decided to create and define the host's shared directory in $HOME/shared, since it will be a more universal directory, at least for unix-based OS users. But of course, if the user wants to configure this part of the script to define and mount his/her shared folder elsewhere, the user is absolutely free to do so.

___

#### Step 4: _Provisioning and dependency installation_

So far, we have defined the hardware characteristics of the VM, took precautions regarding its network configuration and defined a shared folder between the host and the VM. But, we still need to provide the VM with the dependencies we need to run our applications.

This is where the YAML file comes in handy, as it allows us to run the provisioning to the VM in a simpler way.

So, first things first, let's create a yaml file in our working directory (the same one with the up.sh script):

```bash
touch could-init.yaml
```

And then, let's declare some package installation for the VM inside it:

```yaml
#cloud-config

package_update: true
package_upgrade: true

packages:
  - git
  - openjdk-17-jdk
```

This will tell the VM to install git and JDK 17.

And now, we just need to provide the VM with this yaml file, so it knows what to do when it's being created. For that in the `multipass launch` command, we need to add a `-cloud-init` flag that points to our yaml configuration file. This part of the script will look like so:

```bash
# Create VM
echo "Creating VM"
multipass launch 22.04 \
  --name "$VM_NAME" \
  --cpus "$CPUS" \
  --memory "$MEM" \
  --disk "$DISK" \
  --cloud-init cloud-init.yaml \
  --mount "$HOST_SHARED_DIR:$VM_SHARED_DIR"
```

Great! This will ensure proper package installation at the time of the creation of the VM!

___

#### Step 5: _Repository management inside the VM_

Now, lets proceed to care of inserting our application's code inside our new virtual machine.

Since we have been working on all our assignments on a single GitHub repository, the best way to insert our code is by cloning our repo into the virtual machine.

___

##### Adding repository management to the yaml config file

Like the first part of this assignment, we will need to manage environment variables to guarantee security and privacy.

However, unlike Vagrant, where we could just parse the environment variables to our script, in Multipass, and by using yaml files, we will need to do this operation slightly differently.

So, in this part of the assignment it will make more sense to take care of the provisioning script first and then the environment variables. It will all make sense in the end, please bear with us!

So, to use yaml and run a provisioning script inside the VM, we need to create a provisioning script **inside** the VM and then run it from there! It seems a bit complicated, but in reality it's simple. So, in our yaml file we need something like this:

```yaml
write_files:
  - path: /usr/local/bin/provision.sh
    permissions: '0755'
    owner: ubuntu:ubuntu
    content: |
      #!/usr/bin/env bash
      set -e

      LOG=/home/ubuntu/provision.log
      exec > >(tee -a $LOG) 2>&1

      echo "=== Provisioning started ==="

      if [ -z "$TOKEN" ]; then
        echo "ERROR: TOKEN environment variable is not set"
        exit 1
      fi

      export GRADLE_USER_HOME=/home/ubuntu/.gradle

      REPO_DIR="devops2526-1251995-1252009"
      REPO="https://x-access-token:${TOKEN}@github.com/devops2526-1251995-1252009/devops2526-1251995-1252009.git"

      cd /home/ubuntu

      if [ -d "$REPO_DIR/.git" ]; then
        echo "Repo exists! → pulling"
        cd "$REPO_DIR"
        git pull
      else
        echo "Repo missing! → cloning"
        git clone "$REPO"
        cd "$REPO_DIR"
      fi

      cd CA2/CA2-part2
      git switch CA3-part1

```

So, what have we done here? We created a shell script named `provision.sh` in the `/usr/local/bin/` directory of the VM, gave it the correct permissions and owner, and then we pretty much used the same script as the one we used in part 1 to download the repo, move to the correct branch and execute our applications, all with the same warnings and conditional precautions. 

We just took some additional care related with logging, ensuring that all provisioning output is redirected to a persistent log file using shell redirection and tee, making standard output and error messages available for debugging after VM startup. Also, we manually defined the GRADLE_USER_HOME variable explicitly to guarantee that Gradle caches and configuration files are stored in a predictable location under the ubuntu user’s home directory, avoiding permission issues during automated provisioning.

Seems cool! And at this point our script would... totally fail!!

___

##### Environment variables

The problem is that the script inside the VM will **not** expand our environment variables (in this case, our $TOKEN). 

So we need to figure out a way to guarantee that we have the correct variables going inside our VM. For that, we need to manoeuvre a little bit in our up.sh script, like so:

```bash
# envsubst copies an environment variable to be used in this .yaml
envsubst '$TOKEN' < cloud-init.yaml > cloud-init.rendered.yaml

# Create VM
echo "Creating VM"
multipass launch 22.04 \
  --name "$VM_NAME" \
  --cpus "$CPUS" \
  --memory "$MEM" \
  --disk "$DISK" \
  --cloud-init cloud-init.rendered.yaml \
  --mount "$HOST_SHARED_DIR:$VM_SHARED_DIR"
```

Ok, so what happened here? Let's start here:

```bash
envsubst '$TOKEN' < cloud-init.yaml > cloud-init.rendered.yaml
```

So, what the `envsubst` command does is taking a template file (our cloud-init.yaml) that contains the placeholder $TOKEN variable, replaces that placeholder with the current value of the environment variable TOKEN, and writes the result to a new file called cloud-init.rendered.yaml. The original cloud-init.yaml is not modified.

Then, we just need to use the freshly created, variable-expanded cloud-init.rendered.yaml file and parse that to our `multipass list --cloud-init` command.

This cloud-init.rendered.yaml file will be unique per user, guarantee proper variable expansions, privacy, security and that our `git clone` actually works!

___

#### Step 6: _Build and execution of applications_

So, to actually run the scripts, we just need to add the correct locations and gradle tasks (basically the same thing as the first part of this assignment, but this time with more attention to logs management) to the provisioning.sh script that we created in the cloud-init.yaml file.

After the script is created and copied to the VM, we still ask the yaml file to execute two last commands: to make sure that the home page belongs to the ubuntu user and execute it with sudo privileges, to actually run the shell script inside the VM.

```yaml
      sudo pkill -f "bootRun" || true
      sudo pkill -f "runServer" || true

      echo "Starting Spring REST service (8080)"
      ./gradlew bootRun > /home/ubuntu/spring.log 2>&1 &

      cd ../CA2-part1/gradle_basic_demo
      echo "Starting Chat Server (59001)"
      ./gradlew runServer > /home/ubuntu/chat.log 2>&1 &

      echo "=== Provisioning finished ==="

      runcmd:
        - chown -R ubuntu:ubuntu /home/ubuntu
        - sudo -u ubuntu bash /usr/local/bin/provision.sh
```

___

#### Step 7: _Final Health check and Success messages_

Lastly, we decided to incorporate a helth check on the Spring Boot app (we do a `curl` command until http://$VM_IP:8080/ is reachable) and some success messages in our up.sh shell script, to let us know that our applications were successfully started and to deliver us some important info about our apps, most importantly it's IP.

We also included some ASCII art again, because we felt artsy for this assignment:

```bash
# Wait for Spring Boot to start:
echo "Waiting for Spring Boot (8080) to start..."
until curl -s "http://$VM_IP:8080/" >/dev/null 2>&1; do
    echo -n "."
    sleep 1
done
echo "Spring Boot is up!"

# Success messages
echo "======================================================"
echo "
              ,---------------------------,
              |  /---------------------\  |
              | |        SwITch         | |
              | |        DEVOPS         | |
              | |         CA3           | |
              | |                       | |
              | |      Part 1-alt       | |
              |  \_____________________/  |
              |___________________________|
            ,---\_____     []     _______/------,
          /         /______________\           /|
        /___________________________________ /  | ___
        |                                   |   |    )
        |  _ _ _                 [-------]  |   |   (
        |  o o o                 [-------]  |  /    _)_
        |__________________________________ |/     /  /
    /-------------------------------------/|      ( )/
  /-/-/-/-/-/-/-/-/-/-/-/-/-/-/-/-/-/-/-/ /
/-/-/-/-/-/-/-/-/-/-/-/-/-/-/-/-/-/-/-/ /
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

"
echo "======================================================"
echo "Setup complete!"
echo "Spring Boot → http://$VM_IP:8080/employees"
echo "H2 Console → http://$VM_IP:8080/h2-console"
echo "Chat Server → $VM_IP:59001 (non-HTTP)"
echo "Chat Client → ./gradlew runClient --args=\"$VM_IP 59001\""
```
___

#### Validation

##### Final up.sh and cloud-init.yaml files and first execution of up.sh

Great! Everything is set up the way we need.

At this point our up.sh script looks like this:

```bash
#!/usr/bin/env bash
set -e

# Define VM's properties
VM_NAME=vm
CPUS=4
MEM=4G
DISK=20G

# Delete VM if it exists (to allow re-provisioning)
if multipass list | grep -q "^$VM_NAME"; then
  echo "Deleting $VM_NAME virtual machine"
  multipass delete "$VM_NAME" --purge
fi

# Define host and guest shared directories
HOST_SHARED_DIR="$HOME/shared"
VM_SHARED_DIR="/shared"

# Ensure shared folder exists
mkdir -p "$HOST_SHARED_DIR"

# If TOKEN is not set, then exit
if [ -z "$TOKEN" ]; then
  echo "ERROR: TOKEN not set"
  exit 1
fi

# envsubst copies an environment variable to be used in this .yaml
envsubst '$TOKEN' < cloud-init.yaml > cloud-init.rendered.yaml

# Create VM
echo "Creating VM"
multipass launch 22.04 \
  --name "$VM_NAME" \
  --cpus "$CPUS" \
  --memory "$MEM" \
  --disk "$DISK" \
  --cloud-init cloud-init.rendered.yaml \
  --mount "$HOST_SHARED_DIR:$VM_SHARED_DIR"


# Health checks
# Wait for the VM to report Running
echo "Waiting for VM to be running..."
until [ "$(multipass info "$VM_NAME" | awk '/State/ {print $2}')" = "Running" ]; do
    sleep 1
done

VM_IP=$(multipass info "$VM_NAME" | awk '/IPv4/ {print $2}')

# Wait for Spring Boot to start:
echo "Waiting for Spring Boot (8080) to start..."
until curl -s "http://$VM_IP:8080/" >/dev/null 2>&1; do
    echo -n "."
    sleep 1
done
echo "Spring Boot is up!"

# Success messages
echo "======================================================"
echo "
              ,---------------------------,
              |  /---------------------\  |
              | |        SwITch         | |
              | |        DEVOPS         | |
              | |         CA3           | |
              | |                       | |
              | |      Part 1-alt       | |
              |  \_____________________/  |
              |___________________________|
            ,---\_____     []     _______/------,
          /         /______________\           /|
        /___________________________________ /  | ___
        |                                   |   |    )
        |  _ _ _                 [-------]  |   |   (
        |  o o o                 [-------]  |  /    _)_
        |__________________________________ |/     /  /
    /-------------------------------------/|      ( )/
  /-/-/-/-/-/-/-/-/-/-/-/-/-/-/-/-/-/-/-/ /
/-/-/-/-/-/-/-/-/-/-/-/-/-/-/-/-/-/-/-/ /
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

"
echo "======================================================"
echo "Setup complete!"
echo "Spring Boot → http://$VM_IP:8080/employees"
echo "H2 Console → http://$VM_IP:8080/h2-console"
echo "Chat Server → $VM_IP:59001 (non-HTTP)"
echo "Chat Client → ./gradlew runClient --args=\"$VM_IP 59001\""

```

and our cloud-init.yaml file will look like so:

```yaml
#cloud-config

package_update: true
package_upgrade: true

packages:
  - git
  - openjdk-17-jdk

write_files:
  - path: /usr/local/bin/provision.sh
    permissions: '0755'
    owner: ubuntu:ubuntu
    content: |
      #!/usr/bin/env bash
      set -e

      LOG=/home/ubuntu/provision.log
      exec > >(tee -a $LOG) 2>&1

      echo "=== Provisioning started ==="

      if [ -z "$TOKEN" ]; then
        echo "ERROR: TOKEN environment variable is not set"
        exit 1
      fi

      export GRADLE_USER_HOME=/home/ubuntu/.gradle

      REPO_DIR="devops2526-1251995-1252009"
      REPO="https://x-access-token:${TOKEN}@github.com/devops2526-1251995-1252009/devops2526-1251995-1252009.git"

      cd /home/ubuntu

      if [ -d "$REPO_DIR/.git" ]; then
        echo "Repo exists! → pulling"
        cd "$REPO_DIR"
        git pull
      else
        echo "Repo missing! → cloning"
        git clone "$REPO"
        cd "$REPO_DIR"
      fi

      cd CA2/CA2-part2
      git switch CA3-part1
      
      sudo pkill -f "bootRun" || true
      sudo pkill -f "runServer" || true

      echo "Starting Spring REST service (8080)"
      ./gradlew bootRun > /home/ubuntu/spring.log 2>&1 &

      cd ../CA2-part1/gradle_basic_demo
      echo "Starting Chat Server (59001)"
      ./gradlew runServer > /home/ubuntu/chat.log 2>&1 &

      echo "=== Provisioning finished ==="

runcmd:
  - chown -R ubuntu:ubuntu /home/ubuntu
  - sudo -u ubuntu bash /usr/local/bin/provision.sh
```

Time to run `up.sh` for the very first time:

```bash
./up.sh
```

We should get a similar output to this, after the VM was created:

```
Creating VM
Launched: vm
Mounted '/Users/vitorbarros/shared' into 'vm:/shared'
Waiting for VM to be running...
Waiting for Spring Boot (8080) to start...
.............Spring Boot is up!
======================================================

              ,---------------------------,
              |  /---------------------\  |
              | |        SwITch         | |
              | |        DEVOPS         | |
              | |         CA3           | |
              | |                       | |
              | |      Part 1-alt       | |
              |  \_____________________/  |
              |___________________________|
            ,---\_____     []     _______/------,
          /         /______________\           /|
        /___________________________________ /  | ___
        |                                   |   |    )
        |  _ _ _                 [-------]  |   |   (
        |  o o o                 [-------]  |  /    _)_
        |__________________________________ |/     /  /
    /-------------------------------------/|      ( )/
  /-/-/-/-/-/-/-/-/-/-/-/-/-/-/-/-/-/-/-/ /
/-/-/-/-/-/-/-/-/-/-/-/-/-/-/-/-/-/-/-/ /
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~


======================================================
Setup complete!
Spring Boot → http://192.168.65.24:8080/employees
H2 Console → http://192.168.65.24:8080/h2-console
Chat Server → 192.168.65.24:59001 (non-HTTP)
Chat Client → ./gradlew runClient --args="192.168.65.24 59001"
```

And, we can run a `multipass list` to verify that our VM exists:

```
Name                    State             IPv4             Image
vm                      Running           192.168.65.24    Ubuntu 22.04 LTS
```

Great! This confirms that our VM (named vm) is up, running and occupies the IP 192.168.65.24!

Now, let's see if our applications are working properly!

___

##### Testing Spring boot app

To test the app, we need to run the exact same steps depicted in the [first part of this assignment](#testing-spring-boot-app), with the only difference being the URL to access the database (in vagrant we did port forwarding so we could access port 8080 in localhost:8080).

In our example we would need to access the apps interface in http://192.168.65.24:8080/employees, but since this IP is set dynamically, it will vary from machine to machine. But don't worry, because our up.sh gives us the correct access information at the end!

So, we followed all the steps from part 1 and verified that our Spring Boot app is working properly and that the database persistence is assured by storing the `payrolldb.mv.db` file in our shared folder. Success!

___

##### Testing Chat client

For the chat client, we need to follow the same steps as in [the first part of this assignment](#testing-chat-client), but we need to parse the correct arguments to the gradle runClient task.

Since this task takes by default `localhost` as its first argument and `59001` port as the second argument, we need to override the defaults, by parsing the IP of our virtual machine. So, in the correct directory of our Chat application we should run:

```bash
cd /Users/vitorbarros/switchdev/devopsCA/devops2526-1251995-1252009/CA2/CA2-part1/gradle_basic_demo
./gradlew runClient --args="192.168.65.24 59001"
```

And... Success! We successfully connected to the Chat Server.

We managed to access the chat server and confirm the success of our whole Vagrant operation for the first part of this assignment!

___

## Last considerations

Even though Multipass has some limitations compared to Vagrant (mostly related with the power of the Vagrantfile vs shell scripts, port fowarding and the fact that we can only work with ubuntu machines), it still provides a very quick and lightweight way of configuring virtual machines. 

If our virtualization needs can be achieved by only using Ubuntu machines, Multipass could be a very serious candidate for our VM manager. 

Again, the lack of a GUI limits things a bit, but with careful logging and scripting we can have all the information we need. We know that we expanded a bit the objectives related with health checks for this part, but since we became more conformable with them since we applied them in the second part of the vagrant assignment, we decided to include some in this part as well.

Also, Multipass does not have any reprovisioning command such as `vagrant provision` or `vagrant reload --provision`, as all the provisioning steps in multipass are applied only when the VM is created. So, to achieve a similar behaviour and guarantee idempotence, we need to destroy our current VM (`multipass delete <vm name> --purge`) and then run the `up.sh` script again. We could obviously script this action as well for the sake of automation.

Again, with this setup, and similarly to Vagrant, we managed to create a simple, effective and idempotent multipass project.

___

## Summary of part 1 of CA3 - Multipass with one VM

_Voilà_! With this Multipass project tutorial we:

- Learned how to define and configure a virtual machine using Multipass, including hardware allocation and VM naming;
- Explored networking options to allow interaction between host and VM, making services accessible without manually assigning fixed IPs;
- Configured database persistence for the Spring Boot app by combining H2 file-based storage with a shared folder between host and VM;
- Automated dependency installation and environment provisioning with shell scripts and yaml, ensuring an idempotent setup;
- Managed Git repositories inside the VM securely by leveraging environment variables to handle authentication tokens;
- Built and executed the Spring Boot and Chat Server applications in the background using Gradle Wrapper, while preserving terminal availability for further commands;
- Verified application functionality, including database persistence and chat server connectivity, demonstrating a reproducible development environment;
- Applied Infrastructure as Code principles to guarantee consistency, repeatability, and automated provisioning for the VM-based development environment.

With this setup, a single `up.sh` shell script is enough to initialize the VM, install dependencies, clone repositories, and start all applications, fully prepared for interaction from the host machine.

<hr style="height:2px; background-color:navajowhite;">

## Using Multipass to set up a virtualized development environment with two VMs

This section demonstrates the alternative setup using Multipass, creating two virtual machines: one for the Spring Boot application and one for the H2 database.

All steps are presented progressively, building on concepts introduced in Part 1.

___

#### Initial setup

We don't require any initial setup, as everything we need will be automated from shell scripts and a .yaml configuration file.

___

#### Analysis of the problem

This part of the assignment focuses on creating a virtual environment using Multipass with two virtual machines: one for the Spring Boot application (app) and another for the H2 database (db). This setup reflects a realistic deployment scenario where application and database services run on separate machines. 

By default, Spring Boot connects to an in-memory database. To simulate a more realistic scenario, the H2 database runs in server mode, and the Spring application connects as a client via JDBC. The application VM only starts once the database is fully up and running, ensuring reliable connectivity.

Resource management is also important: each VM is allocated sufficient CPU, memory, and disk space to run smoothly without performance issues. These resources are configured in the Vagrantfile according to the provider.

Finally, custom SSH keys are used to provide controlled, secure access to each VM, reducing the risk of unauthorized connections while supporting automated workflows and collaboration among multiple developers.

___

With a clear understanding of the problem, we can now move on to designing the solution!

___

#### Design of the solution

Let’s break down the requested task and our workflow into smaller parts, focusing on how to set up, configure, and orchestrate the two VMs that will host the Spring Boot application and the H2 database.

> At this point we will assume that every new part of this class assignment will be managed in Git with its own branch, and we won't cover extended information about Git management.

For ease of implementation, we decided to divide the development of this assignment into several steps. We used GitHub's issues tool to create tasks and allocate them between the collaborators.

For this section of the assignment, the issues will include:

2. Using Multipass to set up a virtualized development environment with two VMs:

    1. Script initialization and global configuration:
        1. Create `up.sh` scpript to set up two VMs: one for the Spring Boot application (app) and one for the H2 database (db), allocating sufficient CPU, memory, and disk resources;
        2. Introduce health checks so that the application VM only starts after the database VM is fully up and ready.

    2. Database VM provisioning:
        1. Create `cloud-init-db.yaml` script;
        2. Automate the installation of dependencies and setup of the H2 database;
        3. Start the database in server mode and confirm that it is ready to accept connections.

    3. Application VM provisioning:
        1. Create `cloud-init-app.yaml` script;
        2. Automate the installation of dependencies for the application VM;
        3. Clone or update the project repository, ensure correct environment configuration, and start the Spring Boot application only after the database is ready.

    4. Validation:
        1. Run `up.sh` to start both VMs and trigger provisioning;
        2. Confirm the database starts first and the application waits until the database is ready;
        3. Verify the Spring Boot app launches without errors and is accessible at http://localhost:8080.

    5. Secure SSH access configuration with custom SSH keys:
        1. Generate a secure SSH key pair and store its path in an environment variable for easy reuse;
        2. Update the `up.sh` to configure SSH access for each VM, replacing default keys with the custom key;
        3. Create the `multipassSSHKeyDel.sh` script to manage the provisioning of the custom key access for all VMs.

Having outlined the strategy, our focus now shifts to the implementation!

___

#### Implementation

This explanation will go through all the files and configurations created for this part of the assignment in Multipass. The goal is to ensure that each component is correctly defined and functional. In Step 4, the setup will be validated.

___

##### Step 1: _Script initialization and global configuration_

As discussed in the [How does Multipass work?](#how-does-multipass-work) section, and following the same approach used in Part 1.

In Multipass, there is no central configuration file like a Vagrantfile. Instead, the entire environment definition and orchestration are handled through a Bash script.


To begin, we need to create a project folder named CA3-part2-alt and create the script:

```bash
mkdir CA3-part2
cd CA3-part2
nano up.sh
```

The explanation of the contents of this script will be presented in sections:

___

###### Script initialization and global configuration

The up.sh script acts as the entry point for creating and provisioning the virtual machines, similar to how vagrant up works on Vagrant.

For this, in the first section we define the script interpreter and guarantees safe execution.

```bash
#!/bin/bash
set -e
```

Explanation:
- `#!/bin/bash` tells the system to execute the script using the Bash shell;
- `set -e makes the script exit immediately if any command fails, preventing partial or broken setups.

We then define global variables used throughout the script:

```bash
DB_NAME=db
APP_NAME=app
```

___

###### Cleanup of existing virtual machines

Before creating new VMs, the script ensures that no previous instances with the same names are running. This guarantees a clean and reproducible environment on every execution.

```bash
# Stop VMs if running
if multipass list | grep -q "^$DB_NAME"; then
  echo "Deleting $DB_NAME virtual machine"
  multipass delete "$DB_NAME" --purge
fi

if multipass list | grep -q "^$APP_NAME"; then
  echo "Deleting $APP_NAME virtual machine"
  multipass delete "$APP_NAME" --purge
fi

echo "=== Cleanup complete ==="
```

Explanation:
- `multipass list` checks the currently existing virtual machines;
- `grep -q "^$DB_NAME"` verifies whether a VM with the database name already exists;
- If any VM is found, `multipass delete "$DB_NAME" --purge` removes it completely.

___

###### Validation of required environment variables

Certain values must be provided externally, this script validates it before proceeding:

```
if [ -z "$TOKEN" ]; then
  echo "ERROR: TOKEN not set"
  exit 1
fi
```

Explanation:
- `TOKEN` is required for authenticated access to the Git repository. **This is the same variable used** in different parts of this assignment;
- `if [ -z "$TOKEN" ]` checks whether the `TOKEN` variable is empty or unset;
- `echo "ERROR: TOKEN not set"` prints an error message if the variable is missing;
- `exit 1` stops the script to prevent unauthorized repository access or provisioning failures.

___

###### Shared storage configuration

To make sure data persists and the host can easily share files with the VM, we set up and create a shared directory:
```
# Define shared directory
HOST_SHARED_DIR="$HOME/shared"
VM_SHARED_DIR="/shared"

# Ensure shared folder exists
mkdir -p "$HOST_SHARED_DIR"
```

Explanation:
- `HOST_SHARED_DIR="$HOME/shared"` sets the path on the host machine;
- `VM_SHARED_DIR="/shared"` defines the mount point inside the VM;
- `mkdir -p "$HOST_SHARED_DIR"` creates the folder if it doesn’t exist;
- This allows H2 database files to persist beyond VM restarts, fulfills the same role as synced folders in Vagrant.

___

###### Database VM creation and provisioning

The database VM is launched with the required resources and configuration:

```bash
# Launch DB VM
echo "Creating "$DB_NAME" VM..."
multipass launch 22.04 \
--name "$DB_NAME" \
--cpus 2 \
--memory 4G \
--disk 10G \
--cloud-init ccloud-init-db.yaml \
--mount "$HOST_SHARED_DIR:$VM_SHARED_DIR"
```

Explanation:
- `--cpus 2, --memory 4G, --disk 10G` allocate sufficient resources for H2 performance;
- `--cloud-init cloud-init-db.yaml` this is a **script we will create for provisioning**;
- `--mount "$HOST_SHARED_DIR:$VM_SHARED_DIR"` links the host shared folder to the VM for persistent database storage.

Once launched, a health check waits for the VM to become fully operational:

```
# Health checks
# Wait for the DB to report Running
echo "Waiting for $DB_NAME VM to be running..."
until [ "$(multipass info "$DB_NAME" | awk '/State/ {print $2}')" = "Running" ]; do
sleep 1
done

# Get DB IP
DB_IP=$(multipass info "$DB_NAME" | awk '/IPv4/ {print $2; exit}')
```

Explanation:
- The `until` loop continuously checks the VM state via multipass info and waits until it reports `Running`;
- After the database VM is running, its internal IP address is retrieved.

>Note: **Multipass does not support static IPs** by default, so each VM receives a dynamically assigned IP. We retrieve the database VM’s IP so the application VM knows where to connect. Each VM has its own network interface, so the Spring Boot app cannot use localhost, storing the IP in `DB_IP` allows dynamic configuration of the JDBC URL.

The database provisioning script is then executed inside the VM:
```
multipass exec "$DB_NAME" -- bash /usr/local/bin/provision-db.sh
```

After the VM is ready, confirms that the H2 database is running and ready to accept connections:
```
echo "H2 TCP server is UP on port 9092"
echo "Database files will be in /shared (e.g. /shared/payrolldb.mv.db)"
```

___

###### Application VM creation and startup

Before launching the application VM, environment-specific variables like `$DB_IP` and `$TOKEN` are injected into a template (cloud-init-app.yaml) using envsubst, creating `cloud-init-app.rendered.yaml` for provisioning. This file *.rendered.yaml be **added to .gitignore** to avoid exposing secrets. 

**This script will be created in Step 3**, but we define the rendered file here to provide the necessary variables for provisioning the application VM.
```
#Parse TOKEN and DB_IP variables into the APP YAML file
export DB_IP
envsubst '$TOKEN $DB_IP' < cloud-init-app.yaml > cloud-init-app.rendered.yaml
```

Explanation:
- `envsubst` is a command-line utility that replaces environment variables in a text file with their current values;
- `$TOKEN` provides authenticated access to the Git repository;
- `$DB_IP` tells the Spring Boot application where to find the H2 database.

Then the application VM is launched using the script `cloud-init-app.rendered.yaml` with resources optimized for application workloads:

```
# Launch App VM
echo "Creating $APP_NAME VM..."
multipass launch 22.04 \
    --name "$APP_NAME" \
    --cpus 4 \
    --memory 4G \
    --disk 5G \
    --cloud-init cloud-init-app.rendered.yaml
```

Explanation:
- `--cpus 4 --memory 4G --disk 5G` allocate resources optimized for running the Spring Boot application;
- `--cloud-init cloud-init-app.rendered.yaml` uses the rendered template with database IP and Git token for provisioning;

The script waits until the VM is running and retrieves its IP address:

```
# Wait for the APP to report Running
echo "Waiting for $APP_NAME VM to be running..."
until [ "$(multipass info "$APP_NAME" | awk '/State/ {print $2}')" = "Running" ]; do
sleep 1
done

# Get App IP
APP_IP=$(multipass info "$APP_NAME" | awk '/IPv4/ {print $2; exit}')
```

Explanation:
- The `until` loop continuously checks the VM state via multipass info and waits until it reports `Running`;
- After the app VM is running, its internal IP address is retrieved, like we did in the db VM.

___

###### Application health check and validation

Finally, after the application VM has been provisioned and started, the script waits until the Spring Boot application is fully reachable:

```
# Wait for Spring Boot to start:
echo "Waiting for Spring Boot to start..."
until curl -s "http://$APP_IP:8080/employees" >/dev/null 2>&1; do
    echo -n "."
    sleep 1
done
```

Only when the REST endpoint responds does the script report success:

```
echo "Spring Boot is up!"

# Success messages
echo "======================================================"
echo '
              ,---------------------------,
              |  /---------------------\  |
              | |        SwITch         | |
              | |        DEVOPS         | |
              | |         CA3           | |
              | |                       | |
              | |      Part 2-alt       | |
              |  \_____________________/  |
              |___________________________|
            ,---\_____     []     _______/------,
          /         /______________\           /|
        /___________________________________ /  | ___
        |                                   |   |    )
        |  _ _ _                 [-------]  |   |   (
        |  o o o                 [-------]  |  /    _)_
        |__________________________________ |/     /  /
    /-------------------------------------/|      ( )/
  /-/-/-/-/-/-/-/-/-/-/-/-/-/-/-/-/-/-/-/ /
/-/-/-/-/-/-/-/-/-/-/-/-/-/-/-/-/-/-/-/ /
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

'
echo "======================================================"
echo "Setup complete!"
echo "Spring Boot App → http://$APP_IP:8080/employees"
echo "======================================================"
```

The final echo statements give developers a quick, clear summary once setup is complete. They show that everything is running and where to access the Spring Boot app `http://$APP_IP:8080/employees`.

Be sure to make the `up.sh` executable:

```
chmod +x up.sh
```

___

With all the configurations and VM definitions in place, your `up.sh` should look like this:

```bash
#!/usr/bin/env bash
set -e

# Define VM's properties
DB_NAME=db
APP_NAME=app

# Stop VMs if running
if multipass list | grep -q "^$DB_NAME"; then
  echo "Deleting $DB_NAME virtual machine"
  multipass delete "$DB_NAME" --purge
fi

if multipass list | grep -q "^$APP_NAME"; then
  echo "Deleting $APP_NAME virtual machine"
  multipass delete "$APP_NAME" --purge
fi

echo "=== Cleanup complete ==="

# If TOKEN is not set, then exit
if [ -z "$TOKEN" ]; then
  echo "ERROR: TOKEN not set"
  exit 1
fi

# Define shared directory
HOST_SHARED_DIR="$HOME/shared"
VM_SHARED_DIR="/shared"

# Ensure shared folder exists
mkdir -p "$HOST_SHARED_DIR"

# Launch DB VM
echo "Creating "$DB_NAME" VM..."
multipass launch 22.04 \
    --name "$DB_NAME" \
    --cpus 2 \
    --memory 4G \
    --disk 10G \
    --cloud-init cloud-init-db.yaml \
    --mount "$HOST_SHARED_DIR:$VM_SHARED_DIR"

# Health checks
# Wait for the DB to report Running
echo "Waiting for $DB_NAME VM to be running..."
until [ "$(multipass info "$DB_NAME" | awk '/State/ {print $2}')" = "Running" ]; do
    sleep 1
done

# Get DB IP
DB_IP=$(multipass info "$DB_NAME" | awk '/IPv4/ {print $2; exit}')

# Run the provisioning fil
multipass exec "$DB_NAME" -- bash /usr/local/bin/provision-db.sh

echo "H2 TCP server is UP on port 9092"
echo "Database files will be in /shared (e.g. /shared/payrolldb.mv.db)"

#Parse TOKEN and DB_IP variables into the APP YAML file
export DB_IP
envsubst '$TOKEN $DB_IP' < cloud-init-app.yaml > cloud-init-app.rendered.yaml

# Launch App VM
echo "Creating $APP_NAME VM..."
multipass launch 22.04 \
    --name "$APP_NAME" \
    --cpus 4 \
    --memory 4G \
    --disk 5G \
    --cloud-init cloud-init-app.rendered.yaml

# Wait for the APP to report Running
echo "Waiting for $APP_NAME VM to be running..."
until [ "$(multipass info "$APP_NAME" | awk '/State/ {print $2}')" = "Running" ]; do
    sleep 1
done

# Get App IP
APP_IP=$(multipass info "$APP_NAME" | awk '/IPv4/ {print $2; exit}')

# Wait for Spring Boot to start:
echo "Waiting for Spring Boot to start..."
until curl -s "http://$APP_IP:8080/employees" >/dev/null 2>&1; do
    echo -n "."
    sleep 1
done
echo "Spring Boot is up!"

# Success messages
echo "======================================================"
echo '
              ,---------------------------,
              |  /---------------------\  |
              | |        SwITch         | |
              | |        DEVOPS         | |
              | |         CA3           | |
              | |                       | |
              | |      Part 2-alt       | |
              |  \_____________________/  |
              |___________________________|
            ,---\_____     []     _______/------,
          /         /______________\           /|
        /___________________________________ /  | ___
        |                                   |   |    )
        |  _ _ _                 [-------]  |   |   (
        |  o o o                 [-------]  |  /    _)_
        |__________________________________ |/     /  /
    /-------------------------------------/|      ( )/
  /-/-/-/-/-/-/-/-/-/-/-/-/-/-/-/-/-/-/-/ /
/-/-/-/-/-/-/-/-/-/-/-/-/-/-/-/-/-/-/-/ /
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

'
echo "======================================================"
echo "Setup complete!"
echo "Spring Boot App → http://$APP_IP:8080/employees"
echo "======================================================"
```

Summary of `up.sh` script:
- Launches two VMs: db for the H2 database and app for the Spring Boot application;
- Allocates CPU, memory, and disk based on each VM’s workload;
- Sets up a shared folder for persistent database files;
- Validates environment variables `$TOKEN` and `$DB_IP` securely injects them into cloud-init templates;
- Automates provisioning with scripts and ensures the app only starts once the database is ready.

___

##### Step 2: _Database VM provisioning_

In this step we will set up database VM by creating `cloud-init-db.yaml` script.

Each section of the script is explained to show its role in preparing the database environment.

___

###### Dependencies installation

We start by updating the OS and installing essential software so the VM has everything it needs to run the database and later support the Spring Boot application:

```
#cloud-config

package_update: true
package_upgrade: true
packages:
  - openjdk-17-jdk
  - wget
  - net-tools
  - curl
```

Explanation:
- `package_update: true` refreshes the package lists for the latest versions;
- `package_upgrade: true` upgrades installed packages to the newest version; 
- `packages:` installs essential software:
  - Java 17 for the Spring Boot app;
  - wget for downloads;
  - network tools like net-tools and curl.

___

###### Provisioning script creation

Next, we create the shell script `provision-db.sh`, that will handle setting up the H2 database inside the VM:

```
write_files:
  - path: /usr/local/bin/provision-db.sh
    permissions: '0755'
    owner: ubuntu:ubuntu
    content: |
      #!/usr/bin/env bash
      set -e
      
      LOG=/home/ubuntu/provision-db.log
      exec > >(tee -a $LOG) 2>&1
```

Explanation:
- `write_files` creates the `provision-db.sh` script inside the VM with owner ubuntu and executable permissions `0755`;
-  `owner: ubuntu:ubuntu` sets the file’s owner and group to ubuntu, ensuring proper access rights;
  - `#!/usr/bin/env bash` specifies bash as the interpreter;
  - `set -e` stops the script on errors;
  - `exec > >(tee -a $LOG) 2>&1` logs output to a file and the console simultaneously.

> Note: Since `up.sh` only shows host-side output, all VM-side logs are redirected to `provision-db.log` using `tee`. This captures script output and errors, allowing monitoring and debugging of the provisioning process inside the VM.

___

###### H2 Database Configuration

We define the version and location of the H2 database and download it if it’s not already present:

```
# H2 configuration
H2_VERSION="2.2.224"
H2_JAR="/home/ubuntu/h2-${H2_VERSION}.jar"

if [ ! -f "$H2_JAR" ]; then
  wget -q "https://repo1.maven.org/maven2/com/h2database/h2/${H2_VERSION}/h2-${H2_VERSION}.jar" -O "$H2_JAR"
fi

echo "Starting H2 TCP server + Web Console..."
```

Explanation:
- `H2_VERSION` and `H2_JAR` define the database version and local JAR path;
- `if [ ! -f "$H2_JAR" ]` does the JAR download, only if missing;
- `wget` fetches the H2 database from Maven Central for reproducibility.

___

###### Start H2 Database in Server Mode

Here we launch H2 as a background process with both TCP and Web console enabled:

```
# Start H2 in server mode (TCP + Web), baseDir=/shared
nohup java -cp "$H2_JAR" org.h2.tools.Server \
  -tcp -tcpAllowOthers -tcpPort 9092 -ifNotExists \
  -web -webAllowOthers -webPort 8082 \
  -baseDir /shared \
  > /shared/h2.log 2>&1 &
```

Explanation:
- Runs H2 as a background process using `nohup`;
- `-tcp -tcpAllowOthers` allows external connections from other VMs;
- `-web -webAllowOthers` enables the web console for easier management;
- `-baseDir /shared` guarantees that database files are stored in the persistent shared folder.

___

###### Heath check

We check if the H2 server has fully started and is listening before proceeding with the application VM:

```
# Wait for TCP port
echo "Waiting for H2 TCP server..."
until nc -z localhost 9092; do
echo -n "."
sleep 2
done
echo "H2 is up!"
```

Explanation:
- `nc -z localhost 9092` checks if the H2 TCP port is open;
- The `until` loop waits until the server is reachable.

___

###### Ownership and Permissions

Finally, we make sure the shared folder is writable and accessible to the ubuntu user, which is necessary for H2 persistence:

```
runcmd:
# Ensure /shared is owned by ubuntu and writable
- chown -R ubuntu:ubuntu /shared
- chmod -R 777 /shared
```

Explanation:
- `chown -R ubuntu:ubuntu /shared` makes the ubuntu user and group the owner of all files in the shared directory;
- `chmod -R 777 /shared` gives full read, write, and execute permissions to all users.

___

With all configurations in place the `cloud-init-db.yaml` script should look like this:

```bash
#cloud-config

package_update: true
package_upgrade: true
packages:
  - openjdk-17-jdk
  - wget
  - net-tools
  - curl

write_files:
  - path: /usr/local/bin/provision-db.sh
    permissions: '0755'
    owner: ubuntu:ubuntu
    content: |
      #!/usr/bin/env bash
      set -e
      
      LOG=/home/ubuntu/provision-db.log
      exec > >(tee -a $LOG) 2>&1

      # Wait for shared folder
      echo "Waiting for /shared to be mounted..."
      until [ -d /shared ]; do sleep 1; done
      echo "/shared is mounted"

      # H2 configuration
      H2_VERSION="2.2.224"
      H2_JAR="/home/ubuntu/h2-${H2_VERSION}.jar"
  
      if [ ! -f "$H2_JAR" ]; then
        wget -q "https://repo1.maven.org/maven2/com/h2database/h2/${H2_VERSION}/h2-${H2_VERSION}.jar" -O "$H2_JAR"
      fi
  
      echo "Starting H2 TCP server + Web Console..."

      # Start H2 in server mode (TCP + Web), baseDir=/shared
      nohup java -cp "$H2_JAR" org.h2.tools.Server \
        -tcp -tcpAllowOthers -tcpPort 9092 -ifNotExists \
        -web -webAllowOthers -webPort 8082 \
        -baseDir /shared \
        > /shared/h2.log 2>&1 &
      
      # Wait for TCP port
      echo "Waiting for H2 TCP server..."
      until nc -z localhost 9092; do
      echo -n "."
      sleep 2
      done
      echo "H2 is up!"


runcmd:
  # Ensure /shared is owned by ubuntu and writable
  - chown -R ubuntu:ubuntu /shared
  - chmod -R 777 /shared
```
Summary of `cloud-init-db.yaml` file:
- Updates the OS and installs required dependencies;
- Creates and configures a provisioning script inside the VM;
- Downloads and sets up a specific H2 database version for consistent deployments;
- Starts H2 in server mode with TCP and web access, storing data in a shared directory;
- Verifies that the database is running before allowing dependent services to proceed;
- Sets ownership and permissions on shared storage to allow reliable data persistence.

___
##### Step 3: _Application VM provisioning_

This step we will create the `cloud-init-app.yaml` script that sets up the application VM. 

This approach allows us to inject sensitive variables like `$DB_IP` and `$TOKEN` without hardcoding them in the template. To keep secrets safe, the rendered file is added to `.gitignore`, ensuring it is never committed to the repository.

Below, each section of the template is explained, highlighting its purpose and the key commands used to configure the application VM.

___

###### Dependencies installation

Before any setup can happen, the VM needs the basic tools required to run and manage the application:

```
#cloud-config

package_update: true
package_upgrade: true
packages:
  - git
  - openjdk-17-jdk
  - curl
  - netcat
```

Explanation:
- `package_update` and `package_upgrade` keep the system up to date;
- `git` is needed to clone and update the project repository;
- `openjdk-17-jdk` is required to run the Spring Boot application;
- `curl` is used for HTTP checks and health validation;
- `netcat` is used later to verify service availability over TCP.

___

###### Provisioning script creation

Here we generate the provisioning script `provision-app.sh`, that will run inside the VM and handle application setup and startup:

```
write_files:
  - path: /usr/local/bin/provision-app.sh
    permissions: '0755'
    owner: ubuntu:ubuntu
    content: |
      #!/usr/bin/env bash
      set -e
      
      LOG=/home/ubuntu/provision-app.log
      exec > >(tee -a $LOG) 2>&1
```

Explanation:
- `write_files` creates the `provision-app.sh` script inside the VM with owner ubuntu and executable permissions `0755`;
-  `owner: ubuntu:ubuntu` sets the file’s owner and group to ubuntu, ensuring proper access rights;
- `#!/usr/bin/env bash` specifies bash as the interpreter;
- `set -e` stops the script on errors;
- `exec > >(tee -a $LOG) 2>&1` logs output to a file and the console simultaneously.

> Note: Since `up.sh` only shows host-side output, all VM-side logs are redirected to `provision-app.log` using `tee`. This captures script output and errors, allowing monitoring and debugging of the provisioning process inside the VM.

___

###### Repository access setup

This section prepares authenticated access to the private GitHub repository using the injected token:

```
REPO_DIR="devops2526-1251995-1252009"
REPO="https://x-access-token:$TOKEN@github.com/devops2526-1251995-1252009/devops2526-1251995-1252009.git"
```

Explanation:
- `REPO_DIR` defines the local directory where the project repository will be stored inside the VM;
- `REPO` builds the GitHub repository URL using the `$TOKEN` for authentication;
- `x-access-token:$TOKEN` allows non-interactive access to a private repository, which is required during automated provisioning.

___

###### Clone or update repository

The application source code is retrieved from GitHub. If the repository already exists, it is updated, otherwise, it is cloned:

```
cd /home/ubuntu

# Clone or pull repo
if [ -d "$REPO_DIR/.git" ]; then
  echo "Repo exists! → pulling"
  cd "$REPO_DIR"
  git pull
else
  echo "Repo missing! → cloning"
  git clone "$REPO"
  cd "$REPO_DIR"
fi

# Switch git branch
git switch CA3-part2-alt
```

Explanation:
- `cd /home/ubuntu` moves to the home directory where the repository will live;
- `if [ -d "$REPO_DIR/.git" ]` checks whether the repository already exists locally;
- `git pull` updates the existing repository to the latest version if it’s already cloned;
- `git clone "$REPO"` downloads the repository if it does not exist;
- `git switch CA3-part2-alt` selects the correct branch for this assignment.

___

###### Application configuration

Unlike in other parts of this assignment, the `application.properties` file, which normally resides in `app/src/main/resources` and defines settings like the database connection, is generated dynamically within the provisioning script.

With Multipass, we had to generate this file dynamically during the provisioning of the application VM due to a few limitations:
1.	Dynamic IPs: Multipass does not support static IPs easily. Each VM receives a different IP on every startup;
2.	Variable injection: We tried defining an environment variable for the database IP and referencing it in the original `application.properties`, but Spring Boot did not expand the variable correctly;
3.	Override flags: We also explored using flags like to override the properties, but Multipass did not reliably support this approach:

```bash
./gradlew bootRun -Dsprina.datasource.url=idbc:h2:tcp://$DB_HOST:9092/pavrolldb  \
                  -Dspring.datasource.username=sa  \
                  -Dspring. datasource.password= > /home/ubuntu/spring.log 2>&1
```

We decided that if we can’t beat Multipass, **we’ll join it**! So, the simplest and most reliable approach was to generate the `application.properties` file during provisioning, injecting the database IP from `up.sh`.

This makes sure the application can always connect to H2 using the correct IP, no matter what IP Multipass assigns, without relying on hacks or methods that Multipass doesn’t support.

```
# Write application.properties dynamically with DB_IP_ADDR
APP_PROPS="CA2/CA2-part2/app/src/main/resources/application.properties"
cat > "$APP_PROPS" <<EOL
spring.datasource.url=jdbc:h2:tcp://$DB_IP:9092/payrolldb
spring.datasource.username=sa
spring.datasource.password=
spring.jpa.hibernate.ddl-auto=update
EOL
echo "application.properties written with DB_IP=$DB_IP"
```

Explanation:
- `APP_PROPS=...` defines the path to the Spring Boot configuration file inside the project;
- `cat > "$APP_PROPS" <<EOL ... EOL` writes the database connection settings dynamically, injecting the actual `$DB_IP` of the H2 database VM;
- `spring.datasource.url=jdbc:h2:tcp://$DB_IP:9092/payrolldb` makes sure that the app connects to the correct database instance;
- `spring.jpa.hibernate.ddl-auto` tells Spring Boot/Hibernate how to handle the database schema at runtime.
___

###### Spring Boot application startup

Once the application is configured, it is started in the background using Gradle:

```
# Start Spring Boot
cd CA2/CA2-part2
./gradlew bootRun > /home/ubuntu/spring.log 2>&1 &
```

Explanation:
- `cd CA2/CA2-part2` navigates to the Spring Boot project directory;
- `./gradlew bootRun` starts the application using Gradle;
- `> /home/ubuntu/spring.log 2>&1` redirects both standard output and errors to `spring.log` so we can inspect logs later;

Unlike to what we did in the Vagrant setup, application availability is verified in `up.sh`,not on the provisioning. This allows the host to clearly monitor when the application becomes reachable, see [Application health check and validation](#application-health-check-and-validation) in Step 1 for details.

___

###### Ownership and Permissions

Finally, ownership is adjusted and the provisioning script is executed as the ubuntu user, completing the application VM setup:

```
runcmd:
# Start provisioning script
  - chown -R ubuntu:ubuntu /home/ubuntu
  - sudo -u ubuntu bash /usr/local/bin/provision-app.sh
```

Explanation:
- `chown -R ubuntu:ubuntu /home/ubuntu` gives the ubuntu user full access to all files;
- `sudo -u ubuntu bash` runs the app provisioning script as ubuntu with proper permissions.

___

The final `cloud-init-app.yaml` script should look like this:

```bash
#cloud-config

package_update: true
package_upgrade: true
packages:
  - git
  - openjdk-17-jdk
  - curl
  - netcat

write_files:
  - path: /usr/local/bin/provision-app.sh
    permissions: '0755'
    owner: ubuntu:ubuntu
    content: |
      #!/usr/bin/env bash
      set -e
      LOG=/home/ubuntu/provision-app.log
      exec > >(tee -a $LOG) 2>&1

      echo "=== Provisioning Spring Boot App ==="

      # Environment variables
      export GRADLE_USER_HOME=/home/ubuntu/.gradle

      REPO_DIR="devops2526-1251995-1252009"
      REPO="https://x-access-token:$TOKEN@github.com/devops2526-1251995-1252009/devops2526-1251995-1252009.git"

      cd /home/ubuntu

      # Clone or pull repo
      if [ -d "$REPO_DIR/.git" ]; then
        echo "Repo exists! → pulling"
        cd "$REPO_DIR"
        git pull
      else
        echo "Repo missing! → cloning"
        git clone "$REPO"
        cd "$REPO_DIR"
      fi
      
      # Switch git branch
      git switch CA3-part2-alt

      # Write application.properties dynamically with DB_IP_ADDR
      APP_PROPS="CA2/CA2-part2/app/src/main/resources/application.properties"
      cat > "$APP_PROPS" <<EOL
      spring.datasource.url=jdbc:h2:tcp://$DB_IP:9092/payrolldb
      spring.datasource.username=sa
      spring.datasource.password=
      spring.jpa.hibernate.ddl-auto=update
      EOL
      echo "application.properties written with DB_IP=$DB_IP"
      
      # Start Spring Boot
      cd CA2/CA2-part2
      ./gradlew bootRun > /home/ubuntu/spring.log 2>&1 &

runcmd:
  # Start provisioning script
  - chown -R ubuntu:ubuntu /home/ubuntu
  - sudo -u ubuntu bash /usr/local/bin/provision-app.sh
```

Summary of `cloud-init-app.yaml`:
- Installs required dependencies;
- Creates and runs a provisioning script inside the VM;
- Clones or updates the project repository;
- Writes `application.properties` dynamically with the database IP for Spring Boot;
- Starts the Spring Boot application in the background;
- Sets ownership and permissions to ensure the app can access its files correctly.

>Note: Make sure to add *.rendered.yaml to `.gitignore`, never let your secrets be known!

___

##### Step 4: _Validation_

With both virtual machines fully configured, the next step is to validate that the environment starts correctly and that all services are running as expected.

Before starting, confirm that your project directory follows this structure:

```bash
CA3-part2-alt/                
├── cloud-init-db.yaml     
├── cloud-init-app.yaml    
├── cloud-init-app.rendered.yaml   #in .gitignore
└── up.sh                                
```

To validate the setup with Multipass, start the environment and observe the output produced during provisioning. The messages printed by the up.sh script will confirm each step making it easy to spot any issues.

```
./up.sh
```

As the command executes, observe the output carefully. It will show:
- the creation of both virtual machines;
- Script waits for each VM to reach “Running”;
- H2 database is confirmed up and ready;
- Spring Boot application starts and becomes reachable;
- Success message.

>Note: The internal provisioning steps (like package installation, git clone, Gradle build, H2 server startup) are logged inside the VMs (/home/ubuntu/provision-db.log and /home/ubuntu/spring.log) and not printed live to the host console. We can check these logs if you need detailed output.

```
vitorbarros@Mac CA3-part2-alt % ./up.sh
Deleting db virtual machine
Deleting app virtual machine
=== Cleanup complete ===
Creating db VM...
Launched: db
Mounted '/Users/vitorbarros/shared' into 'db:/shared'
Waiting for db VM to be running...
Waiting for /shared to be mounted...
/shared is mounted
Starting H2 TCP server + Web Console...
Waiting for H2 TCP server...
H2 TCP server is UP on port 9092
Database files will be in /shared (e.g. /shared/payrolldb.mv.db)
Creating app VM...
Launched: app
Waiting for app VM to be running...
Waiting for Spring Boot to start...
............Spring Boot is up!
======================================================

              ,---------------------------,
              |  /---------------------\  |
              | |        SwITch         | |
              | |        DEVOPS         | |
              | |         CA3           | |
              | |                       | |
              | |      Part 2-alt       | |
              |  \_____________________/  |
              |___________________________|
            ,---\_____     []     _______/------,
          /         /______________\           /|
        /___________________________________ /  | ___
        |                                   |   |    )
        |  _ _ _                 [-------]  |   |   (
        |  o o o                 [-------]  |  /    _)_
        |__________________________________ |/     /  /
    /-------------------------------------/|      ( )/
  /-/-/-/-/-/-/-/-/-/-/-/-/-/-/-/-/-/-/-/ /
/-/-/-/-/-/-/-/-/-/-/-/-/-/-/-/-/-/-/-/ /
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~


======================================================
Setup complete!
Spring Boot App → http://192.168.65.110:8080/employees
======================================================
```

These messages confirm that each step from the VM creation, software installation, database startup, and application configuration and startup, has completed successfully.

If an error occurs, identify the most recent echo message that ran successfully. From that point, check the corresponding section in the script to pinpoint the problem.

Once all VMs are running without errors, validate the setup by accessing the application in your browser at http://localhost:8080. A detailed explanation of how to test and interact with the Spring Boot application was already covered in Part 1 [Testing Spring boot app](#testing-spring-boot-app) of this assignment. We recommend referring back to that section.

___

##### Step 5: _Secure SSH access configuration with custom SSH keys_

In this step, we configure Multipass to use a custom SSH key instead of relying on the keys generated automatically by Multipass.

Although Multipass provides secure access out of the box, using our own SSH key gives us more control, improves security, and better reflects real-world deployment practices.

Before proceeding, we briefly review how SSH works in Multipass by default and why replacing the generated key improves security and reproducibility.
___

###### SSH connections

In Multipass, SSH is the primary way we access and manage virtual machines. Unlike Vagrant, which starts with an insecure default key and replaces it per VM, Multipass is designed for simplicity and usability from the start.

Each VM is created with a default user, ubuntu, who has passwordless sudo access. By default, Multipass generates a unique SSH key for every VM: the public key is added to the VM’s `~/.ssh/authorized_keys`, while the private key remains on the host. This allows us to connect securely and passwordlessly.

Multipass also provides quick alternatives to SSH:

```
# Open an interactive shell inside the VM
multipass shell <vm-name>

# Execute a single command without opening a shell
multipass exec <vm-name> -- <command>
```
These commands are convenient for running commands or accessing the VM without managing SSH keys, but they can bypass any custom key restrictions.

___

###### Custom SSH keys

For greater control, especially in automation or CI/CD workflows, we can inject our own SSH public keys during VM creation using cloud-init. This allows us to define exactly who can log in and enhances security.

We can provide a custom SSH key by creating a cloud-init configuration like this:

```
users:
  - name: ubuntu
    sudo: ALL=(ALL) NOPASSWD:ALL
    ssh-authorized-keys:
      - <our-public-key>
```

When using custom SSH keys, we should **disable other access methods like multipass shell**. Leaving them enabled would bypass our key restrictions, reducing security. By relying solely on our custom key, we control who can log in and ensure that automated workflows connect securely.

___

To implement this in Multipass, we will generate our own SSH key pair and configure the VM to use it during creation via cloud-init.

> Tip: When prompted for a passphrase, you can leave it empty to allow Multipass to connect automatically without prompting for a password, which is ideal for automated provisioning and frequent VM restarts during development.

We will start by generating our custom SSH key pair using the following command:

```
ssh-keygen -t rsa -b 4096 -f ~/.ssh/my_multipass_key
```

Here’s what each part of the command does:
- `ssh-keygen` generates SSH public/private key pairs;
- `-t rsa` specifies the key algorithm RSA public-key cryptography algorithm;
- `-b 4096` defines key length to bits, the bigger the number, the more cryptographic strength of the key;
- `-f ~/.ssh/my_multipass_key` sets the file name and location for the key pair, this will create both `my_multipass_key`, a private key, and `my_multipass_key.pub`, a public key;

Next, we’ll set an environment variable pointing to the absolute path of our custom SSH public key. This allows `up.sh` and the cloud-init templates to inject the key into each VM at runtime, ensuring secure SSH access without relying on Multipass’s automatically generated keys. This way, anyone running the project can connect to the VMs using the same key without modifying the provisioning scripts.

To create the environment variable, we recommend you to revisit the [Environment Variables](#environment-variables) topic.

Add this to your file:

```
#Custom SSH key
export SSH_PUBLIC_KEY=<ssh_key-inside-my_multipass_key.pub>
```

Make sure the variable is set with the command:

```
echo $SSH_PUBLIC_KEY
```

___

As we discussed, Multipass automatically generates a secure SSH key for each VM during creation, allowing passwordless login with the default ubuntu user. However, if we want to use our own custom SSH key, we need to replace the default key after the VM is running.

To do this, we will:
- Use cloud-init to inject our custom public key when launching the VM.
- Remove the Multipass-generated key with a small script `multipassSSHKeyDel.sh` to ensure only our custom key remains.
- Apply the same process for both the database and application VMs, keeping the SSH setup consistent across all machines.

By handling SSH this way, we maintain secure, passwordless access while avoiding exposure of Multipass’s auto-generated keys. It also ensures that any developer running the project can connect using the same custom key without modifying the provisioning scripts.

___

#### up.sh script

We will make changes to `up.sh` to enable secure SSH access using our custom key and remove the default Multipass shell method. This involves:
- Validating that a custom SSH public key is set before creating any VM;
- Rendering cloud-init templates with the SSH key injected;
- Launching VMs with these SSH-aware cloud-init files;
- Removing the default Multipass generated key so only our trusted key is allowed.

These changes will ensure secure, predictable access to each VM while aligning with real-world best practices for SSH key management.

___

###### SH key validation and security prerequisites

Before creating any VM, we will validate that a custom SSH public key is available:

```bash
# If SSH_KEY_PATH is not set, then exit
if [ -z "$SSH_PUBLIC_KEY" ]; then
echo "ERROR: SSH_PUBLIC_KEY not set"
exit 1
fi
```

Explanation:
- We will no longer rely on Multipass’ automatically generated SSH keys;
- The `$SSH_PUBLIC_KEY` variable will be required to inject our own trusted key into the VMs;
- By failing early, we will prevent launching VMs that would later be inaccessible via SSH.

___

###### Rendering cloud-init files with injected SSH keys

Instead of using the original cloud-init files directly, we will dynamically render them using `envsubst`:

```bash
# Parse SSH public key variable into the db YAML file
envsubst '$SSH_PUBLIC_KEY' < cloud-init-db.yaml > cloud-init-db.rendered.yaml
```

and later:

```bash
#Parse TOKEN, DB_IP and SSH_PUBLIC_KEY variables into the APP YAML file
export DB_IP
envsubst '$TOKEN $DB_IP $SSH_PUBLIC_KEY' < cloud-init-app.yaml > cloud-init-app.rendered.yaml
```

Explanation:
- `cloud-init-db.yaml` and `cloud-init-app.yaml` will act as templates; 
- The rendered files will contain real runtime values such as the SSH key, database IP, and Git token;
- This approach will allow us to inject secrets and environment specific data without hardcoding them.

The rendered files will be generated at runtime and will remain excluded from version control.

___

###### Launching VMs with SSH-aware cloud-init configuration

We will launch both virtual machines using the rendered cloud-init files:

```bash
# Launch DB VM
echo "Creating "$DB_NAME" VM..."
multipass launch 22.04 \
    --name "$DB_NAME" \
    --cpus 2 \
    --memory 4G \
    --disk 10G \
    --cloud-init cloud-init-db.rendered.yaml \  # new .rendered.yaml for the SSH connection
    --mount "$HOST_SHARED_DIR:$VM_SHARED_DIR"
```

and

```bash
# Launch App VM
echo "Creating $APP_NAME VM..."
multipass launch 22.04 \
--name "$APP_NAME" \
--cpus 4 \
--memory 4G \
--disk 5G \
--cloud-init cloud-init-app.rendered.yaml       # updated with SSH_PUBLIC_KEY variable 
```

Explanation:
- The rendered files will inject our custom `SSH_PUBLIC_KEY` into `~/.ssh/authorized_keys`;
- From the first boot, each VM will accept SSH connections only from our key;
- This will give us tighter control over access and align the setup with real-world security practices.

___

###### Removing the default Multipass SSH key

After provisioning each VM, we will remove the SSH key automatically added by Multipass:

```
# Remove the Multipass SSH Key and keep only your SSH_PUBLIC_KEY (multipass shell will NOT work after this)
multipass exec "$DB_NAME" -- bash -s < multipassSSHKeyDel.sh
```

and

```
# Remove the Multipass SSH Key and keep only your SSH_PUBLIC_KEY (multipass shell will NOT work after this)
multipass exec "$APP_NAME" -- bash -s < multipassSSHKeyDel.sh
```

Explanation:
- `multipass exec` runs a command inside the VM;
- `bash -s < multipassSSHKeyDel.sh` executes a script passed via standard input;
- The script removes the default Multipass SSH key from `authorized_keys`, we will create this script in just a second;
- After this step, only our custom SSH key can be used to access the VM.

All access to the VMs will be done explicitly using:

```
ssh ubuntu@<vm-ip>
```

This is a deliberate trade-off to enforce a stricter security model.

___

###### Updated Success message with access instructions for developers

In the final `echo` we decided to **provide access commands for both VMs** `ssh ubuntu@$DB_IP` and ssh `ubuntu@$APP_IP`:

```bash
echo "======================================================"
echo "Setup complete!"
echo "Spring Boot App → http://$APP_IP:8080/employees"
echo "Access $DB_NAME VM: ssh ubuntu@$DB_IP"
echo "Access $APP_NAME VM: ssh ubuntu@$APP_IP"
echo "======================================================"
```

Explanation:
- Since multipass shell is disabled, developers need clear guidance;
- This makes access explicit, predictable, and tool-independent.

___

Your final `up.sh` script should look like this:

```bash
#!/usr/bin/env bash
set -e

# Define VM's properties
DB_NAME=db
APP_NAME=app

# Stop VMs if running
if multipass list | grep -q "^$DB_NAME"; then
  echo "Deleting $DB_NAME virtual machine"
  multipass delete "$DB_NAME" --purge
fi

if multipass list | grep -q "^$APP_NAME"; then
  echo "Deleting $APP_NAME virtual machine"
  multipass delete "$APP_NAME" --purge
fi

echo "=== Cleanup complete ==="

# If TOKEN is not set, then exit
if [ -z "$TOKEN" ]; then
  echo "ERROR: TOKEN not set"
  exit 1
fi

# If SSH_KEY_PATH is not set, then exit
if [ -z "$SSH_PUBLIC_KEY" ]; then
  echo "ERROR: SSH_PUBLIC_KEY not set"
  exit 1
fi

# Define shared directory
HOST_SHARED_DIR="$HOME/shared"
VM_SHARED_DIR="/shared"

# Ensure shared folder exists
mkdir -p "$HOST_SHARED_DIR"

# Parse SSH public key variable into the db YAML file
envsubst '$SSH_PUBLIC_KEY' < cloud-init-db.yaml > cloud-init-db.rendered.yaml

# Launch DB VM
echo "Creating "$DB_NAME" VM..."
multipass launch 22.04 \
    --name "$DB_NAME" \
    --cpus 2 \
    --memory 4G \
    --disk 10G \
    --cloud-init cloud-init-db.rendered.yaml \
    --mount "$HOST_SHARED_DIR:$VM_SHARED_DIR"

# Health checks
# Wait for the DB to report Running
echo "Waiting for $DB_NAME VM to be running..."
until [ "$(multipass info "$DB_NAME" | awk '/State/ {print $2}')" = "Running" ]; do
    sleep 1
done

# Get DB IP
DB_IP=$(multipass info "$DB_NAME" | awk '/IPv4/ {print $2; exit}')

# Run the provisioning fil
multipass exec "$DB_NAME" -- bash /usr/local/bin/provision-db.sh

# Remove the Multipass SSH Key and keep only your SSH_PUBLIC_KEY (multipass shell will NOT work after this)
multipass exec "$DB_NAME" -- bash -s < multipassSSHKeyDel.sh

echo "H2 TCP server is UP on port 9092"
echo "Database files will be in /shared (e.g. /shared/payrolldb.mv.db)"

#Parse TOKEN, DB_IP and SSH_PUBLIC_KEY variables into the APP YAML file
export DB_IP
envsubst '$TOKEN $DB_IP $SSH_PUBLIC_KEY' < cloud-init-app.yaml > cloud-init-app.rendered.yaml

# Launch App VM
echo "Creating $APP_NAME VM..."
multipass launch 22.04 \
    --name "$APP_NAME" \
    --cpus 4 \
    --memory 4G \
    --disk 5G \
    --cloud-init cloud-init-app.rendered.yaml

# Wait for the APP to report Running
echo "Waiting for $APP_NAME VM to be running..."
until [ "$(multipass info "$APP_NAME" | awk '/State/ {print $2}')" = "Running" ]; do
    sleep 1
done

# Get App IP
APP_IP=$(multipass info "$APP_NAME" | awk '/IPv4/ {print $2; exit}')

# Remove the Multipass SSH Key and keep only your SSH_PUBLIC_KEY (multipass shell will NOT work after this)
multipass exec "$APP_NAME" -- bash -s < multipassSSHKeyDel.sh

# Wait for Spring Boot to start:
echo "Waiting for Spring Boot to start..."
until curl -s "http://$APP_IP:8080/employees" >/dev/null 2>&1; do
    echo -n "."
    sleep 1
done
echo "Spring Boot is up!"

# Success messages
echo "======================================================"
echo '
              ,---------------------------,
              |  /---------------------\  |
              | |        SwITch         | |
              | |        DEVOPS         | |
              | |         CA3           | |
              | |                       | |
              | |      Part 2-alt       | |
              |  \_____________________/  |
              |___________________________|
            ,---\_____     []     _______/------,
          /         /______________\           /|
        /___________________________________ /  | ___
        |                                   |   |    )
        |  _ _ _                 [-------]  |   |   (
        |  o o o                 [-------]  |  /    _)_
        |__________________________________ |/     /  /
    /-------------------------------------/|      ( )/
  /-/-/-/-/-/-/-/-/-/-/-/-/-/-/-/-/-/-/-/ /
/-/-/-/-/-/-/-/-/-/-/-/-/-/-/-/-/-/-/-/ /
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

'
echo "======================================================"
echo "Setup complete!"
echo "Spring Boot App → http://$APP_IP:8080/employees"
echo "Access $DB_NAME VM: ssh ubuntu@$DB_IP"
echo "Access $APP_NAME VM: ssh ubuntu@$APP_IP"
echo "======================================================"
```

___

#### cloud-init configuration

To control SSH access to VMs and avoid relying on Multipass generated keys, we explicitly define the SSH configuration for the default user inside our `cloud-init` scripts:

```
users:
- name: ubuntu
  sudo: ALL=(ALL) NOPASSWD:ALL
  ssh-authorized-keys:
    - $SSH_PUBLIC_KEY
```

Explanation:
- `users:` defines one or more users that will exist inside the VM;
- `- name: ubuntu` creates a user called ubuntu. This is the default user we log in as;
- `sudo: ALL=(ALL) NOPASSWD:ALL` gives the ubuntu user passwordless sudo access, so scripts and commands that require elevated privileges can run without entering a password;
- `ssh-authorized-keys:` lists SSH public keys that are allowed to log in as this user;
- `$SSH_PUBLIC_KEY` is a placeholder that will be replaced at runtime when the file is rendered with `envsubst`.

___

This is where you should add the code in `cloud-init-db.yaml` and `cloud-init-app.yaml`:

```bash
#cloud-config

package_update: true
package_upgrade: true
packages:
  - openjdk-17-jdk
  - wget
  - net-tools
  - curl

#Add after dependencies installation
users:
  - name: ubuntu
    sudo: ALL=(ALL) NOPASSWD:ALL
    ssh-authorized-keys:
      - $SSH_PUBLIC_KEY

write_files:
  - path: /usr/local/bin/provision-db.sh
    permissions: '0755'
    owner: ubuntu:ubuntu
    content: |
      #!/usr/bin/env bash
      set -e
      
      LOG=/home/ubuntu/provision-db.log
      exec > >(tee -a $LOG) 2>&1
      ...
```

___

###### multipassSSHKeyDel.sh

This script will replace the default Multipass generated SSH key with only our custom SSH key inside the VM:

```bash
#!/bin/env bash
set -e

SSH_FILE="/home/ubuntu/.ssh/authorized_keys"

# Create a temporary file only with the added SSH key (it will be on top)
head -n 1 "$SSH_FILE" > "${SSH_FILE}.tmp"

# Substitute the authorized keys with the temporary file
mv "${SSH_FILE}.tmp" "$SSH_FILE"

# Ensure correct ownership
chown ubuntu:ubuntu "$SSH_FILE"
chmod 600 "$SSH_FILE"

# Success message
echo "Multipass ssh key removed!"
```

Explanation:
- `SSH_FILE="/home/ubuntu/.ssh/authorized_keys"` sets the path to the file storing all authorized SSH keys for the ubuntu user;
- `head -n 1 "$SSH_FILE" > "${SSH_FILE}.tmp"` keeps only the first line of the file, which corresponds to the custom SSH key we added via cloud-init. This discards the default Multipass key;
- `mv "${SSH_FILE}.tmp" "$SSH_FILE"` replaces the original file with the new one containing only our key;
- `chown ubuntu:ubuntu "$SSH_FILE"` ensures the ubuntu user owns the file;
- `chmod 600 "$SSH_FILE"` restricts access so that only the owner can read/write the key.

Before running the script, you need to make it executable so that it can actually be executed by the shell. You can do this with:

```bash
chmod +x multipassSSHKeyDel.sh
```

With this, we have successfully replaced the default Multipass SSH key with our custom key!

___

Once the SSH setup is in place, the next step is to verify that everything works as expected.

Since ours `up.sh` script automatically deletes and purges any existing VMs, we only need to run:

```
./up.sh
Deleting db virtual machine
Deleting app virtual machine
=== Cleanup complete ===
Creating db VM...
Launched: db
Mounted '/Users/vitorbarros/shared' into 'db:/shared'
Waiting for db VM to be running...
Waiting for /shared to be mounted...
/shared is mounted
Starting H2 TCP server + Web Console...
Waiting for H2 TCP server...
.Multipass ssh key removed!
          
    # DB VM: default SSH key has been removed.

H2 TCP server is UP on port 9092
Database files will be in /shared (e.g. /shared/payrolldb.mv.db)
Creating app VM...
Launched: app
Waiting for app VM to be running...
Multipass ssh key removed!           
    
    # APP VM: default SSH key has been removed.
    
Waiting for Spring Boot to start...
............Spring Boot is up!
======================================================

              ,---------------------------,
              |  /---------------------\  |
              | |        SwITch         | |
              | |        DEVOPS         | |
              | |         CA3           | |
              | |                       | |
              | |      Part 2-alt       | |
              |  \_____________________/  |
              |___________________________|
            ,---\_____     []     _______/------,
          /         /______________\           /|
        /___________________________________ /  | ___
        |                                   |   |    )
        |  _ _ _                 [-------]  |   |   (
        |  o o o                 [-------]  |  /    _)_
        |__________________________________ |/     /  /
    /-------------------------------------/|      ( )/
  /-/-/-/-/-/-/-/-/-/-/-/-/-/-/-/-/-/-/-/ /
/-/-/-/-/-/-/-/-/-/-/-/-/-/-/-/-/-/-/-/ /
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

    
======================================================
Setup complete!
Spring Boot App → http://192.168.65.110:8080/employees
Access db VM: ssh ubuntu@192.168.65.109
Access app VM: ssh ubuntu@192.168.65.110
======================================================

    #Updated Success message with access instructions
```

Now that the VMs have started successfully, let’s confirm that only our custom SSH key can be used to access them.

Because we removed the default Multipass SSH key, multipass shell will no longer work. To validate the restriction, let's attempt to use shell:

```
multipass shell db
shell failed: ssh failed to authenticate: 'Access denied for 'publickey'. Authentication that can continue: publickey'
```

Nice! This confirms the restriction is working as expected.

Now let’s connect using our custom SSH key, which should succeed:

```bash
ssh ubuntu@192.168.65.109
The authenticity of host '192.168.65.109 (192.168.65.109)' can't be established.
ED25519 key fingerprint is SHA256:Ms4Pl+OdgV4McVW5QKdBwk+0WG3sK5Xc9jAn/tMlz/I.
This key is not known by any other names.
Are you sure you want to continue connecting (yes/no/[fingerprint])? yes
Warning: Permanently added '192.168.65.109' (ED25519) to the list of known hosts.
Welcome to Ubuntu 22.04.5 LTS (GNU/Linux 5.15.0-164-generic aarch64)

 * Documentation:  https://help.ubuntu.com
 * Management:     https://landscape.canonical.com
 * Support:        https://ubuntu.com/pro

 System information as of Tue Dec 30 16:46:23 WET 2025

  System load:             0.22
  Usage of /:              25.7% of 9.52GB
  Memory usage:            9%
  Swap usage:              0%
  Processes:               105
  Users logged in:         0
  IPv4 address for enp0s1: 192.168.65.109
  IPv6 address for enp0s1: fd15:2713:ccd2:1822:5054:ff:fea8:24ab


Expanded Security Maintenance for Applications is not enabled.

0 updates can be applied immediately.

Enable ESM Apps to receive additional future security updates.
See https://ubuntu.com/esm or run: sudo pro status

New release '24.04.3 LTS' available.
Run 'do-release-upgrade' to upgrade to it.


Last login: Tue Dec 30 16:36:29 2025 from 192.168.65.1
ubuntu@db:~$ 
```

If you were able to connect, congratulations!  
This confirms that secure, key-based SSH access is working as intended. Only your custom SSH key can access the virtual machines, giving you stronger security and precise control over who is allowed to connect.

___

#### Last considerations

Multipass is a lightweight and fast tool for provisioning virtual machines, but it has some limitations when compared to Vagrant.

Limitations:
- VM IPs are dynamic, so scripts must discover and pass them at runtime;
- Multi VM orchestration isn’t automatic, startup order and health checks rely on our scripts;
- VM logs aren’t shown on the host, so we need to redirect them (e.g., provision-db.log) for debugging;
- Custom SSH keys need extra cloud-init and scripting to enforce secure access.

Key takeaways:
- Multipass makes VM creation fast and reproducible;
- Using custom SSH keys ensures secure, controlled access;
- Keeping app and database separate helps maintain clarity and stability;

___

##### Project file structure

The following structure reflects the final organization of the project:

```bash
CA3-part2-alt/
├── up.sh                          
├── multipassSSHKeyDel.sh          
├── cloud-init-db.yaml             
├── cloud-init-app.yaml            
├── cloud-init-db.rendered.yaml    
└── cloud-init-app.rendered.yaml                      
```

___

#### Summary of part 2 of CA3 - Vagrant with two VMs

With this Multipass project tutorial we:
- Orchestrated a multi-VM environment that mirrors real-world separation between application and database services;
- Automated VM lifecycle management (cleanup, creation, and startup) using a single `up.sh` script;
- Used cloud-init to provision each VM at first boot, ensuring a fully automated and reproducible setup;
- Implemented service readiness checks to guarantee that the database is available before the application starts;
- Configured shared directories to enable data persistence and host–VM file exchange;
- Allocated CPU, memory, and disk resources independently for each VM;
- Provisioned the database and Spring Boot application using VM-specific initialization logic;
- Enabled secure inter-VM communication using dynamically discovered IP addresses;
- Exposed application services to the host via the VM network without manual port forwarding;
- Secured remote access by injecting custom SSH keys via cloud-init and removing Multipass generated keys, enforcing controlled, key-based SSH access.


# Conclusion and self-evaluation

