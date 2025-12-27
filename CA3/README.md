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

The goal of Part 2 of this assignment is to use Vagrant to setup a virtual environment with two VMs to execute the Gradle version of the Building REST services with Spring application

One VM should host the Spring application (app), while the other should host the H2 database (db)

Ensure that you use custom SSH keys for a secure access



#### Design of the solution

the files created
health checks to 
use echos to help with debug

___
#### Implementation

___
##### Step 1: Configure VagrantFile 

explciar o que pretendemos com o vagrant file







___
##### Step 2: _Create provisioningDB script_



___
##### Step 3: _Create provisioningAPP script_

___
##### Step 4: Use a custom SSH key for a secure access
explain what this will allow us to do

###### SSH connections

explicar como a conecçao é feita às maquinas, o primeiro boot cria insecure key...

points:
1. as we did before, if we are managing a remote host or a fleet of remote hosts, the most common way to access them is over SSH

2. Vagrant has a single, well-known “insecure” key pair that many public boxes use for the very first SSH login

3. Since Vagrant 1.7, the default behavior is to replace that key on first boot with a freshly generated per-VM key, so the insecure key is only for the initial handshake  
   The private key is stored in the .vagrant/ directory under the project folder  
   The public key is typically uploaded to the VM during the vagrant up process to the ~/.ssh/authorized_keys file
First lest add information to our Vagrant

###### Custom SSH keys

1. Since SSH opens access to a host, misconfiguration or default installations can lead to unauthorized access  
2. Default settings are usually safe, but it’s important to know how to harden and automate SSH authentication  
3. generating custom SSH keys in Vagrant is a best practice:
- Improves overall security
- Adds flexibility for multi-VM setups 
- Enables seamless automation in development and CI workflows




lets now start by generating our custom SSH key pair
```bash
ssh-keygen -t rsa -b 4096 -f ~/.ssh/my_vagrant_key
```

- `ssh-keygen` generates SSH public/private key pairs;
- `-t rsa` specifies the key algorithm RSA public-key cryptography algorithm;
- `-b 4096` defines key lethn to bits, the bigger the number, the more cryptographic strength of the key;
- `-f ~/.ssh/my_vagrant_key` sets the file name and location for the key pair, this will create both `my_vagrant_key` a private key and `my_vagrant_key.pub` a public key;

>Note: As computing power continues to grow, cryptographic keys that were once considered strong gradually lose their security margin. While 2048-bit RSA keys are still secure today, using 4096-bit keys significantly increases the computational effort required to break the key, providing stronger long-term protection.


As we discussed, during the first `vagrant up`, Vagrant uses its default insecure key to make the initial SSH connection to the VM to 

depois deste primeiro boot e quando a conecaçao da maquina é estabelecida é possivel instalar a nossa custom ssh key que acabmos de cirar, para isto acontecer é necessario atualizar o nosso vagrantfile e subquentemente crair um script.

este codigo que iremos adicionar nao pode ser global, tem de ser especifico para cada maquina por causa da ordem de instalaçao? explicar isto melhor, mas em essencia o codigo é gual e envez de repetirmos codigo criamos um script.


ssh_setup.rb

introduçao de como iremos explciar as coisas secçao por secçao

secçao
```bash
def configure_ssh(vm, vm_name, ssh_key_path)
  # Detect if it's the first or a subsequent boots
  id_file = ".vagrant/machines/#{vm_name}/vmware_desktop/id"

  if !File.exist?(id_file)
    # First boot is allowed to use insecure key
    vm.ssh.insert_key = true
    vm.ssh.private_key_path = ["~/.vagrant.d/insecure_private_key"]
  else
    # Subsequent boots uses custom key
    # Disable Vagrant's default insecure key insertion
    vm.ssh.insert_key = false
    # Paths to the private key
    vm.ssh.private_key_path = [
      "~/.vagrant.d/insecure_private_key",
      ".vagrant/machines/#{vm_name}/vmware_desktop/private_key",
      ssh_key_path
    ]
  end
```



explicaçao

secçao
```bash
# Copy custom public SSH key to VM
  vm.vm.provision "file",
    source: "#{ssh_key_path}.pub",
    destination: "/home/vagrant/.ssh/id_rsa.pub"
```
explicaçao

secçao
```

```
explicaçao


o ficheiro final deve ser assim:
```bash
# Configures SSH keys for a Vagrant VM

def configure_ssh(vm, vm_name, ssh_key_path)
  # Detect if it's the first or a subsequent boots
  id_file = ".vagrant/machines/#{vm_name}/vmware_desktop/id"

  if !File.exist?(id_file)
    # First boot is allowed to use insecure key
    vm.ssh.insert_key = true
    vm.ssh.private_key_path = ["~/.vagrant.d/insecure_private_key"]
  else
    # Subsequent boots uses custom key
    # Disable Vagrant's default insecure key insertion
    vm.ssh.insert_key = false
    # Paths to the private key
    vm.ssh.private_key_path = [
      "~/.vagrant.d/insecure_private_key",
      ".vagrant/machines/#{vm_name}/vmware_desktop/private_key",
      ssh_key_path
    ]
  end

  # Copy custom public SSH key to VM
  vm.vm.provision "file",
    source: "#{ssh_key_path}.pub",
    destination: "/home/vagrant/.ssh/id_rsa.pub"
    
  # Set permissions/ownership
  vm.vm.provision "shell", inline: <<-SHELL
    mkdir -p /home/vagrant/.ssh
    grep -qxF "$(cat /home/vagrant/.ssh/id_rsa.pub)" /home/vagrant/.ssh/authorized_keys || \
      cat /home/vagrant/.ssh/id_rsa.pub >> /home/vagrant/.ssh/authorized_keys
    chown -R vagrant:vagrant /home/vagrant/.ssh
    chmod 700 /home/vagrant/.ssh
    chmod 600 /home/vagrant/.ssh/authorized_keys
  SHELL
end
```

explicar o que acontece por ordem, mas resumido
- .
- .

mostramos o boot da maquina e como usa uma insecura na primeira vez

podemos apoenas fazer reload 
```
vagrant reload --provision
```
ou para ter certezas podemos destruir a maquina

```
vagrant halt
vagrant up
```

mostrar como usa a nossa custom key
```

```

falar do commando para fazer coneçao ssh à vm com a nossa custom key, se falhar é pq nao esta confugirada corretamente
```
ssh -i ~/.ssh/my_vagrant_key -p <port> vagrant@<machine_ip>
```


explicaçao

o meu comando e output
```

```






___
#### Last considerations

___
#### Summary of part 1 of CA3 - Vagrant with two VMs

___

# Chapter 2 - An overview of alternative virtualization tools

introduction

## Alternative virtualization tools compared to Vagrant

explain how there aren't many options capable of execution

### Multipass

talk about the limitations of the tool, like application connection with browser

### Terraform + AWS

### Lume CTL

___
## Situations where virtualization tools might be used

___
## Design of solutions with alternative virtualization tools

### Lume CTL

### 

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



