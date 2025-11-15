# Class Assignment 1 - Version Control Systems  
#### Devops2526-1251995-1252009
Authors: Marcelo Rocha and Vítor Hugo Barros
<hr style="height:2px; background-color:dodgerblue;">

## Table of contents 

- [Overview](#class-assignment-1---version-control-systems)
- [Git](#git)
  - [Before everything - Setting up Git](#before-everything---git-setup)
  - [Creating a Git Repository](#creating-a-git-repository)
    -  [Setting up a web-base repository on github](#setting-up-a-web-based-repository-on-github)
  - [Cloning a repository]()
  - [README.md and .gitignore](#readmemd-and-gitignore)
  - [Understanding Git Workflow](#understanding-git-workflow)
    - [Main Git commands]() 
    - [Resolving conflicts]()
  - [Using Git on a software development workflow]()
    - [Creating issues]()
    - [Implementing new features on the TCPEcho app with Git]()
- [An overview of alternative version control systems]()
- [Mercurial]()
  - [Understanding Mercurial Workflow](#understanding-git-workflow)
  - [Main Mercurial commands]()
  - [Resolving conflicts]()
  - [Creating a Mercurial Repository](#creating-a-git-repository)
    - [??????]()
  - [Using Mercurial on a software development workflow]()
    - [Creating issues]()
    - [Implementing new features on the TCPEcho app with Mercurial]()
- [Conclusion and self-evaluation]()

<hr style="height:2px; background-color:dodgerblue;">

## Overview

This technical report is aimed at delivering a comprehensive guide to establishing a software developing workflow resorting to a version control system.

This document is divided in three parts:

- In the first part of this tutorial we will be focusing on the chosen version control system (VCS) for this assignment - **Git**.   

- The second part is reserved for an overview and comparison of alternative version control systems.

- And finally, the third part will be focusing on the implementation of one selected alternative VCS on the same software development pipeline from the first part of this document - **Mercurial**

_Note: All the members of this group use Mac computers, so every command and action taken on this technical report are based on the assumption that the reader is on a MacOS environment._ 

<hr style="height:2px; background-color:dodgerblue;">

## Git

Let's dive head-first into our first VCS, Git.

To better understand the Git workflow, it's important to note that it is a distributed VCS.

It works in a peer-to-peer fashion, where every clone contains the <u>entire repository</u>, including its full history, and that it's possible to backup the entire project from a client repository, if there's any failure in the server. 

This fact will dictate how we need to set up our repository.  

However, there are a few steps needed before creating our first repository.

<hr style="height:2px; background-color:dodgerblue;">

### Before everything - Setting up Git

The very first step to use a git workflow is to configure it the right way on our machine.

For that, on the command line of our terminal, we can use the command:
```
git config -l
```
to allow us to review our current git configurations.

To setup our identity (username and email) we use the commands:
```
git config --global user.name "Vitor Barros"
git config --global user.email 1252009@isep.ipp.pt
```
It's also important to set the default text editor. Nano has been the standard in our DEVOPS subject as it is a simple, but powerful editor. For that we need to run the following command to set it up: 
```
git config --global core.editor nano
```

And lastly, it's best practice to define our default branch name. The convention is to use either *master* or *main* as the names for the default Git repository branch. In this tutorial, *master* was chosen:
```
git config --global init.defaultBranch master
```

Now we are ready to create a repository.

<hr style="height:2px; background-color:dodgerblue;">

### Creating a Git repository

As mentioned in the introduction of this section, git is a distributed VCS. This means that we will have a local repository (on our machine) that matches the repository in our online platform for version control and collaboration.

Because of that, there are two main ways of creating a new git repository:

- Taking a local directory and turn it into a git repository (```git init```);  
- Cloning an existing git repository from elsewhere (```git clone```).

In both cases, this will create a Git repository on our local machine.

<!---- MENCIONAR QUE É POSSIVEL CRIAR REPOSITORIO LOCAL E PUSH PARA ONLINE --->

For this tutorial we will focus on how to do the latter, by creating an online repository and then cloning it to our local machine.

There are several web-based platforms for version control and collaboration that support Git (Github, Bitbucket or Gitlab, to name a few). The chosen one for this guide was **GitHub**.

<hr style="height:2px; background-color:dodgerblue;">

### Setting up a web-based repository on GitHub

After setting up a free account on [GitHub](github.com), we are ready to create our first online repository.

At this point, we face a choice. We can either create a *personal repository* or an *organization*. The main distinction between both is about managing ownership and levels of collaboration. 

For instance, personal repositories allow other users to collaborate, but always with full editing privileges, whereas in organizations we can setup the level of access of the different collaborators in a team (full editing access, just read, etc).

As the team for this class assignment comprises three people, where two of which are full-access collaborators and another is a read-only collaborator (cannot push into the online repository), it makes sense, in this case, to setup our repository as an *organization*.

When creating a new repository, some information needs to be provided. This is how we setup ours:

| Field                 | Content                                              |
|-----------------------|------------------------------------------------------|
| **Owner**             | devops2526-1251995-1252009                           |
| **Repository Name**   | devops2526-1251995-1252009                           |
| **Description**       | Class assignment for the SWitCH DEVOPS subject 25/26 |
| **Choose visibility** | private                                              |
| **Add README**        | yes                                                  |
| **Add .gitignore**    | no                                                   |
| **Add license**       | no                                                   |

We chose our repository to be private (no one can access it without an invite) and we made the choice to create an empty README file from the get-go.

Although there were some ready-made templates to choose from for the creation of a .gitignore file for our repository, we decided that it would be best to create it afterwards to get a bigger level of control over our Git ignored files.

At this point, the online repository is created and we are ready to clone it to our local machine.

<hr style="height:2px; background-color:dodgerblue;">

### Connecting our local machine to GitHub

Before we are able to clone to our local machine the online repository that we created on the previous step, we need to establish a secure connection with GitHub.

Currently, there are two ways to establish this connection:

- HTTPS, by setting up a token (PAT);
- SSH, by sharing our public SSH key on Github.

A Personal Acess Token (PAT) is a long string that GitHub automatically generates for an user. This PAT becomes the password to use everytime we execute cloning, pushing or pulling commands from/to GitHub. PATs can have an expiration date (if set up that way), and must be renewed after that.

We will continue this tutorial by setting up an **SSH** connection, as this is the way to not be prompted by a password each time we're executing git commands related with the online repository.

The first step towards establishing an SSH connection is to generate a pair of SSH keys. 

*Note: If you already have a pair of SSH keys in your system, you can ignore the next instructions and advance to the second step.*

We can use ssh-keygen to generate a key pair:

```
ssh-keygen -t rsa -b 4096
```

This created a RSA SSH pair of keys (one public and one private) with 4096 bits.
The keys are located in the hidden .ssh folder in your home directory.

The second step (or the first, if you already had a pair of SSH keys), is to copy the public SSH key and send it to GitHub.

To do so, on GitHub, we need to navigate to our **Profile** -> **Settings** -> **SSH and GPG Keys**.

On the SSH keys section we choose **New SSH key**.

The *Add new SSH key* will prompt us for three fields: title, key type and the key itself.

The best way to copy our public SSH key into github is by running the following command on terminal

```
cat ~/.ssh/id_rsa.pub
```
and then copy the result of the command to the key section in the *Add new SSH key* page.

*Important: copy the <u>**public**</u> key (.pub file) and not the private one!*

The fields after filling will look similar to this:

| Field                 | Content                                                                                                |
|-----------------------|--------------------------------------------------------------------------------------------------------|
| **Title**             | Public SSH Key Vitor                                                                                   |
| **Key Type**          | Authentication Key                                                                                     |
| **Key**               | ssh-rsa AAAAB3NzaC1yc *(...) Very looooong password (...)* == vitorbarros@MacBook-Air-de-Vitor-3.local |

Great! Now that we created an online Git repository and that GitHub knows our SSH key, we are more than ready to establish a secure connection between our local machine and our online repository. 

<hr style="height:2px; background-color:dodgerblue;">

### Cloning a repository

Now it's time to clone the online repository into our local machine.

The first thing to do is to create or select a directory in our local machine to function as the root folder of the Git repository. Navigate into it:

```
cd /Users/vitorbarros/switchdev/devopsCA/devops2526-1251995-1252009/
```
Afterwards, we need a URL to access our repository on GitHub. On the **Code** tab, we go to the **Code** (green button) -> **local tab** -> **SSH** and copy the URL that is presented.

Finally, let's clone our GitHub repository by using the ```git clone``` command, with the URL that we just copied and our destination directory (our current one in this case) marked with ```.```:

```
git clone git@github.com:devops2526-1251995-1252009/devops2526-1251995-1252009.git .
```
*Note: the directory needs to be empty (completely empty, without any hidden files) before running the command, or otherwise we will be getting an error message.*

There are two ways we can confirm the success of this operation, either by running the command:   

````
ls -a
````
And noticing that there is a hidden **.git** file that was created. 

Or alternatively, by running:

```
git status
```
and if the command results in this message:
```
On branch main
Your branch is up to date with 'origin/main'.

nothing to commit, working tree clean
```
We can rest assured that the cloning was successful.

At this point, ```git clone``` copied the online repository from GitHub and set up an identical local repository on our specified directory.

We're closer to start developing our app, but there are still some final important details to take care of.

<hr style="height:2px; background-color:dodgerblue;">

### README and .gitignore

Now it's the time to write about two important files that should be present in every Git repository associated with a software development pipeline: README.md and .gitignore.

#### README

Let's start with the easiest to explain, the README.md file. 
Well, you have just been reading it all this time!

The README.md is a file written in markdown (a lightweight markup formatting language), and it can be seen as the cover page of our Git repository. 

Amongst other things it:

- explains what the project is, why it exists and who is it for;
- provides installation and usage instructions;
- shows the project structure and its features;
- works as a summary of the documentation (and it points to the more detailed documents);
- helps collaboration, by explaining the contribution guidelines;

This particular README.md is supposed to work as a technical report on how to setup and use Git in a software development context.

#### .gitignore

It doesn't make sense that every file of our project should be included in the repository, because oftentimes we will have files that only make sense in our own system.

Let's take a simple example: Imagine that there is a project with two collaborators working with Git on a software development project in C, and one is using Windows and another is using Linux. 
Unlike Java, C binaries are platform-dependant, meaning that a binary that was compiled on Windows, won't run in Linux and vice versa. It's easy then to conclude that the Linux collaborator won't need his colleague's binaries in the repository and therefore they shouldn't be included in it.

That's where **.gitignore** comes extremely handy.

A .gitignore file tells Git which files it should ignore and not track.

Earlier, when creating our repository on GitHub, we decided against the inclusion of a .gitignore file straight away. That was because we can achieve a finer level of control over the files that we don't want to include in our repository by creating the file ourselves, or by finding a better .gitignore template generator and then edit the resulting file if needed.

[gitignore.io](http://gitignore.io/) was used with the keywords *macOS, java, InttelliJ and Maven* to generate a list of files to **not** be included in the repository (in other words, files to be ignored).

This concludes the *setting up* phase of our Git repository. But before full-on advancing to our software development case study, 
we first need to understand the Git workflow and the main commands we'll be using.

<hr style="height:2px; background-color:dodgerblue;">

### Understanding Git Workflow

blablabla

| Local Directory          | Staging Area    | .git Local Repository | Online Repository (GitHub)  |
|--------------------------|-----------------|-----------------------|-----------------------------|
| Make changes / `git add` -> | `git commit` -> | `git push` ->         | Receive updates             |
| Receive updates          |                 |                       | <- `git pull` / `git merge` |




___
## Implementing new features on the TCPEcho app

On the first part of this assignment, there was a request to implement a couple of new features:  

- To reverse both the order of characters and order of capitalization of an input string from the client side;
- To deliver the count of lowercase characters of the resulting reversed string.

For ease of implementation, it was decided to divide the implementation pipeline in several steps. All the transformations of the input string must happen on the Sever side of the app.

### #Step 1: *Implementing character reversal*

The first step was to develop a new method that will take a String as an input and returns the new String with the original String's characters reversed.

```
public static String stringReversal (String word) {

        String reversedWord = "";

        for (int i = word.length() - 1; i >= 0; i--) {

            reversedWord += word.charAt(i);

        }

        return reversedWord;

    }
```


________



## Version Control Systems

A Version Control System (VCS) is a tool that tracks changes to project files over time, record who made the change and why, and allows developers to revisit or revert to previous versions when needed, ensuring that every modification is recorded and recoverable. Resulting in a detailed and structured __history of the project’s evolution__, that makes it easier to trace the origin of bugs and review past decisions.

It also enables developers to collaborate and work simultaneously on the same codebase without interfering with one another’s changes by using __branches__. 

__Main__ or __master__ is where the stable and operational version of the project is. A __branch__ is a separate line of development within a repository, like a parallel timeline, where is possible to make changes without interfering with the main/master branch.

Teams can work on new features, bug fixes, or experiments in separate branches while keeping the main project stable and operational.
```
main branch:            (A)---(B)----(C)-------------(D)-----(E)
                                \      \             /
new feature branch:              \     (F)---------(G)
                                  \
test branch:                      (H)------(I)
```

Ultimately alows developers to work faster, collaborate effectively and keep complex projects organized and stable from start to finish.

There are three main types of Version Control Systems:

### Local Version Control Systems (LVCS)

A Local Version Control System operates solely on your personal computer without any connection to a remote repository. All changes and log of the project is stored in each own isolated repository.
This setup has limited collaboration and sharing capabilities with other developers, you are the only contributor.

Example tools: RCS, SCCS, etckeeper.
```
       ┌───────────┐     ┌───────────┐     ┌───────────┐
       ││         ││     ││         ││     ││         ││
       ││  PC 1   ││     ││  PC 2   ││     ││  PC 3   ││
       │|_________|│     │|_________|│     │|_________|│
       └────┬─┬────┘     └────┬─┬────┘     └────┬─┬────┘
       ┌────┘─└────┐     ┌────┘─└────┐     ┌────┘─└────┐
       └───────────┘     └───────────┘     └───────────┘
             │                 │                 │
             │                 │                 │         
             v                 v                 v
      ┌──────────────┐  ┌──────────────┐  ┌──────────────┐
      │ Repository 1 │  | Repository 2 |  | Repository 3 |
      └──────────────┘  └──────────────┘  └──────────────┘
```
Pros:
- Simple and easy to use;
- No dependency on a connection to the internet or server;
- Fast, since the data is stored locally.

Cons:
- Limited colaboration;
- Data is stored only in one place;
- Difficult to manage large and complex projects.

### Centralized Version Control Systems (CVCS)

A Centralized Version Control System uses a single central server to store all files and all versions of a project. This allows multiple users to connect to the server and access or modify the files, making it easier to collaborate, organize and coordinate work, and to manage and track a project's evolution.

Example tools: Subversion, Concurrent Versions System.
```
                     ┌────────────────────────┐
                     │       Repository       │
                     │    (Central Server)    │
                     └────────────────────────┘
                      ^  │      ^  │      ^  │             
                      │  │      │  │      │  │
           ----push---   │      │  │      │   ---pull----         
          │   ----pull---    push  pull    ---push----   │
          │  │                  │  │                  │  │
          │  v                  │  v                  │  v
  ┌───────────────┐      ┌───────────────┐      ┌───────────────┐
  │ Working Copy  │      │ Working Copy  │      │  Working Copy │
  │ (Developer 1) │      │ (Developer 2) │      │ (Developer 3) │
  └───────────────┘      └───────────────┘      └───────────────┘
```
Pros:
- Easy to collaborate

Cons:
- Dependency on a connection to the internet or server;
- Dependecy on a single server;
- Risk of lost data;

### Distributed Version Control Systems (DVCS)

A Distributed Version Control System consists of multiples repositories. Each developer has a complete copy of the entire remote repository, including all versions, stored in the local repository. This allows developers to make changes to a project, commit and review them locally  without connection to the remote server. Changes can be shared between users by pushing and pulling them from the central server. 

Example tools: Git, Mercurial, Bazaar.
```
                     ┌────────────────────────┐
                     │       Repository       │
                     │    (Central Server)    │
                     └────────────────────────┘
                      ^  │      ^  │      ^  │             
                      │  │      │  │      │  │
           ----push---   │      │  │      │   ---pull----         
          │   ----pull---    push  pull    ---push----   │
          │  │                  │  │                  │  │
          │  v                  │  v                  │  v
   ┌───────────────┐      ┌───────────────┐      ┌───────────────┐
   │  Local Repo   │      │  Local Repo   │      │  Local Repo   │
   │ (Developer 1) │      │ (Developer 2) │      │ (Developer 3) │
   └───────────────┘      └───────────────┘      └───────────────┘
          ^  │                  ^  │                   ^  │
          │  │                  │  │                   │  │
     commit  update        commit  update         commit  update
          │  │                  │  │                   │  │
          │  v                  │  v                   │  v
     ┌───────────┐          ┌───────────┐          ┌───────────┐
     │  Working  │          │  Working  │          │  Working  │
     │  Copy 1   │          │   Copy 2  │          │   Copy 3  │
     └───────────┘          └───────────┘          └───────────┘

```
Pros:
- Every user posseces an entire copy;
- Reduces dependecy on a single server and risk of lost data;
- Full local history for offline work

Cons:
- kk

### Alternatives Compared to Git

#### 1. Mercurial (hg)
Mercurial like to Git is a distributed system. It also provides local copies for each developer


Design of solution:
- The process would start by initializing a repository and adding the TCP Echo server/client code.
- Develop new features (string reversal and capitalization swap);
- Mark versions using tags following the major.minor.revision convention.
- Since Mercurial is distributed, all developers could work locally with full history and later synchronize with a central repository if needed.

#### 2. Subversion 

