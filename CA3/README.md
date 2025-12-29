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
- [Chapter 3 - Multipass](#chapter-3---multipass)
    - [What is Multipass?](#what-is-multipass)
    - [How does Multipass work?](#how-does-multipass-work)
        - [YAML configuration file](#yaml-configuration-file)
    - [Main Multipass commands](#main-multipass-commands)
    - [Installing and setting up Multipass](#installing-and-setting-up-multipass)
    - [A typical Multipass project layout](#a-typical-multipass-project-layout)
    - [Using Multipass to set up a virtualized development environment in one VM](#using-multipass-to-set-up-a-virtualized-development-environment-in-one-vm)
        - [Initial setup](#initial-setup-1)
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

# Chapter 2

# Chapter 3 - Multipass

Let’s now explore our alternative solution! For this class assignment, we opted for Canonical's Multipass as our alternative virtual machine manager.

We will be using Multipass to achieve the objectives proposed in both parts of this assignment, highlighting any limitation we might encounter along the way.

## What is Multipass?

Multipass is a lightweight VM manager designed to launch and manage Linux Ubuntu instances with minimal configuration. Unlike traditional VM managers, Multipass comes bundled with a lightweight hypervisor driver (e.g., HyperKit on macOS, Hyper-V on Windows, or KVM on Linux), so we don’t need to install a separate hypervisor manually.

The main goal of Multipass is to provide **quick, isolated, and reproducible Linux environments** for development and testing. We can launch an Ubuntu VM with a single command, manage its lifecycle, and run scripts inside it, all without worrying about low-level VM configurations.

It is particularly useful for testing software in a clean Ubuntu environment or for running Linux-only applications on macOS or Windows.

---

### Quick Comparison: Vagrant vs Multipass

| Feature | Vagrant | Multipass                                                                     |
|---------|---------|-------------------------------------------------------------------------------|
| Primary focus | Multi-VM environments, reproducible setups, provisioning | Quick Ubuntu VMs for development/testing                                      |
| Configuration | Vagrantfile (IaC) | Command-line options / YAML (limited IaC)                                     |
| Hypervisor | External provider required (VirtualBox, VMware, Hyper-V, etc.) | Built-in lightweight hypervisor (HyperKit, Hyper-V, KVM)                      |
| OS support | Any OS supported by box | Ubuntu only                                                                   |
| Provisioning | Extensive: shell, Ansible, Puppet, Chef, Docker, etc. | Limited: shell scripts only                                                   |
| Ease of use | Medium (more setup) | Very easy (launch with a single command)                                      |
| Best for | Complex multi-VM environments | Quick, isolated Ubuntu instances; multiple VMs possible but less feature-rich |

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

# Conclusion and self-evaluation

