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
    - [Infrasctructure as Code (IaC)] ()
    - [Virtual Machine Manager] ()
    - [Summary of benefits] ()
- [Chapter 1 - Vagrant](#chapter-1---gradle)
    - [Vagrant](#gradle)
        - [Installing and Setting up Vagrant](#before-everything---installing-and-setting-up-git)
        - [Vagrantfile](#before-everything---installing-and-setting-up-git)
            - [Additional scripts](#before-everything---installing-and-setting-up-git)
        - [Main Vagrant commands](#main-gradle-tasks)
        - [Installing and setting up vagrant](#core-gradle-tasks)
        - [A typical Vagrant project layout]()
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
- [Chapter 3 - Multipass](#chapter-1---gradle)
    - [Multipass](#)
        - [Before everything - Installing and Setting up Multipass](#before-everything---installing-and-setting-up-git)
            - [Installing UTM](#core-gradle-tasks)
        - [Main Multipass commands](#main-gradle-tasks)
            - [](#core-gradle-tasks)
    - [Using Multipass to set up a virtualized development environment in one VM](#implementing-new-functionalities-on-a-gradle-build)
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
    - [Summary of part 1 of CA3 - Multipass with one VM](#summary-of-part-1-of-ca2---gradle)
- [Conclusion and self-evaluation](#conclusion-and-self-evaluation)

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

## What it Vagrant?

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

---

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

---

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

This is how a typycal Shell provisioning block would look like inside a Vagrantfile:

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

#### Access and interaction

These commands give us easy access to the VM:

- `vagrant ssh`:
  - SSH into the VM with no credentials needed;
- `vagrant ssh-config`:
  - prints SSH configuration, which is useful for external SSH clients.

#### Provisioning and configuration

To run or update the provisioning:

- `vagrant provision`:
  - runs the provisioners again without restarting the VM;
- `vagrant validate`:
  - checks the `Vagrantfile` for any syntax and configuration errors.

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

#### Status and environment info

To check the local and global status of our VMs:

- `vagrant status`:
  - shows the state of VMs in the current directory;
- `vagrant global-status`:
  - lists all Vagrant VMs on our machine;
- `vagrant version`:
  - shows Vagrant version and installed plugins.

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

### Initial Setup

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

##### Setting up a shared folder between host and VM

Ensuring that H2 saves the database data on disk in a predefined directory will not guarantee persistence by itself. We still need to ensure that a shared folder between the host and VM exists.

And... that's Vagrant's job! In the Vagrantfile we can define the name and location of our shared directory between the host and VM:

```bash
config.vm.synced_folder "./shared", "/shared"
```

It's important to note that VMware's Vagrant provider sets up the shared folder in the created virtual machines but **does not** automatically create the shared host folder if it's missing. For that we simply need to create it before initializing the VMs, as it was defined in the Vagrantfile:

```
mkdir -p ./shared
```

With this configuration we defined a directory name "shared" in the working directory of Vagrant (located in our host machine), and another directory named "shared" located in the root directory of the VM. 

This gave us both the needed configurations and infrastructure for our Spring Boot app's database persistence!

___

#### Step 4: _Provisioning and dependency installation_

#### Step 5: _Repository management inside the VM_

#### Step 6: _Build and execution of applications_

### Last consideration

LACK OF GUI - falar disto

### Summary of part 1 of CA3 - Vagrant
