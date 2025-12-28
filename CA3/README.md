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
- [Before everything - What is virtualization?]()
    - [Infrasctructure as Code (IaC)]()
    - [Virtual Machine Manager]()
    - [Summary of benefits]()
- [Chapter 1 - Vagrant]()
    - [Vagrant]()
        - [Installing and Setting up Vagrant]()
        - [Vagrantfile]()
            - [Additional scripts]()
        - [Main Vagrant commands]()
            - []()
    - [Using Vagrant to set up a virtualized development environment in one VM]()
        - [Analysis of the problem](#analysis-of-the-problem)
        - [Design of the solution](#design-of-the-solution)
        - [Implementation](#implementation)
            - [#Step 1: ]()
            - [#Step 2: ]()
            - [#Step 3: ]()
            - [#Step 4: ]()
            - [#Step 5: ]()
        - [Last considerations](#last-considerations)
            - []()
            - []()
    - [Summary of part 1 of CA3 - Vagrant with one VM]()
- [Chapter 2 - An overview of alternative virtualization tools]()
    - [Alternative virtualization tools compared to Vagrant]()
        - []()
        - []()
        - []()
    - [Situations where virtualization tools might be used](#situations-where-build-tools-might-be-used)
    - [Design of solutions with alternative virtualization tools]()
        - []()
        - []()
        - []()
- [Chapter 3 - LUME]()
    - [LUME]()
        - [Before everything - Installing and Setting up LUME]()
        - [Main LUME commands]()
            - []()
    - [Using LUME to set up a virtualized development environment in one VM]()
        - [Analysis of the problem]()
        - [Design of the solution]()
        - [Implementation]()
            - [#Step 1: ]()
            - [#Step 2: ]()
            - [#Step 3: ]()
            - [#Step 4: ]()
            - [#Step 5: ]()
        - [Last considerations]()
            - []()
            - []()
    - [Summary of part 1 of CA3 - LUME with one VM]()
- [Conclusion and self-evaluation](#conclusion-and-self-evaluation)

# Before everything - What is virtualization?

Very succintly, virtualization is a technology that allows one physical computer (a host), to run multiple isolated virtual machines (guests), effectivily behaving like a separate computer with it' own CPU, memory, storage, network and operating system. Virtualization abstracts physical hardware into software-based resources, and this abstraction allows for different operating systems to co-exist safely on the same machine.

So, why is this so important in software development? 

Well, the main point is the **isolation** between the different VM's. Imagine we are developing a new piece of software and that crashed our own operational system. Uh-oh! Now we don't really have a computer to work on anymore!

Instead, what if we created a safe, fully isolated virtual machine for some new wacky features of a piece of software that we are developing and that could completely obliterate our OS? Well, we would only lose a virtual machine in the process and our own host system would be left completely untouched!

There are other advantages of course, to test our applications in different OSes, we don't really need to physically have differente machines running Windows, Linux, etc. We can just virtualize all the systems that we want inside one host machine! Also, it's really easy to snapshot the current state of one of those virtual machines and transfer it to another host machine.

At the center of this technology there is an **hypervisor**.

An hypervisor is a software that runs on the host, creates and manages virtual machines, allocates hardware resources to each virtual machine and ensures isolation between virtual machines.

There are two types of virtualization: Bare-metal and Hosted. Bare-metal runs directly on hardware and there is no host OS, whereas the hosted type runs on top of a host OS. We will be using the latter for the making of this assignment.

Virtualization brings a lot of flexibility and, as we have seen, we can scale the number and type of VMs to fit our projects needs. 

Now imagine that you need to individually source all the necessary installation files for each new VM, make sure that all the tools needed for the development of your software are installed and that all the necessary network parameters are properly set inside each individual machine. Since virtualization by itself is manual by default (we need to click and type away to set the things that we need), we can conclude that this could quickly become a very labourious task.

That is why in Devops we treat...

___

### Infrastrucure as Code (IaC)

IaC means that infrasctructure (such as VMs, networks, storage, users and software) should be defined by using code and configuration files (not manual steps), to guarantee dependable, reproducible results every time we run them.

In this assignment's case, we will be using virtual machine managers, which essetialy are IaC tools focused on virtual machines.

___

### Virtual Machine Managers

A VM manager is a tool that help us to define, create, configure and control virtual machine environments in an automated and repeatable way.

So, instead of manually create a VM with a GUI, choosing the hardware attributes, installing the OS, configure networks and install all the addition software we require, we can **describe** the entire VM environment in a configuration file, and the tool will take care of building it and manage it for us.

The "code" in Infrastrucutre as Code for this tool will mostly be text configuration files (written in several different languages, such as YAML, HCL, Ruby DSL, etc) that can be version controlled (ex. Git) and that are reviewable, reproducible and auditable.

Thus, a VM manager is resposible for managing the:

- Definition of the VM:
  - OS;
  - CPU, RAM, disk;
  - VM Provider (VMware, VirtualBox, UTM, cloud, etc).
- Provisioning:
  - Install software (JDK, git, build tools, databases, etc);
  - Install dependencies;
  - Copy configuration files;
  - Set environment variables;
  - Run scripts on first boot.
- Networking:
  - Private/public networks;
  - Port forwarding;
  - Acess from host or other VMs.
- Shared resources:
  - Shared folders (between host and vm);
  - Persistent storage;
  - File syncronization.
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

Now that are more familiar with what virtualization and a virtual machine managers are, let's move on to our first tool!

<hr style="height:2px; background-color:navajowhite;">

# Chapter 1 - Vagrant

## What it Vagrant?

Vagrant is a virtual machine environment manager that was designed to create and manage reproducible environments by using IaC principles. It allows us to define an entire virtual machine setup in a single configuration file (the Vagrantfile), and then create and manage the lifecycle of that enviroment with the use of simple commands.

The ultimate goal is to end the "it works on my machine!" type of problems, by making sure that every VM is configured **as code** and thus resulting in the exact same enviroment for everyone.

___

### How does Vagrant work?

It was stated in the [before everything](#before-everything---what-is-virtualization) section of this document that a VM manager does not do virtualization by itself, and that it **always** needs a hypervisor in order to work.

So, the main role of a VM manager is **orchestration**. It will orchestrate VMs by using an existing hypervisor, pulling its strings to configure VMs to our exact needs.

So, to sum it up, here's the flow of things:

```
Vagrant -> Hypervisor (VMware/VirtualBox/UTM) -> Virtual Machine
```
___

### Vagrantfile

The Vagrant file is the core of Vagrant. It's a configuration file, written in a Ruby-based DSL, that fully defines the VM environment with:

- a provider, that defines:
  - the base OS (box);
  - CPU and Memory;
- Networking
- Shared folders;
- Provisioning steps.

This file is at the heart of this IaC process. The Vagrantfile has a declarative intent. This way, it guarantees full reproducibility, can be version controlled (which is awesome for development), it serves as the documentation of the environment and is portable across machines.

Let's take a closer look to some of the attributes this file defines:

___

#### Boxes

A Box is a preconfigured base image used to create a virtual machine. 

It contains:

- an operating system;
- minimal system configurations;
- Vagrant-specific optimizations (SSH user nad keys).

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

We took a look at the *providers*, and now we will dwelve into the *provisioning*.

Provisioning defines how software and configuration are installed inside the VM, once its created.

We typycally need to setup everything that we need for our projects and apps to run, by:

- installing packages (Git, Gradle, JDK, etc);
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

We can also setup private networks, either by a fixed IP or by DHCP:

```
config.vm.network "private_network", ip: "192.168.56.10"
config.vm.network "private_network", type: "dhcp"
```

This way we can have stable IPs for services or databases.

Or, we can set public networks, to bridge the VM to the physical world:

```
config.vm.network "public_network"
```

Network configuration is extremely important, as it allows communication between the host and the VM, supports multi-VM setups and provides realistic test environments.

___

#### Shared Folders

Lastly, we can setup shared folders between our host and vm, allowing files and directories to be synchronized between guest and host.

Shared folders are extremely handy, as the allow us to:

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

Lets sum things up! The Vagrantfile is the central configuration file in Vagrant that defines a virtual machine environment as code. 

It specifies the base operating system (box), VM resources like CPU and memory, provider settings for hypervisors, networking options such as port forwarding or private networks, shared folders to synchronize files between host and VM, and provisioning steps to install and configure software automatically. 

By consolidating all of these aspects into a single, version-controlled file, the Vagrantfile enables reproducible, consistent, and automated VM environments, making development and testing setups portable and reliable across different machines.

Now, that we know the heart of Vagrant, let's look at its main commands:

___

### Main Vagrant commands

Now that we roughly know what Vagrant **is**, lets check what it can **do**.

Vagrant includes commands for different types of environment management tasks:

#### Environment lifecylce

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
  - checks the `Vagrantfile` for any synthax and configuration errors.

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

### Installing and setting up vagrant






___
## Using Vagrant to setup a virtual environment with two VMs


explicar que o comandos podem ser usamos para maquinas especificas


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
1. `Vagrantfile` setup and VM definition:
   1. Set up two VMs: one for the Spring Boot application (app) and one for the H2 database (db), allocating sufficient CPU, memory, and disk resources to ensure smooth operation;
   2. Configure private networking and port forwarding to allow both internal VM communication and external access from the host machine;
   3. Introduce health checks so that the application VM only starts after the database VM is fully up and ready, guaranteeing reliable connectivity.
2. Database VM provisioning:
   1. Create `provisioningDB` script;
   2. Automate the installation of dependencies and setup of the H2 database; 
   3. Start the database in server mode and confirm that it is ready to accept connections.
3. Application VM provisioning:
   1. Create `provisioningDB` script; 
   2. Automate the installation of dependencies for the application VM; 
   3. Clone or update the project repository, ensure correct environment configuration, and start the Spring Boot application only after the database is ready.
4. Secure SSH access configuration with custom SSH keys:
  - Generate a secure SSH key pair and store its path in an environment variable for easy reuse;
  - Update the `Vagrantfile` to configure SSH access for each VM, replacing default keys with the custom key;
  - Create the `ssh_setup.rb` script to manage the provisioning of the custom key access for all VMs.

Having outlined the strategy, our focus now shifts to implement the proposed solution.
___
#### Implementation

##### Step 1: _Vagrantfile setup and VM definition_ 

explciar o que pretendemos com o vagrant file

```bash
Vagrant.configure("2") do |config|
  # Base box
  config.vm.box = "bento/ubuntu-22.04"
```

VM db
```bash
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

```bash
db.vm.network "forwarded_port", guest: 8082, host: 8082, auto_correct: true
    db.vm.synced_folder "./shared", "/shared"
    db.vm.provision "shell", path: "provisioningDB.sh"
  end
```

VM app
```bash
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

```bash
app.vm.network "forwarded_port", guest: 8080, host: 8080
app.vm.provision "shell", path: "provisioningAPP.sh", env: { "TOKEN" => ENV["TOKEN"] }
end
```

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


___
##### Step 2: _Database VM provisioning_



___
##### Step 3: _Application VM provisioning_


___
##### Step 4: _Secure SSH access configuration with custom SSH keys_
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
- `-b 4096` defines key lethn to bits, the bigger the number, the more cryptographic strength of the key;
- `-f ~/.ssh/my_vagrant_key` sets the file name and location for the key pair, this will create both `my_vagrant_key` a private key and `my_vagrant_key.pub` a public key;

>Note: As computing power continues to grow, cryptographic keys that were once considered strong gradually lose their security margin. While 2048-bit RSA keys are still secure today, using 4096-bit keys significantly increases the computational effort required to break the key, providing stronger long-term protection.

Next, we’ll set an environment variable with the absolute path to our custom SSH key. This lets Vagrant reference the key during provisioning, allowing any developer to run the project without modifying the `Vagrantfile`.

To create the environment variable, we recommend you to revisit the **BLABLABLA** to ensure the path is set correctly for Vagrant.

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

Finally, lets make the file executable.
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
f you see this error, it means that the VM started successfully, but Vagrant was unable to authenticate over SSH. In this case, you should verify that your SSH keys and configuration files are correct.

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
#### Summary of part 1 of CA3 - Vagrant with two VMs



___

# Chapter 2 - An overview of alternative virtualization tools

introduction

## Alternative virtualization tools compared to Vagrant

explain how there aren't many options capable of execution

tipos diferentes de alternativas

___
### Multipass
Multipass is a command-line tool developed by Canonical for quickly create and manage full Linux virtual machines on Windows, macOS, and Linux. It provides real, isolated VMs without complex hypervisor configuration and supports resource allocation (CPU, memory, disk), basic networking, snapshots, and cloud-init for simple provisioning. Its main goal is to offer ready-to-use Linux environments with minimal setup.

When compared to Vagrant, Multipass takes a much simpler and more direct approach. Vagrant is built around a declarative Vagrantfile and supports multiple hypervisors, advanced provisioning, and multi-VM environments. Multipass, on the other hand, is more procedural: we launch a VM, connect to it, and configure it as needed. This makes Multipass faster to use, but less suited for complex setups involving many machines.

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

Comparing virtualization features both tools use full virtualization with isolated VMs. Terraform requires explicit setup but offers full control. Multi-VM orchestration is stronger in Terraform, and its flexibility depends on the provider: local providers act like Vagrant, while cloud providers enable scalable environments. Terraform is a practical choice for automated, reproducible, and potentially cloud-based VM workflows, though it requires more setup and learning.
___
### Lume CTL

Lume is a lightweight, command-line interface (CLI) virtualization tool that offers a more direct way to work with full virtual machines, instead of relying on a single, high-level virtualization framework. It relies on the host system’s native virtualization capabilities and provides direct control over the VM lifecycle.

The main difference between Lume and Vagrant is how much abstraction it provides. Vagrant is designed to hide most of the complexity of virtualization. Using a declarative `Vagrantfile` and preconfigured boxes, it creates virtual machines that are immediately ready to use, which makes it very convenient for fast and reproducible development environments.  

Lume, in contrast, treats virtual machines as real, independent systems, similar to creating a VM manually in a hypervisor. Users define CPU, memory, disk, and may handle the initial OS setup. This requires more involvement but gives greater transparency and control, ideal for learning, testing, or precise system configuration.

This setup isn’t always required, as Lume supports pre-made VM images, letting users create machines quickly without manually installing an OS. This enables a workflow similar to Vagrant’s ready-to-run model while retaining Lume’s transparent virtualization approach. 

From a virtualization perspective, both tools use full virtualization with isolated VMs. Vagrant offers broader platform support and stronger orchestration, while Lume emphasizes simplicity, speed, and tight host integration, making it a practical alternative for workflows that value direct control and clarity.

___
### VMware workshop


___
### Plumi

___
## Situations where virtualization tools might be used

___
## Design of solutions with alternative virtualization tools

### Lume CTL

But as a downside pre-made VM images unable the use o shared files, unless there's one with the option already created.

___
### Multipass

talk about the limitations of the tool, like application connection with browser


### 

___
# Chapter 3 - LUME

### Installing and Setting up LUME

lume installation

boxes



### Main LUME commands

### Analysis of the problem

### Design of the solution
 
### Implementation

### Step 1: 



