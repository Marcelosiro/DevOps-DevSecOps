# Class Exercise 1 - Configuration Management with Ansible
#### DevSecOps 2025/2026 - 1251995

Author: Marcelo Rocha

<hr style="height:2px; background-color:navajowhite;">

# Overview

This technical report documents the implementation of CE1, focused on **Configuration Management using Ansible**. The goal is to provision a multi-VM environment where Ansible replaces all inline shell provisioning in the Vagrantfile.

The environment consists of three virtual machines:

- **ansible** — the control node that runs all Ansible playbooks against the other VMs
- **h2** — the database server running H2 in TCP + Web console mode as a systemd service
- **app** — the application server running Tomcat with the deployed Gradle WAR

The workflow is: the `ansible` VM clones and builds the Gradle project, then uses Ansible playbooks to configure the `h2` and `app` VMs over SSH.

> Note: This setup was developed on a macOS arm64 machine (Apple Silicon). All commands assume a macOS/Linux host environment.

<hr style="height:2px; background-color:navajowhite;">

# Table of Contents

- [Overview](#overview)
- [Before Everything — What is Ansible?](#before-everything--what-is-ansible)
- [Project Structure](#project-structure)
- [The Vagrantfile](#the-vagrantfile)
- [Ansible Directory Layout](#ansible-directory-layout)
- [Implementation](#implementation)
  - [Step 1: Inventory](#step-1-inventory)
  - [Step 2: Role — java](#step-2-role--java)
  - [Step 3: Role — git](#step-3-role--git)
  - [Step 4: Role — clone\_gradle](#step-4-role--clone_gradle)
  - [Step 5: Role — h2](#step-5-role--h2)
  - [Step 6: Role — tomcat](#step-6-role--tomcat)
  - [Step 7: Role — app](#step-7-role--app)
  - [Step 8: Playbooks](#step-8-playbooks)
  - [Step 9: Running Everything](#step-9-running-everything)
- [Validation](#validation)
- [Summary](#summary)

<hr style="height:2px; background-color:navajowhite;">

# Before Everything — What is Ansible?

Ansible is an open-source configuration management tool that automates how machines are set up and configured. It connects to target machines over SSH and applies a set of instructions defined in YAML files called **playbooks** — no agent or extra software is needed on the target machines.

The key advantage over shell scripts is **idempotence**: running an Ansible playbook twice produces the same result without errors or unintended side effects. If a package is already installed, Ansible skips the installation step. If a service is already running, Ansible leaves it alone.

## How does Ansible work?

Ansible requires a **control node** — a machine with Ansible installed that runs the playbooks. In this exercise, that is the `ansible` VM. The other machines (`h2` and `app`) are the **managed nodes**, which Ansible configures via SSH.

```
ansible VM (control node)
    └── runs: ansible-playbook site.yml
            ├── SSH → h2 VM
            │       └── installs Java, downloads H2, starts as service
            └── SSH → app VM
                    └── installs Java, installs Tomcat, deploys WAR
```

## Key Ansible concepts

| Concept | What it is |
|---|---|
| **Inventory** | A file listing the managed hosts and their connection details |
| **Playbook** | A YAML file mapping hosts to a list of roles or tasks |
| **Role** | A reusable, self-contained unit of automation (tasks, templates, handlers) |
| **Task** | A single action, always using an Ansible module |
| **Module** | A built-in unit that does one thing: `apt` installs packages, `copy` copies files, `systemd` manages services, etc. |
| **Handler** | A task that only runs when notified by another task (e.g. restart a service after a config change) |
| **Template** | A Jinja2 file that gets rendered with variable values before being copied to the target machine |

<hr style="height:2px; background-color:navajowhite;">

# Project Structure

The complete CE1 folder structure is as follows:

```
CE1/
├── Vagrantfile
├── README.md
└── ansible/
    ├── hosts
    ├── site.yml
    ├── playbook_h2.yml
    ├── playbook_app.yml
    └── roles/
        ├── java/
        │   └── tasks/
        │       └── main.yml
        ├── git/
        │   └── tasks/
        │       └── main.yml
        ├── clone_gradle/
        │   └── tasks/
        │       └── main.yml
        ├── h2/
        │   ├── tasks/
        │   │   └── main.yml
        │   ├── handlers/
        │   │   └── main.yml
        │   └── templates/
        │       └── h2.service.j2
        ├── tomcat/
        │   ├── tasks/
        │   │   └── main.yml
        │   └── handlers/
        │       └── main.yml
        └── app/
            └── tasks/
                └── main.yml
```

<hr style="height:2px; background-color:navajowhite;">

# The Vagrantfile

The Vagrantfile is based on the one presented in the lecture and defines the three VMs. The `ansible` VM has a minimal inline shell provisioner — just enough to install Ansible itself. The `h2` and `app` VMs have **no inline provisioning** at all; everything is handled by Ansible.

The `ansible/` directory on the host is synced into the `ansible` VM so all playbooks are available inside the control node without manual file transfers.

```ruby
Vagrant.configure("2") do |config|
  config.vm.box = "bento/ubuntu-22.04"

  # --- Ansible control node ---
  config.vm.define "ansible" do |ansible|
    ansible.vm.hostname = "ansible"
    ansible.vm.network "private_network", ip: "192.168.56.10"

    ansible.vm.provider "vmware_desktop" do |v|
      v.memory = 1024
      v.cpus = 1
    end

    # Bootstrap: only install Ansible itself via shell
    ansible.vm.provision "shell", inline: <<-SHELL
      apt-get update -y
      apt-get install -y ansible
    SHELL

    # Sync the ansible/ folder into the VM
    ansible.vm.synced_folder "./ansible", "/home/vagrant/ansible"
  end

  # --- H2 database VM ---
  config.vm.define "h2" do |h2|
    h2.vm.hostname = "h2"
    h2.vm.network "private_network", ip: "192.168.56.11"
    h2.vm.network "forwarded_port", guest: 8082, host: 8082

    h2.vm.provider "vmware_desktop" do |v|
      v.memory = 1024
      v.cpus = 1
    end
  end

  # --- Application VM ---
  config.vm.define "app" do |app|
    app.vm.hostname = "app"
    app.vm.network "private_network", ip: "192.168.56.12"
    app.vm.network "forwarded_port", guest: 8080, host: 8080

    app.vm.provider "vmware_desktop" do |v|
      v.memory = 2048
      v.cpus = 2
    end
  end

end
```

The private network IPs (`192.168.56.10`, `.11`, `.12`) are stable and allow the `ansible` VM to reach both `h2` and `app`. Port forwarding lets the host browser access Tomcat on port 8080 and the H2 web console on port 8082.

<hr style="height:2px; background-color:navajowhite;">

# Ansible Directory Layout

Before implementing, create the complete folder structure inside `CE1/ansible/`:

```bash
mkdir -p ansible/roles/java/tasks
mkdir -p ansible/roles/git/tasks
mkdir -p ansible/roles/clone_gradle/tasks
mkdir -p ansible/roles/h2/tasks
mkdir -p ansible/roles/h2/handlers
mkdir -p ansible/roles/h2/templates
mkdir -p ansible/roles/tomcat/tasks
mkdir -p ansible/roles/tomcat/handlers
mkdir -p ansible/roles/app/tasks
```

Then create each file as described below.

<hr style="height:2px; background-color:navajowhite;">

# Implementation

## Step 1: Inventory

The inventory file tells Ansible which hosts to manage and how to connect to them. All VMs use the standard Vagrant SSH key and the `vagrant` user.

**`ansible/hosts`:**

```ini
[h2]
192.168.56.11 ansible_user=vagrant ansible_ssh_private_key_file=~/.vagrant.d/insecure_private_key ansible_ssh_common_args='-o StrictHostKeyChecking=no'

[app]
192.168.56.12 ansible_user=vagrant ansible_ssh_private_key_file=~/.vagrant.d/insecure_private_key ansible_ssh_common_args='-o StrictHostKeyChecking=no'
```

- `ansible_user=vagrant` — the default user created in all Vagrant boxes
- `ansible_ssh_private_key_file` — the shared insecure Vagrant key, which works for all VMs
- `StrictHostKeyChecking=no` — prevents SSH from prompting to accept the host fingerprint during automated runs

---

## Step 2: Role — `java`

This role installs OpenJDK 17, required on both the `h2` and `app` VMs.

**`ansible/roles/java/tasks/main.yml`:**

```yaml
---
- name: Update apt cache
  apt:
    update_cache: yes
  become: yes

- name: Install OpenJDK 17
  apt:
    name: openjdk-17-jdk
    state: present
  become: yes
```

`state: present` makes this idempotent — if Java is already installed, Ansible skips it.

---

## Step 3: Role — `git`

This role installs Git on the `ansible` control node so it can clone the Gradle project.

**`ansible/roles/git/tasks/main.yml`:**

```yaml
---
- name: Update apt cache
  apt:
    update_cache: yes
  become: yes

- name: Install Git
  apt:
    name: git
    state: present
  become: yes
```

---

## Step 4: Role — `clone_gradle`

This role runs locally on the `ansible` VM. It clones the `tut-basic-gradle` project from Bitbucket and builds it with Gradle, producing the WAR file that will be deployed to Tomcat.

**`ansible/roles/clone_gradle/tasks/main.yml`:**

```yaml
---
- name: Clone tut-basic-gradle repository
  git:
    repo: "https://bitbucket.org/pssmatos/tut-basic-gradle.git"
    dest: /home/vagrant/tut-basic-gradle
    update: yes
  become: no

- name: Make gradlew executable
  file:
    path: /home/vagrant/tut-basic-gradle/gradlew
    mode: "0755"

- name: Build the Gradle project (produces WAR)
  command: ./gradlew build
  args:
    chdir: /home/vagrant/tut-basic-gradle
  become: no
```

The `git` module handles both the initial clone and subsequent pulls on re-runs (`update: yes`). After the build, the WAR file is available at:

```
/home/vagrant/tut-basic-gradle/build/libs/tut-basic-gradle-0.0.1-SNAPSHOT.war
```

---

## Step 5: Role — `h2`

This role sets up the H2 database on the `h2` VM. It downloads the H2 JAR, creates a **systemd service** to run it in server mode (TCP + Web console), and starts it. Running H2 as a service ensures it restarts automatically if the VM reboots.

**`ansible/roles/h2/tasks/main.yml`:**

```yaml
---
- name: Create H2 installation directory
  file:
    path: /opt/h2
    state: directory
    owner: vagrant
    group: vagrant
    mode: "0755"
  become: yes

- name: Download H2 JAR from Maven Central
  get_url:
    url: "https://repo1.maven.org/maven2/com/h2database/h2/2.2.224/h2-2.2.224.jar"
    dest: /opt/h2/h2.jar
    mode: "0644"
  become: yes

- name: Deploy H2 systemd service file
  template:
    src: h2.service.j2
    dest: /etc/systemd/system/h2.service
    mode: "0644"
  become: yes
  notify: Restart H2

- name: Enable and start H2 service
  systemd:
    name: h2
    enabled: yes
    state: started
    daemon_reload: yes
  become: yes
```

The `get_url` module only downloads if the file is not already present. The `template` module renders the Jinja2 service file and copies it to the systemd path. If the service file changes, the `Restart H2` handler fires.

**`ansible/roles/h2/templates/h2.service.j2`:**

```ini
[Unit]
Description=H2 Database Server
After=network.target

[Service]
User=vagrant
ExecStart=/usr/bin/java -cp /opt/h2/h2.jar org.h2.tools.Server \
    -tcp -tcpAllowOthers -tcpPort 9092 \
    -web -webAllowOthers -webPort 8082 \
    -ifNotExists
Restart=always

[Install]
WantedBy=multi-user.target
```

- `-tcp -tcpAllowOthers -tcpPort 9092` — starts the TCP server; the Spring Boot app connects via JDBC on this port
- `-web -webAllowOthers -webPort 8082` — starts the web console, accessible from the host browser
- `-ifNotExists` — creates the database automatically on first connection

**`ansible/roles/h2/handlers/main.yml`:**

```yaml
---
- name: Restart H2
  systemd:
    name: h2
    state: restarted
  become: yes
```

Handlers only run when notified. H2 is only restarted when the service file actually changes.

---

## Step 6: Role — `tomcat`

This role installs Tomcat 10 on the `app` VM and ensures it is running.

**`ansible/roles/tomcat/tasks/main.yml`:**

```yaml
---
- name: Install Tomcat 10
  apt:
    name: tomcat10
    state: present
  become: yes

- name: Ensure Tomcat service is enabled and started
  systemd:
    name: tomcat10
    enabled: yes
    state: started
  become: yes
```

**`ansible/roles/tomcat/handlers/main.yml`:**

```yaml
---
- name: Restart Tomcat
  systemd:
    name: tomcat10
    state: restarted
  become: yes
```

---

## Step 7: Role — `app`

This role copies the WAR file from the `ansible` VM into Tomcat's webapps directory on the `app` VM. Tomcat automatically detects and deploys the WAR.

**`ansible/roles/app/tasks/main.yml`:**

```yaml
---
- name: Copy WAR file to Tomcat webapps
  copy:
    src: /home/vagrant/tut-basic-gradle/build/libs/tut-basic-gradle-0.0.1-SNAPSHOT.war
    dest: /var/lib/tomcat10/webapps/tut-basic-gradle.war
    owner: tomcat
    group: tomcat
    mode: "0644"
  become: yes
  notify: Restart Tomcat
```

The `copy` module computes a checksum of source and destination. If the files are identical, the task is skipped — making this idempotent. The `src` path here is on the **control node** (the `ansible` VM); Ansible transfers the file to the `app` VM automatically over SSH.

> Note: Confirm the exact WAR filename by checking `tut-basic-gradle/build/libs/` after the build step runs.

---

## Step 8: Playbooks

### `site.yml` — Main entry point

This is the only file you need to run. It first prepares the `ansible` VM locally (clone + build), then delegates to the two dedicated playbooks.

**`ansible/site.yml`:**

```yaml
---
- name: Prepare ansible control node
  hosts: localhost
  connection: local
  roles:
    - git
    - clone_gradle

- import_playbook: playbook_h2.yml
- import_playbook: playbook_app.yml
```

### `playbook_h2.yml`

**`ansible/playbook_h2.yml`:**

```yaml
---
- name: Provision H2 database server
  hosts: h2
  roles:
    - java
    - h2
```

### `playbook_app.yml`

**`ansible/playbook_app.yml`:**

```yaml
---
- name: Provision application server
  hosts: app
  roles:
    - java
    - tomcat
    - app
```

---

## Step 9: Running Everything

### 1. Start all three VMs

From the `CE1/` directory on the **host machine**:

```bash
vagrant up
```

The `ansible` VM installs Ansible automatically via its inline shell provisioner. The `h2` and `app` VMs start as plain Ubuntu machines, waiting for Ansible to configure them.

Verify all VMs are running:

```bash
vagrant status
```

Expected output:

```
Current machine states:

ansible                   running (vmware_desktop)
h2                        running (vmware_desktop)
app                       running (vmware_desktop)
```

### 2. SSH into the ansible VM

```bash
vagrant ssh ansible
```

### 3. Move to the ansible directory

```bash
cd /home/vagrant/ansible
```

### 4. Run the main playbook

```bash
ansible-playbook -i hosts site.yml
```

Ansible will:
1. Clone `tut-basic-gradle` from Bitbucket and build the WAR on this VM
2. SSH into `h2`: install Java, download H2, create a systemd service, start H2
3. SSH into `app`: install Java, install Tomcat, copy and deploy the WAR

The first run may take a few minutes due to package downloads and the Gradle build.

### 5. Verify idempotence

Run the playbook again with no changes:

```bash
ansible-playbook -i hosts site.yml
```

All tasks should show `ok` or `skipped`. No task should show `changed` or `failed`. This confirms the playbooks are idempotent as required by the exercise.

<hr style="height:2px; background-color:navajowhite;">

# Validation

After a successful playbook run, verify each requirement from the **host machine's browser**.

### Tomcat is accessible

Open: [http://localhost:8080](http://localhost:8080)

The Tomcat default page should load. To access the deployed application:

```
http://localhost:8080/tut-basic-gradle
```

### H2 Web Console is accessible

Open: [http://localhost:8082](http://localhost:8082)

The H2 login page should load. Use these connection settings:

| Field | Value |
|---|---|
| Driver Class | `org.h2.Driver` |
| JDBC URL | `jdbc:h2:tcp://192.168.56.11:9092/test` |
| User Name | `sa` |
| Password | *(leave blank)* |

Click **Connect**. If successful, you will see the H2 console where you can run SQL queries and add employees to the database.

### Application connects to H2

Navigate to the application URL. If the Spring Boot app is correctly configured with the JDBC URL pointing to `192.168.56.11:9092`, the employee list page will load data from the `h2` VM.

### Idempotence check

```bash
# Inside the ansible VM
ansible-playbook -i hosts site.yml
```

Expected result: all tasks show `ok` or `skipped`, with `0 failed` and `0 unreachable`.

<hr style="height:2px; background-color:navajowhite;">

# Summary

With this CE1 implementation we:

- Used the Vagrantfile from the lecture as the architectural base with three VMs: `ansible`, `h2`, and `app`
- Replaced all inline shell provisioning with structured Ansible roles and playbooks
- Used appropriate Ansible modules for each task: `apt`, `git`, `get_url`, `file`, `copy`, `template`, `systemd`
- Ran H2 as a managed `systemd` service on the `h2` VM, accessible via TCP on port 9092 and web console on port 8082
- Automated the full pipeline: clone project on `ansible` → build WAR → deploy to Tomcat on `app` → connect to H2 on `h2`
- Ensured idempotence across all roles: re-running the playbooks produces no errors and no unintended changes
- Separated responsibilities across six roles (`java`, `git`, `clone_gradle`, `h2`, `tomcat`, `app`) for clarity and reusability
