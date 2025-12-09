# Class Assignment 1 - Version Control Systems  
#### Devops2526-1251995-1252009
Authors: Marcelo Rocha and Vítor Hugo Barros

<hr style="height:2px; background-color:navajowhite;">

# Overview

This technical report is aimed at delivering a comprehensive guide to establishing a software developing workflow resorting to a version control system.

This document is divided in three chapters:

1. **Git** 
- In the first part of this tutorial we will be focusing on the chosen version control system (VCS) for this assignment - **Git**.
2. **An overview of alternative version control systems** 
- The second part is reserved for an overview and comparison of alternative version control systems.
3. **Subversion** 
- And finally, the third part will be focusing on the implementation of one selected alternative VCS on the same software development pipeline from the first part of this document - **Subversion**

This technical report is shaped like a tutorial. We invite the reader to only refer to the chapters and subchapters needed. If any additional info is needed to perform a task, links will be provided for other parts of this document.

The real repositories will not match the steps of this tutorial. This document is supposed to be an idealized version of a workflow. Lots of experimentation was present in the process of learning Version Control Systems, which resulted in a more complex Git/Subversion repository histories

>Note: All the members of this group use Mac computers, so every command and action taken on this technical report are based on the assumption that the reader is on a macOS environment.

<hr style="height:2px; background-color:navajowhite;">

# Table of contents

- [Overview](#overview)
- [Table of contents](#table-of-contents)
- [Chapter 1 - Git](#chapter-1---git)
  - [Before everything - Installing and Setting up Git](#before-everything---installing-and-setting-up-git)
    - [Creating a Git Repository](#creating-a-git-repository)
      - [Setting up a web-based repository on GitHub](#setting-up-a-web-based-repository-on-github)
    - [Cloning a repository](#cloning-a-repository)
    - [README.md and .gitignore](#readme-and-gitignore)
    - [Understanding Git Workflow](#understanding-git-workflow)
      - [Main Git commands](#main-git-commands) 
        - [Adding and commiting files](#adding-and-commiting-files)
        - [Checking status, history and differences](#checking-status-history-and-differences)
        - [Undoing and fixing](#undoing-and-fixing)
        - [Tags](#tags)
        - [Resolving conflicts](#resolving-conflicts)
        - [Managing Branches](#managing-branches)
    - [Final first steps](#final-first-steps)
    - [Sharing Branches](#sharing-branches)
  - [Implementing new features on the TCPEcho client/server apps](#implementing-new-features-on-the-tcpecho-clientserver-apps)
    - [Using Git with no Branches](#using-git-with-no-branches)
      - [Analysis of the problem](#analysis-of-the-problem)
      - [Design of the solution](#design-of-the-solution)
      - [Implementation](#implementation)
        - [#Step 1: Implementing a String reversal feature](#step-1-implementing-a-string-reversal-feature)
        - [#Step 2: Implementing a case reversal feature](#step-2-implementing-a-case-reversal-feature)
        - [#Step 3: Implementing the count of lower case characters of the output string](#step-3-implementing-the-count-of-lower-case-characters-of-the-output-string)
      - [Last considerations](#last-considerations)
        - [Alternative ways to revert specific changes within a commit](#alternative-ways-to-revert-specific-changes-within-a-commit)
        - [Show repository activity and contributors](#show-repository-activity-and-contributors)
      - [Summary of part 1 of CA1](#summary-of-part-1-of-ca1)
    - [Using git with branches](#using-git-with-branches)
      - [Analysis of the problem](#analysis-of-the-problem-1)
      - [Design of the solution](#design-of-the-solution-1)
      - [Implementation](#implementation-1)
        - [#Step 1: Creating a local branch client](#step-1-create-a-local-branch-named-client)
        - [#Step 2: Create and share the cool-devops branch](#step-2-create-and-share-the-cool-devops-branch)
        - [#Step 3: Implement the “DevOps is cool!” message generator function](#step-3-implement-the-devops-is-cool-message-generator-function)
        - [#Step 4: Update the TCPEchoClient to handle the new feature](#step-4-update-the-tcpechoclient-to-handle-the-new-feature)
        - [#Step 5: Merge cool-devops branch into client and test the feature](#step-5-merge-cool-devops-into-client-and-test-the-integrated-feature)
        - [#Step 6: Merge client branch into master and perform a pull request](#step-6-merge-client-branch-into-master-and-perform-a-pull-request)
        - [Repository log](#repository-log)
      - [Last considerations](#last-considerations-1)
        - [Show Local Branches and Their Remote Tracking Branches](#show-local-branches-and-their-remote-tracking-branches)
      - [Summary of part 2 of CA1](#summary-of-part-2-of-ca1-git-workflow)
- [Chapter 2 - An overview of alternative version control systems](#chapter-2---an-overview-of-alternative-version-control-systems)
  - [Local Version Control Systems](#local-version-control-systems-lvcs)
  - [Centralized Version Control Systems](#centralized-version-control-systems-cvcs)
  - [Distributed Version Control Systems](#distributed-version-control-systems-dvcs)
  - [Alternative Tools Compared to Git](#alternative-tools-compared-to-git)
    - [1. Mercurial](#1-mercurial-hg)
    - [2. Subversion](#2-subversion)
    - [3. Fossil](#3-fossil)
    - [4. Perforce](#4-perforce-helix-core)
    - [5. Revision Control System](#5-revision-control-system-rcs)
  - [Situations Where They Might Be Used](#situations-where-they-might-be-used)
  - [Design of Solution With Alternative Tools](#design-of-solution-with-alternative-tools)
    - [1. Mercurial](#1-mercurial)
    - [2. Perforce](#2-perforce)
    - [3. Revision Control System](#3-rcs)
- [Chapter 3 - Subversion](#chapter-3---subversion)
  - [Before everything - Installing and Setting up Subversion](#before-everything---installing-and-setting-up-git)
      - [Creating a Subversion Repository](#creating-a-subversion-repository)
      - [Checking out a repository](#checking-out-a-repository)
      - [README.md and ignored files](#readme-and-configuring-ignored-files)
      - [Understanding Subversion Workflow](#understanding-subversion-workflow)
          - [Main Subversion commands](#main-subversion-commands)
              - [Adding and commiting files](#adding-and-commiting-files-1)
              - [Checking status, history and differences](#checking-status-history-and-differences-1)
              - [Undoing and fixing](#undoing-and-fixing-1)
              - [Tags](#tags-1)
              - [Resolving conflicts](#resolving-conflicts-1)
              - [Managing Branches](#managing-branches-1)
              - [Sharing Branches](#sharing-branches-1)
  - [Implementing new features on the TCPEcho client/server apps in Subversion](#implementing-new-features-on-the-tcpecho-clientserver-apps-in-subversion)
      - [Using Subversion with no Branches](#using-subversion-with-no-branches)
        - [Analysis of the problem](#analysis-of-the-problem-1)
        - [Design of the solution](#design-of-the-solution-2)
        - [Implementation](#implementation-1)
          - [#Step 1: Implementing a String reversal feature](#step-1-implementing-a-string-reversal-feature)
          - [#Step 2: Implementing a case reversal feature](#step-2-implementing-a-case-reversal-feature)
          - [#Step 3: Implementing the count of lower case characters of the output string](#step-3-implementing-the-count-of-lower-case-characters-of-the-output-string)
        - [Last considerations](#last-considerations)
          - [Alternative ways to revert specific changes within a commit](#alternative-ways-to-revert-specific-changes-within-a-commit)
          - [Show repository activity and contributors](#show-repository-activity-and-contributors)
          - [Summary of part 1 of CA1 - Subversion](#summary-of-part-1-of-ca1)
      - [Using Subversion with branches](#using-subversion-with-branches)
        - [Analysis of the problem](#analysis-of-the-problem-3)
        - [Design of the solution](#design-of-the-solution-3)
          - [Implementation](#implementation-3)
            - [#Step 1: Create cool-devops branch and implement the “DevOps is cool!” message generator function](#step-1-create-cool-devops-branch-and-implement-the-devops-is-cool-message-generator-function)
            - [#Step 2: Create client branch and update the TCPEchoClient to handle the new feature](#step-2-create-client-branch-and-update-the-tcpechoclient-to-handle-the-new-feature)
            - [#Step 3: Merge cool-devops into client and test the integrated feature](#step-3-merge-cool-devops-into-client-and-test-the-integrated-feature)
            - [#Step 4: Merge client branch into trunk and tag final commit](#step-4-merge-client-branch-into-trunk-and-tag-final-commit)
            - [Repository log](#repository-log-1)
        - [Last considerations](#last-considerations-3)
          - [Show Local Branches and Their Remote Tracking Branches](#show-local-branches-and-their-remote-tracking-branches-1)
- [Conclusion and self-evaluation](#conclusion-and-self-evaluation)

<hr style="height:2px; background-color:navajowhite;">

# Chapter 1 - Git

Let's dive head-first into our first VCS, Git (`git`).

To better understand the Git workflow, it's important to note that it is a distributed VCS.

It works in a peer-to-peer fashion, where every clone contains the <u>entire repository</u>, including its full history, and that it's possible to back up the entire project from a client repository, if there's any failure in the server. 

This fact will dictate how we need to set up our repository.  

However, there are a few steps needed before creating our first repository.

<hr style="height:2px; background-color:dodgerblue;">

### Before everything - Installing and Setting up Git

The very first step to use a git workflow is to install Git on our machine.

Since we are in the macOS environment, we can just use brew to install Git, by running:

```bash
brew install git
```
After the installation process, check if the operation was successfull by running:

```bash
git -- version
```

if you get a similar result to `git version 2.39.5 (Apple Git-154)`, it means that we now have Git installed. 

___

The second step is to configure it the right way on our machine.

For that, on the command line of our terminal, we can use the command:
```bash
git config -l
```
to allow us to review our current git configurations.

To set up our identity (username and email) we use the commands:
```bash
git config --global user.name "Vitor Barros"
git config --global user.email 1252009@isep.ipp.pt
```
It's also important to set the default text editor. Nano has been the standard in our DEVOPS subject as it is a simple, but powerful editor. For that we need to run the following command to set it up: 
```bash
git config --global core.editor nano
```

It's also handy to set up the default `git pull` behaviour of our repository. 

The safest is to fetch and merge, effectively creating a merge commit between our local commit and the new commits from our web-based platform for version control and collaboration.

We can set up this behaviour by running the command:

```bash
git config --global pull.rebase false
```

And lastly, it's best practice to define our default branch name. The convention is to use either *master* or *main* as the names for the default Git repository branch. For this tutorial, *master* was chosen:
```bash
git config --global init.defaultBranch master
```

Now we are ready to create a repository.

<hr style="height:2px; background-color:dodgerblue;">

### Creating a Git repository

As mentioned in the introduction of this section, Git is a distributed VCS. This means that we, and all other collaborators, will have a local repository (on our machine) that matches the repository in our chosen online platform for version control and collaboration.

Because of that, there are two main ways of creating a new git repository:

- Taking a local directory and turn it into a Git repository (```git init```);  
- Cloning an existing Git repository from elsewhere (```git clone```).

In both cases, this will create a Git repository on our local machine.

<!---- MENCIONAR QUE É POSSIVEL CRIAR REPOSITORIO LOCAL E PUSH PARA ONLINE --->

For this tutorial we will focus on how to do the latter, by creating an online repository and then cloning it to our local machine.

There are several web-based platforms for version control and collaboration that support Git (GitHub, Bitbucket or Gitlab, to name a few). The chosen one for this guide was **GitHub**.

<hr style="height:2px; background-color:dodgerblue;">

### Setting up a web-based repository on GitHub

After setting up a free account on [GitHub](github.com), we are ready to create our first online repository.

At this point, we face a choice. We can either create a *personal repository* or an *organization*. The main distinction between both is about managing ownership and levels of collaboration. 

For instance, personal repositories allow other users to collaborate but always with full editing privileges, whereas in organizations we can set up the level of access of the different collaborators in a team (full editing access, just read, etc.).

As the team for this class assignment comprises three people, where two of which are full-access collaborators and another is a read-only collaborator (cannot push into the online repository), it makes sense, in this case, to set up our repository as an *organization*.

When creating a new repository, some information needs to be provided. This is how we set up ours:

| Field                 | Content                                              |
|-----------------------|------------------------------------------------------|
| **Owner**             | devops2526-1251995-1252009                           |
| **Repository Name**   | devops2526-1251995-1252009                           |
| **Description**       | Class assignment for the SWitCH DEVOPS subject 25/26 |
| **Choose visibility** | private                                              |
| **Add README**        | yes                                                  |
| **Add .gitignore**    | no                                                   |
| **Add license**       | no                                                   |

We chose our repository to be private (no one can access it without an invitation) and we made the choice to create an empty README file from the get-go.

Although there were some ready-made templates to choose from for the creation of a .gitignore file for our repository, we decided that it would be best to create it afterwards to get a bigger level of control over our Git ignored files.

At this point, the online repository is created, and we are ready to clone it to our local machine.

<hr style="height:2px; background-color:dodgerblue;">

### Connecting our local machine to GitHub

Before we are able to clone the online repository that we created on the previous step to our local machine, we need to establish a secure connection with GitHub.

Currently, there are two ways to establish this connection:

- HTTPS, by setting up a token (PAT);
- SSH, by sharing our public SSH key on GitHub.

A Personal Acess Token (PAT) is a long string that GitHub automatically generates for a user. This PAT becomes the password to use everytime we execute cloning, pushing or pulling commands from/to GitHub. PATs can have an expiration date (if set up that way), and must be renewed after that.

We will continue this tutorial by setting up an **SSH** connection, as this is the way to not be prompted by a password each time we're executing git commands related with the online repository.

The first step towards establishing an SSH connection is to generate a pair of SSH keys. 

*Note: If you already have a pair of SSH keys in your system, you can ignore the next instructions and advance to the second step.*

We can use ssh-keygen to generate a key pair:

```bash
ssh-keygen -t rsa -b 4096
```

This created an RSA SSH pair of keys (one public and one private) with 4096 bits.
The keys are located in the hidden .ssh folder in your home directory.

The second step (or the first, if you already had a pair of SSH keys), is to copy the public SSH key and send it to GitHub.

To do so, on GitHub, we need to navigate to our **Profile** -> **Settings** -> **SSH and GPG Keys**.

On the SSH keys section we choose **New SSH key**.

The *Add new SSH key* will prompt us for three fields: title, key type and the key itself.

The best way to copy our public SSH key into GitHub is by running the following command on terminal

```bash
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

```bash
cd /Users/vitorbarros/switchdev/devopsCA/devops2526-1251995-1252009/
```
Afterwards, we need a URL to access our repository on GitHub. On the **Code** tab, we go to the **Code** (green button) -> **local tab** -> **SSH** and copy the URL that is presented.

Finally, let's clone our GitHub repository by using the ```git clone``` command, with the URL that we just copied and our destination directory (our current one in this case) marked with ```.```:

```bash
git clone git@github.com:devops2526-1251995-1252009/devops2526-1251995-1252009.git .
```
*Note: the directory needs to be empty (completely empty, without any hidden files) before running the command, or otherwise we will be getting an error message.*

There are two ways we can confirm the success of this operation, either by running the command:   

````bash
ls -a
````
And noticing that there is a hidden **.git** file that was created. 

Or alternatively, by running:

```bash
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

___

#### README

Let's start with the easiest to explain, the README.md file. 
Well, you have just been reading it all this time!

README.md is a file written in markdown (a lightweight markup formatting language), and it can be seen as the cover page of our Git repository. 

Amongst other things it:

- explains what the project is, why it exists and who is it for;
- provides installation and usage instructions;
- shows the project structure and its features;
- works as a summary of the documentation (and it points to the more detailed documents);
- helps collaboration, by explaining the contribution guidelines;

This particular README.md is supposed to work as a technical report on how to set up and use Git in a software development context.

___

#### .gitignore

It doesn't make sense that every file of our project should be included in the repository, because oftentimes we will have files that only make sense in our own system.

Let's take a simple example: Imagine that there is a project with two collaborators working with Git on a software development project in C, and one is using Windows and another is using Linux. 
Unlike Java, C binaries are platform-dependant, meaning that a binary that was compiled on Windows, won't run in Linux and vice versa. It's easy then to conclude that the Linux collaborator won't be needing his colleague's binaries in the repository, and therefore they shouldn't be included in it.

That's where the **.gitignore** file comes extremely handy.

A .gitignore file tells Git which files it should ignore and not track.

Earlier, when creating our repository on GitHub, we decided against the inclusion of a .gitignore file straight away. That was because we can achieve a finer level of control over the files that we don't want to include in our repository by creating the file ourselves, or by finding a better .gitignore template generator and then edit the resulting file if needed.

We know that we will be working in the mac0S environment with java files, be using IntelliJ as our IDE and Maven as our build tool.

So, [gitignore.io](http://gitignore.io/) was used with the keywords *macOS, java, InttelliJ and Maven* to generate a .gitignore template with a list of files to **not** be included in the repository (in other words, files to be not tracked, or ignored).

Afterwards, we just need to copy the resulting content, create a .gitignore in our root folder and voilá! Git now knows which files to not track in the repository.

___

**But, wait a second!** We just created the .gitignore file locally, and our collaborators still don't have access to it! So, to correct that and before full-on advancing to our software development case study, 
we first need to understand the Git workflow and the main commands we'll be using.

<hr style="height:2px; background-color:dodgerblue;">

### Understanding Git Workflow

Git seems very complex at first, but when deconstructed, we can realise that the core principle is actually quite simple.

There are basically 4 places where our files can be, and the overwhelming majority of our operations will be done in our **local repository**.

Those 4 places are the:

- Working directory (our files);
- Staging area (what will be commited);
- Local repository (.git);
- Remote repository (GitHub).

Using a manufacturing analogy:

- The working directory is our *factory*, the place where we can create, edit, and make changes to the project;
- The staging area is the *shipping bay* in our factory, this informs Git about which files we want to commit;
- The local repository is our local *warehouse*, the staged files are now stored in our machine, inside the .git folder;
- The remote repository is our *regional distribution center*, making our files visible and accessible to other collaborators on GitHub.

Let's now learn some of the main commands we can use in our terminal to interact with the placement of files in our project.

<hr style="height:2px; background-color:dodgerblue;">

### Main Git commands

##### Adding and commiting files

The following table demonstrates the main commands to **move** changes between the 4 areas:

| Local Directory           | Staging Area         | .git Local Repository      | Online Repository (GitHub)                |
|---------------------------|----------------------|----------------------------|-------------------------------------------|
| Make changes / `git add` → | `git commit` →        | `git push` →                | Receive updates                           |
| Receive updates           | ← | ← | ← `git pull` / `git merge` / `git fetch` |

From local to remote:

- `git add <file>` places a file in the staging area (where we can select a specific file, or all files);  
- `git commit` places all the files present in the staging are to our local repository;  
- `git push` pushes all the files in our local repository to the online repository.  

From remote to local:

- `git fetch` downloads new commits from GitHub without changing our working files (useful to see changes before merging);
- `git merge` combines the changes from one branch into another and creates a merge commit (may produce conflicts if both sides modified the same lines);
- `git pull` basically a combination of `git fetch` and `git merge`, downloads new commits from GitHub and merges them into our current branch automatically.

___

##### Checking status, history and differences

It's handy to know what happened before, what's going on now with all the files we've placing around and what's the difference between them. For that, we have three important commands:

- `git status` shows what's happening **right now** in our local repository:
  - files that were modified, but not staged yet;
  - files that were staged;
  - untracked files (new files that Git is not tracking yet);
  - branch info.

- `git log` shows the **history** of commits in our local repository
  - each commit is a snapshot of our project in time;
  - shows commit hash code, author, date and a commit message.
- `git shortlog` summarizes commit **history** by **author**

- `git diff` shows the **changes** between different versions of our files;
  - `git diff` compares the changes between the working directory and the staging area;
  - `git diff --staged` compares the changes between the files in the staging area and the last commit;
  - `git diff <commit1> <commit2>` compares the changes between two different commits;
  - `git diff HEAD -- file` compares a specific file.

___

##### Undoing and fixing

As robot rockers Daft Punk once brilliantly noted: *we are human after all*. And that means that we often commit mistakes (pun intended). 

Thankfully, Git has us covered with some very useful commands to undo and fix files in our local repository:

| Local Directory     | Staging Area                  | .git Local Repository     |
|---------------------|-------------------------------|---------------------------|
| `git restore <file>` | `git restore --staged <file>` | `git reset` / `git revert` |

- Local directory
  - `git restore <file>` discards changes in our working file, restoring it to the last commit (ex: we edited a file and want to start over);
- Staging area:
  - `git restore --staged <file>` removes a file from the stagins area, but keeps the changes in our working file (ex: we accidentally did `git add` but we aren't ready to commit yet);
- .git local repository:
  - `git reset --soft HEAD~1` undo the last commit but keep changes staged (ex: we commited too early and want to fix or add more before commiting again);
  - `git reset HEAD~1` undo the last commit but keep changes unstaged (ex: same thing as above, but we want to review the changes first);
  - `git reset --hard` wipes all local changes and reverts everything back to the last commit (ex: we want to completely discard everything - this is a **destructive** action)
  - `git revert` creates a new commit that undoes the changes of a previous commit - history remains intact.


___

##### Tags

When developing something (an app, a book, etc.), besides backing up files, it's also important to store some information about the version we are working on.

We can have incomplete, but already functional versions of our software. That's where tags play a vital role. Tags point us to a specific commit in our repository's history that has significant importance.

The convention for tags is:

- major.minor.revision

The main commands are:

- `git tag` to list all the tags present in the repository;
- `git tag 1.0.0` we just add a name pointing to a commit with no extra information (also called a lightweight tag);
- `git tag -a 1.0.0 -m "This is the comment for this tag"` stores extra info (also called annotated tags);
- `git show 1.0.0` displays information about a specific tag in our repository;
- `git push origin 1.0.0` to push this specific tag into the remote repository;
- `git push --tags` to push all local tags that do not yet exist in the remote repository.

In our case study, since we will be implementing additional features in an already functional app, we could start our tag with 1.0.0 and update it from this point onwards.

___

##### Resolving conflicts

Often times, collaborators will be working on the same file at the same time. When we modified a file locally and someone else changed the same lines in the same file on the remote branch, that will cause conflicts when pushing or pulling files from the remote repository.

This is a crucial point to understand in the Git workflow, because it's a stage very prone to error.

If conflicts exist, when pulling (fetching + merging), Git will stop the merging process and mark the existing conflicts:

```
<<<<<<< HEAD
Your local changes
=======
Changes from the branch you are merging
>>>>>>> branch-name
```

To solve these conflicts we need first to:

- identify the conflicted files by using `git status`;
- eventually check what are the differences between files by using `git diff`;
- open the conflicted files and edit them manually;
- decide what to keep (keep our version, the remote version or a combination of both);
  - We need to delete all conflict markers (<<<<<<<, =======,>>>>>>>) after resolving;
- stage the resolved files by using `git add`;
- complete the merge by using `git commit`.

After this process, Git will create a merge commit of our resolved files.

There is also the possibility of aborting the merge by running `git merge --abort`.

___

#### Managing Branches

It's very rare nowadays in software development to have a single development branch in a repository. New features and fixes are worked on different branches before being merged into the master branch.

The master branch is usually reserved for true and tested working versions of the application we are developing, and thus we should create other branches to implement new features that are not ready to see the light of day yet.

It's also important to notice that Git,  when creating new branch, does not create full duplicates of the project we are working on. A branch is simply a pointer to a commit and only new commits diverge. In summary, a branch is simply a file that stores the 40-character SHA-1 hash of the commit it refers to.

Moving between branches **will restore the working directory to the snapshot referenced by the branch we moved to**.

So, let's learn a few commands to create, verify and navigate branches on Git:

- `git branch <name of new branch>`will create a new branch with a name of our choice;
- `git switch -c <name of new branch>` will create a new branch and switch to it in one single command;
- `git branch` will give us the list of available branches and indicate the one we are currently on with a `*`;
- `git log` (an old faithful!) will also indicate the current location of our branches and the HEAD pointer reference (which branch we are working on);
- `git switch <name of branch>` will switch between our current branch and the one we chose;
- `git checkout <name of branch>` allows us to do the same, but it's an overload command that can control different unrelated behaviours (like branches, restoring files or moving to a specific commit), so it's maybe a good idea to stick with the simpler one.
- `git branch -d <name of branch>` will delete the branch we are refering to.

> It's important to notice that git won't allow you to switch branches if our working directory or staging area has uncommitted changes that conflict with the branch we want to checkout.

In these situations we can:

- `git stash` to temporarily save our work before switching branches;
- `git stash apply` to restore the files but keep the stash in history;
- `git stash pop` to restore the files and delete the stash;
- `git stash list` to list our current stashes.

To merge branches (bringing forked histories back together) we need to use `git switch` to the branch we want to update and then `git merge`to bring the changes into it:

- `git switch <branch we want to update>` moving to the branch we want to update;
- `git merge <branch with changes you want to bring to our current branch>` merging the branch we want with our current branch.

If there aren't any divergent commits, Git will not create a new merge commit, and it will just advance the pointer (fast-forward merge). If there are [conflicts](#resolving-conflicts), they will need to be resolved and Git will create a new merge commit. 

A merge commit is special because it has more than one parent.

___

##### Sharing Branches

Often times we need to share branches. 

If we're working on a team, we will need to work on a separate branch from our master/master while working in this new feature!

For that, there are some commands worth noticing:

- To share a local branch:
  - `git push <remote> <branch we want to share>` to send our local branch to our remote repository of choice (GitHub in our case);
  - `git fetch` updates your local repository with references to any new remote branches and commits, without modifying your working directory.

Fetched branches don't automatically become local branches we can edit. For that we need to create a new local branch that tracks the remote branch.

- `git switch -c <new branch name> <remote>/<remote branch>` will create a new local branch that starts from the same commit as the remote branch.

Pulling from a remote branch and merging them into our existing local branch is a similar process to merging two branches, this time one being from the remote server:

- `git switch <branch we want to update>` to switch to the branch (that tracks the repository branch) we want to update;
- `git pull <remote> <remote branch>` to fetch and merge the remote branch with our current branch.

> We always need to create a local tracking branch before pulling from the server, otherwise Git will not allow us to perform a pull operation from a remote branch.

To delete a remote branch we can run the command:

- `git push <remote> --delete <branch we want to delete>`
<hr style="height:2px; background-color:dodgerblue;">

## Final First Steps

Oof! Those were some commands. But don't worry because everything will make sense when we start to apply them.

Remember the .gitignore file that we created, but that is still in the root of our local repository? It's the perfect test for our newly acquired skills. Let's send that file to GitHub!

First we need to make sure Git is tracking our newly create file. For that, we add it to the staging area:

```bash
git add .gitignore
```

We can check it was staged with:

```bash
git status
```

And get the result:

```
On branch master
Changes to be committed:
  (use "git restore --staged <file>..." to unstage)
        new file:   .gitignore
```

Good! Now let's commit the files, and add a relevant comment that can inform us later about the purpose of this commit.  

The file will now leave our staging area and enter our local repository with the command:

```bash
git commit -m "added .gitignore file to project"
```

Now if we run git status, the result is:

```
On branch master
nothing to commit, working tree clean
```

All clean! Makes sense, because we commited all the files that were in our staging area!

Now, if we review the commits history with:

```bash
git log --oneline
```

We will get a result similar to this:

```
c55b161 added .gitignore file to project
6a516d9 Initial commit
```

Now, to send this file to our remote repository, we just need to run:

```bash
git push
```

And should be getting something like:

```
Enumerating objects: 3, done.
Counting objects: 100% (3/3), done.
Writing objects: 100% (3/3), done.
Total 3 (delta 0), reused 0 (delta 0)
To github.com:devops2526-1251995-1252009/devops2526-1251995-1252009.git
   c55b161..edc666e5  master -> master
```

Success! Our .gitignore file is now in our remote repository available for use by all the collaborators.

___

This concludes the *setting up* phase of both our local and remote Git repository, and we are now ready to advance to our Git case study!

<hr style="height:2px; background-color:navajowhite;">

## Implementing new features on the TCPEcho client/server apps

Now that we have a deeper understanding of Git and what it can do, let's apply our newfound knowledge on something a little bit more practical.

For that, this case study will be divided in two parts, showcasing different Git workflows:

1. without using branches;
2. using branches.

We will be working on a socket based application called TCPEcho, with a server and client side. It's a simple application where we input a string on the client side, and it's expected to get the same string back from the server side.

Before entering the two different workflows, we need to create the folder for the CA1 assignment, move the README.md file to that folder and add the TCPEchoServer.java and TCPEchoClient.java files, and commit them all to our repositories and then tag our initial version to them.

On the terminal, we could run:

```bash
1. cd /Users/vitorbarros/switchdev/devopsCA/devops2526-1251995-1252009
2. mkdir ./CA1
3. git mv README.md ./CA1
4. mv /Users/vitorbarros/Downloads/tcp_echo/TCPEchoClient.java /Users/vitorbarros/Downloads/tcp_echo/TCPEchoServer.java ./CA1
5. git add .
6. git commit -m "moved README.md to CA1 folder and added the required files for the exercise TCPEchoClient.java and TCPEchoServer.java"
7. git push
8. git tag 1.0.0
9. git push --tags
```
___

### Using Git with no Branches

It's now time to think about how can we generate an optimal workflow without resorting to branches on Git.

___

#### Analysis of the problem

For this assignment, there was a request to implement a couple of new features on the TCPEcho apps:

- To reverse both the order of characters and order of capitalization of an input string from the client side;
- To deliver the count of lowercase characters of the resulting reversed string.

The stream of information in socket based client-server apps will look like the following: `input (client) -> transformation of input (server) -> output (client)`.

Thus, all the transformation requests of the input string will need to happen on the **server side** of the app and we will need to also alter the **client side** of the app to accommodate the extra outputs from the server side. 

___
#### Design of the solution

Lets breakdown the requested functionalities into smaller chunks. We'll need some new methods on the code to:

- reverse the order of characters of the input string;
- invert the capitalization of the input string;
- count the amount of lowercase characters on the output string.
- send both the processed string as the lowercase count to the client side.

For ease of implementation, it was decided to divide the implementation pipeline of this class assignment in several steps. We used GitHub's **issues** tool to create tasks and allocate them to project collaborators.

For this section of the class assignment, the **issues** included:

1. Develop new features for the TCPEcho app using Git
    1. Implement a String reversal feature
    2. Implement a case reversal feature
    3. Implement the count of lower case characters
    4. Alter the client side to accommodate the extra outputs from the server
    5. Update README.md

Each of these issues was allocated to one, or both of the collaborators, depending on the task.

Since we are working on a single branch, we will end up with a simpler, linear commit history, but also the real possibility of more conflicts in our files, since we will be having two people (Marcelo and Vítor) working at once on the same files.
___

#### Implementation

##### #Step 1: *Implementing a String reversal feature*

*This issue was allocated to Vítor Hugo Barros*

The first step was to develop a new method that will take a String as an input and returns the new String with the original String's characters reversed. So, in our IDE of choice (IntelliJ in this case):

```java
public static String stringReversal (String word) {

        String reversedWord = "";

        for (int i = word.length() - 1; i >= 0; i--) {

            reversedWord += word.charAt(i);

        }

        return reversedWord;

    }
```

Afterwards, let's apply it to the transformation of the input string, and send the new process to the server output:

```java
// String Reversal
String reversedInputLine = stringReversal(inputLine);

// Output
out.println(reversedInputLine);
```

Time to compile our code, test it and, if it's working, add the updated files to our repositories! 

Let's simulate the workflow on the terminal after writing the code:

```bash
1. git add TCPEchoServer.java
2. javac TCPEchoServer.java
3. java TCPEchoServer 8000 & #(running the server in background in port 8000)
4. java TCPEchoClient 127.0.0.1 8000 #(opening client using the loopback IP and port 8000)
```
Let's pretend that the code was wrong in this test at this point. After the corrections we should:

```bash
5. git add TCPEchoServer.java #(git add overwrites the previous staged version)
6. javac TCPEchoServer.java
7. java TCPEchoServer 8000 & #(running the server in background in port 8000)
8. java TCPEchoClient 127.0.0.1 8000 #(opening the client using the loopback IP and port 8000)
9. git commit -m "implemented new string reversal feature on the TCPEcho server side" #(after realizing that the code works)
10. git push
11. git tag 1.1.0 #(new minor version with a new feature)
12. git push --tags
```
And that's the implementation of our first requested feature!

___
##### #Step 2: *Implementing a case reversal feature*

*This issue was allocated to Marcelo Rocha*

Let's assume that Marcelo waited until Vítor finished implementing his allocated issue. 

The first thing to do was to pull the updated remote repository to the local repository in order to receive the changes made by Vítor to the TCPEchoServer.java file:

```bash
git pull
```

The second step was to develop a new method that would reverse the capitalization of the input string. For that we coded:

```java
public static String invertCase (String word){

    String invertCase = "";

    for (int i = 0; i < word.length(); i++){

      if (Character.isLowerCase(word.charAt(i))) {

          invertCase += Character.toUpperCase(word.charAt(i));

      } else {

          invertCase += Character.toLowerCase(word.charAt(i));

      }

    }

    return invertCase;
}
```

Similarly to step #1, we apply it on the previously reversed string, and send the new processed string to the server output:

```java
// String Reversal
String reversedInputLine = stringReversal(inputLine);

// String invert capitalization
String stringInvertedCapitalization = invertCase(reversedInputLine);

// Output
out.println(stringInvertedCapitalization);
```
Assuming that the tests will all work, we could just do this on our terminal:

```bash
1. git add TCPEchoServer.java
2. javac TCPEchoServer.java
3. java TCPEchoServer 8000 & #(running the server in background in port 8000)
4. java TCPEchoClient 127.0.0.1 8000 #(opening the client using the loopback IP and port 8000)
5. git commit -m "implemented new case reversal feature on the TCPEcho server side" #(after realizing that the code works)
6. git push
7. git tag 1.2.0 #(new minor version with a new feature)
8. git push --tags
```
Another requested feature implemented!
___
##### #Step 3: *Implementing the count of lower case characters of the output string*

*This issue was allocated to Vítor Hugo Barros*

For this last implementation, let's assume that Vítor started to work on this issue at the same time as Marcelo was working on his issue on step #2, and that Marcelo commited his work before Vitor. 

So, immediately after step #1, Vítor created a new method for counting the lower case characters of a string:

```java
public static int numberOfLowerCaseChars (String word) {

    int counter = 0;

    for (int i = 0; i < word.length(); i++) {

        if (Character.isLowerCase(word.charAt(i))) {

            counter++;

        }

    }

    return counter;

}
```

And, before implementing the feature on the server's output, Vítor tried to commit his work in the local repository and then tried to do a push. So:

```bash
1. git add TCPEchoServer.java
2. git commit -m "implemented new lowercase count feature on the TCPEchoServer"
3. git push
```
And we got an output similar to this:

```
To github.com:devops2526-1251995-1252009/devops2526-1251995-1252009.git
 ! [rejected]        master -> master (fetch first)
error: failed to push some refs to 'github.com:devops2526-1251995-1252009/devops2526-1251995-1252009.git'
hint: Updates were rejected because the remote contains work that you do
hint: not have locally. This is usually caused by another repository pushing
hint: to the same ref. You may want to first integrate the remote changes
hint: (e.g., 'git pull ...') before pushing again.
hint: See the 'Note about fast-forwards' in 'git push --help' for details.
```
Oops! We can't push our changes into the repository because Marcelo pushed a new commit before we did and now our local branch is behind!

In these cases, Git refuses to overwrite the remote history and requires us to do a pull instead to integrate the new changes.

So, let's try to pull from the remote repository:

```bash
git pull
```
And we got this output:

```
Auto-merging TCPEchoServer.java
CONFLICT (content): Merge conflict in TCPEchoServer.java
Automatic merge failed; fix conflicts and then commit the result.
```

Oops! Again! We couldn't merge the files because both of them had the same (or nearby) lines of code edited and Git cannot decide which version is the correct one.

So, we need to do the job ourselves! And nothing better for that than revisiting the [resolving conflicts](#resolving-conflicts) section of this document.

Let's assume we resolved all the conflicts, and then successfully merged and pushed the commit.

Now, we can finally integrate the new feature in the app, alongside Marcelo's code:

```java
// String Reversal
String reversedInputLine = stringReversal(inputLine);

// String invert capitalization
String stringInvertedCapitalization = invertCase(reversedInputLine);

// Counting lower case characters
int lowerCaseCount = numberOfLowerCaseChars(stringInvertedCapitalization);

// Output
out.println(stringInvertedCapitalization);
out.println("[" + lowerCaseCount + " lowercase characters]");
```

In this case, we also need to implement some changes to the client's side, in order to properly receive the processed output
from the server's side.

For that we implemented this code:

```java
while ((userInput = stdIn.readLine()) != null) {
                
    out.println(userInput);

    // Receives processed string
    String processed = in.readLine();
    System.out.println(processed);

    // Receives lowercase count
    System.out.println(in.readLine());

}
```

And now we follow the standard procedure of compiling, testing, commiting and pushing our files, assuming that everything went smoothly:

```bash
1. git add TCPEchoServer.java TCPEchoClient.java
2. javac TCPEchoServer.java TCPEchoClient.java
3. java TCPEchoServer 8000 & #(running the server in background in port 8000)
4. java TCPEchoClient 127.0.0.1 8000 #(opening the client using the loopback IP and port 8000)
5. git commit -m "integrated new lowercase count feature on the TCPEcho server and client" #(after realizing that the code works)
6. git push
7. git tag 1.3.0 #(new minor version with a new feature)
8. git push --tags
```

We pretty much had our job done at this point, but let's also assume that after the push, Vítor found a bug in his last commit and needed to revert his changes.

What to do? We can start by refreshing the concepts learned at the [undoing and fixing](#undoing-and-fixing) chapter. 

We should firstly identify the commit we want to revert to. For that we can run:

```bash
git log --oneline --graph --decorate
```

And we should get something similar to this at this point:

```
* 5221901 (tag: 1.3.0) integrated new lowercase count feature on the TCPEcho server and client
*   da47995 Merge branch 'master' of github.com:devops2526-1251995-1252009/devops2526-1251995-1252009
|\
| * b7fd3c0 implemented new lowercase count feature on the TCPEchoServer
|/ 
* 55fe265 (tag: 1.2.0) implemented new case reversal feature on the TCPEcho server side
* 18ff6ff (tag: 1.1.0) implemented new string reversal feature on the TCPEcho server side
* c6d90f8 (tag: 1.0.0) added the required files for the exercise TCPEchoClient.java and TCPEchoServer to the repository.
* c55b161 added .gitignore file to project
* 6a516d9 Initial commit
```
We can identify the commit with the bug with the hash 5221901. Since the commit was already pushed to the remote repository, our safest option is to use `git revert`.

This will not rewrite our history, and we will instead fix the bug with a new commit that reverts to the state of a previous commit of our choice. It is usually the standard practice in collaboration projects.

So, we can run

```bash
1. git revert 5221901
2. git push
```
Then, we can check again our log with

```bash
git log --graph --decorate
```

And we should get a similar result to this, showing the activity and different contributors:

```
* commit abcd1236ef13178a061579b69d97428c6d46d835
| Author: Vitor Barros <1252009@isep.ipp.pt>
| Date:   Thu Nov 13 15:00:15 2025 +0000
| 
|     Revert "integrated new lowercase count feature on the TCPEcho server and client"
| 
* commit 52219016ef13178a061579b69d97428c6d46d835 (tag: 1.3.0)
| Author: Vitor Barros <1252009@isep.ipp.pt>
| Date:   Thu Nov 13 15:00:15 2025 +0000
| 
|     integrated new lowercase count feature on the TCPEcho server and client
| 
*   commit da47995f89464b3b430e51693c984c457ccaf9aa
|\  Merge: b278b6e 27dc9ca
| | Author: Vitor Barros <1252009@isep.ipp.pt>
| | Date:   Sun Nov 16 13:29:34 2025 +0000
| | 
| |     Merge branch 'master' of github.com:devops2526-1251995-1252009/devops2526-1251995-1252009
| |     
| |     Resolved pull conflicts
| | 
| * commit 5221901ceef5cc82e77efeb8b6433113f5c9342d
| | Author: Vitor Barros <1251995@isep.ipp.pt>
| | Date:   Thu Nov 13 16:45:28 2025 +0000
| | 
| |     implemented new lowercase count feature on the TCPEchoServer
| | 
* | commit b7fd3c0d7f3a3525e130b27c3f09d4fe9bb621e2 (tag: 1.2.0)
|/  Author: Marcelo Rocha <1251995@isep.ipp.pt>
|   Date:   Thu Nov 13 16:22:37 2025 +0000
| 
|     implemented new case reversal feature on the TCPEcho server side
| 
* commit 55fe2656ef13178a061579b69d97428c6d46d835 (tag: 1.1.0)
| Author: Vitor Barros <1252009@isep.ipp.pt>
| Date:   Thu Nov 13 15:00:15 2025 +0000
| 
|     implemented new string reversal feature on the TCPEcho server side
| 
* commit c6d90f810e1047e3209e9553f1d74c222ab6a3cd (tag: 1.0.0)
| Author: Vitor Barros <1252009@isep.ipp.pt>
| Date:   Wed Nov 12 19:07:04 2025 +0000
| 
|     added the required files for the exercise TCPEchoClient.java and TCPEchoServer to the repository.
| 
* commit c55b161310d79957935ae8e0ab8b8618edc666e5
| Author: Marcelo Rocha <1251995@isep.ipp.pt>
| Date:   Wed Nov 12 17:35:43 2025 +0000
| 
|     added .gitignore file to project
| 
* commit 6a516d958132163e023a9b8920f6749d3e4c191b
  Author: vitorhsbarros <1252009@isep.ipp.pt>
  Date:   Wed Nov 12 16:14:56 2025 +0000
  
      Initial commit
```

This indicates that a new revert commit was created. As a result, our working files now reflect the project state as if the reverted commit’s changes had never been applied.

That being said, these are the changes to the code that will be undone:

On the server side:

```java
// Counting lower case characters
int lowerCaseCount = numberOfLowerCaseChars(stringInvertedCapitalization);

// Output
out.println("[There are " + lowerCaseCount + " lowercase characters] " + stringInvertedCapitalization);
```

And on the client side:

```java
while ((userInput = stdIn.readLine()) != null) {
                
    out.println(userInput);

    // Receives processed string
    String processed = in.readLine();
    System.out.println(processed);

    // Receives lowercase count
    System.out.println(in.readLine());

}
```

After this reversal process, we can fix the remaining bugs in the code and proceed with business as usual by adding, committing and pushing files to our repositories.

<hr style="height:2px; background-color:navajowhite;">

### Last considerations

There are different ways of doing similar things, and for the sake of what's requested for the class assignment, it's important to state them:

#### Alternative ways to revert specific changes within a commit

On the reversal of the previous chapter, we decided to revert the entire project to a previous commit state. But we could have used some alternative methods, such as:

- Reverting only specific lines or specific hunks from a specific file:
  - Ex: `git revert 5221901;
  - and then: `git restore --source 5221901 TCPEchoServer.java`;
    - Then we can stage and commit only the changes we want in the file we want;
  - Ex: `git checkout -p 5221901 -- TCPEchoServer.java`
    - `-p` is the patch mode, and allows us to go hunk by hunk and deciding what changes to apply.

#### Show repository activity and contributors

Although we can use git log to show us a global overview of the project's history, we can use more specific commands to pinpoint specific information about the project.

to show which is the repository’s default branch we can run:

```bash
git remote show origin
```

A command that gives us information about the remote repository named origin. It gives us the result:

```
* remote origin
  Fetch URL: git@github.com:devops2526-1251995-1252009/devops2526-1251995-1252009.git
  Push  URL: git@github.com:devops2526-1251995-1252009/devops2526-1251995-1252009.git
  HEAD branch: master
  Remote branch:
    master tracked
  Local branch configured for 'git pull':
    master merges with remote master
  Local ref configured for 'git push':
    master pushes to master (up to date)
```

We can tell the default branch of our local repository by checking the HEAD branch: *master*. Well, it's also our only branch at this point, so it would be an easy guess!

to know when the last commit was made, we can run `git log`, or more specifically:

```bash
git log -1
```

And get the latest commit made in the repository. Ex:

```
commit 7e23e2e5e30bc01e1ed3f4cd3318a0c9167a92aa (HEAD -> master)
Author: Vitor Barros <1252009@isep.ipp.pt>
Date:   Sun Nov 16 20:28:40 2025 +0000

    README.md file updated - finished Git set up and commands section
```

To show how many unique contributors have commited to the repository, we can run the `git shortlog` command, which divides the commits by contributor. We can use the following version of the command:

```bash
git shortlog -s -n
```
   
`-s` shows the number of commits per author and `-n` sorts the numbers of commits by descending order.

And get a similar result to this:

```
11  Vitor Barros
 5  Marcelo Rocha
 1  vitorhsbarros
```
___  

### Summary of part 1 of CA1 (Git Workflow)

Et voilà! With this tutorial we:

- learned how to set up and configure a local repository;
- learned how to setup a remote repository;
- understood Git's workflow and main commands;
- learned how to resolve conflicts in Git;
- developed and implemented all the required app features by using Git with only one branch;
- used the `git log` command to view the commit history of our repository;
- reverted the changes to a specific commit and explored alternative ways to achieve the same objective;
- used `git remote show origin`, a command that shows detailed information about the remote repository named origin;
- used `git log -1` to pinpoint the latest commit made;
- used `git shortlog` to identify unique contributors to the repository.

We are now ready for part 2!

<hr style="height:2px; background-color:navajowhite;">

### Using Git with branches

In this part, we will use multiple Git branches to create a collaborative workflow, instead of working directly on the master branch.
<hr style="height:2px;">

#### Analysis of the Problem

In this part of the assignment, the goal was to extend the TCPEcho applications by building on the features implemented in Part 1, while using Git branches to organize the development of the new feature.

The new feature to be implemented consists of:
- Sending the message "DevOps is cool!" from the server to the client.
- Repeating this message a number of times equal to the count of lowercase characters in the processed input string (after reversal and capitalization inversion). 
- Updating the client to correctly read and display all returned data from the server.

By the end of the implementation, the server and client will exchange information in the following order:
- Server
  - Transformations (from Part 1):
    - Reverse the characters of the input string;
    - Invert the capitalization of the string;
    - Count the number of lowercase characters.
  - New feature (Part 2):
    - Send the message “DevOps is cool!” repeated according to the lowercase character count.

- Client
  - Update the protocol to receive all data sent by the server and display it in the correct order

All main transformations and calculations occur on the server side, while the client is updated to properly receive, interpret, and present multiple outputs from the server.

In addition, the assignment required us to:
- Create a new branch named cool-devops to implement the new feature.
- Merge the completed work into the master branch and tag the final version.
- Introduce conflicting edits across branches to demonstrate Git’s merge conflict resolution process.

___

#### Design of the solution

Let’s break down the requested task and our workflow into smaller parts, focusing on branches, implementation, and merging processes.

As requested, for this part of the assignment, we created and used several branches to organize our work:
- `master`: The master branch where  a stable version of the application is stored;
- `client`: A branch created to implement client-side updates and separate the development from master;
- `cool-devops`: A shared branch, where we implemented the new feature of sending the message “DevOps is cool!” multiple times.

The `cool-devops` branch was shared so that both of members (Marcelo Rocha and Vítor Hugo Barros) could collaborate on the same feature simultaneously. This allowed us to work in parallel while keeping changes isolated from the master branch until they were tested and ready to be merged.

For the implementation of the new feature, we reused the methods developed in Part 1, including:
- `stringReversal(String input)` – reverses the characters of the input string;
- `invertCase(String input)` – inverts the capitalization of each character;
- `numberOfLowerCaseChars(String input)` – counts the number of lowercase characters.

Once the new feature was implemented on the cool-devops and client branches, we merged both branches together, tested the integrated feature, and then merged the client branch into master.

We understand that, in a professional context, repositories often have rulesets that automatically protect the main/master branch against changes, enforcing a pull request that will start a code review process. 

So, to simulate that workflow and synchronize our work with the remote repository, we created a pull request. This allowed us to review and integrate changes in a controlled manner, ensuring that the master branch always contained a stable and fully tested version of the application.


For ease of implementation, we decided to divide the development of this assignment into several steps. We used GitHub's issues tool to create tasks and allocate them between the collaborators. 

For this section of the assignment, the issues included:

2. Develop new features for the TCPEcho app using Git with several branches: 
   1. Create a local branch named client; 
   2. Create and share the cool-devops branch;
   3. Implement the “DevOps is cool!” message generator function on the cool-devops branch;
   4. Update the TCPEchoClient to handle the new feature on the client branch;
   5. Merge cool-devops into client and test the integrated feature;
   6. Merge client branch into master and perform a pull request; 
   7. Update README.md.

As in the previous part of the assignment, each issue was assigned to one or both collaborators, depending on the nature of the task.
<hr style="height:2px;">

#### Implementation

##### #Step 1: *Create a local branch named client*

*This issue was allocated to both members*

This was the setup phase. Before starting any new feature, we created a separate branch called client so we could update the TCPEchoClient file without affecting the master branch.

```bash
git branch client
```
___
##### #Step 2: *Create and share the cool-devops branch*

*This issue was allocated to Vitor Hugo Barros*

Now let's create the cool-devops branch locally, which will be used to develop the server-side feature. 


We can create the branch and switch to it using this command:

```bash
git switch -c cool-devops
``` 
*Note: If you did not use this command to create the cool-devops branch, make sure you are in the cool-devops branch before continuing.*

Afterward, let's share the branch to the remote repository so that it is available for both collaborators:
```bash
git push -u origin cool-devops
```
This command pushes the local cool-devops branch to the remote repository `origin` and sets the upstream tracking, which means future `git push` and `git pull` commands will automatically know which remote branch to synchronize (track) with.

With this, we now have a shared branch.

<<<<<<< HEAD
Now, the other collaborator should fetch the branch from the remote repository and switch to it locally so they can start working on it. **He should be on the master branch**.
=======
Now, The other collaborator should fetch the branch from the remote repository, create a local branch that tracks the remote branch and switch to it locally so they can start working on it. **He should be on the master branch**.
>>>>>>> 202e5ee4e83cf8cceec5e8beaa1411e58936f329

```bash
git fetch origin
git switch -c cool-devops origin/cool-devops
```
- `git fetch origin` downloads all branches and updates from the remote.
- `git switch -c cool-devops origin/cool-devops` creates a local branch named cool-devops that tracks the remote branch and switches to it.

If we run git branch now, we should see all the necessary branches available locally:
```
  client
* cool-devops
  master
```

<<<<<<< HEAD
To create merge conflicts with the client branch later, we added a small note in the TCPEchoClient.java and TCPEchoServer files.
=======
To simulate merge conflicts with the client branch later, we add a small note in the TCPEchoClient.java and TCPEchoServer files.
>>>>>>> 202e5ee4e83cf8cceec5e8beaa1411e58936f329
___

##### #Step 3: *Implement the “DevOps is cool!” message generator function*

*This issue was allocated to Marcelo Rocha*

Firstly, let’s recall what we did in Part 1: in the server loop, we read the client’s input, reversed the string, inverted its capitalization, counted the lowercase characters, and sent both the transformed string and the lowercase count back to the client.

Now, we need to extend this functionality with the new feature:

```java
    // Output

    out.println(stringInvertedCapitalization);
    out.println("[" + lowerCaseCount + " lowercase characters]");
    out.println(lowerCaseCount);

    for (int i = 0; i < lowerCaseCount; i++){
        
        out.println("DevOps is cool!");
        
    }
```

- First, we send the processed string and the count of lowercase characters to the client;
- Then, we send the number of lowercase characters so the client knows how many times to expect the message “DevOps is cool!”;
- Finally, the server sends the message “DevOps is cool!” repeated that many times.

After implementing the feature locally, we need to commit the changes on the cool-devops branch:
```bash
git add TCPEchoServer.java
git commit -m "Implemented 'DevOps is cool!' message generator"
```
Next, we need to push the branch to the remote repository so the other collaborator can fetch it:
```bash
git push origin cool-devops
```

To create merge conflicts with the client branch later, we also added a small note in the TCPEchoClient.java file.
___
##### #Step 4: *Update the TCPEchoClient to handle the new feature*

*This issue was allocated to Vitor Hugo Barros*

To handle the new server feature, we need to update the protocol in TCPEchoClient on the client branch so it can read and display all the extra data from the server. So:
```java
while ((userInput = stdIn.readLine()) != null) {
    

    out.println(userInput);

    // Receives processed string
    String processed = in.readLine();
    System.out.println(processed);

    // Receives lowercase count
    System.out.println(in.readLine());

    // Receives lowercase number of messages from server
    int count = Integer.parseInt(in.readLine());

    for (int i = 0; i < count; i++) {

        String message = in.readLine();
        System.out.println(message);

    }

}
```
Here’s what happens in a nutshell:
- We send the user input to the server;
- The client receives the processed string and prints it;
- Then it reads how many lowercase characters were in the string;
- Lastly, it prints each “DevOps is cool!” message, one for every lowercase letter.

After implementing the feature locally, we need to commit the changes on the client branch:
```bash
git add TCPEchoClient.java
git commit -m "Updated the protocol on the TCPEcho client"
```
___
##### #Step 5: *Merge cool-devops into client and test the integrated feature*

_This issue was allocated to Vitor Hugo Barros_

After completing the server-side feature in the cool-devops branch and the client-side updates in the client branch, we need to merge the two branches to test the feature.

First, we switch to client branch:
```bash
git switch client
```
and then merge cool-devops branch to client:
```bash
git merge cool-devops
```
Since we previously added some small notes to the files, conflicts may appear. We resolve them by following the steps described in the [resolving conflicts](#resolving-conflicts) section of this document. After the resolution of this conflict we need to commit to complete the branch merging process. If there are no conflicts, we wouldn't need to commit to complete the merge (we would have a fast-forward merge).

Once resolved, we perform tests:
```bash
1. javac TCPEchoServer.java TCPEchoClient.java 
2. java TCPEchoServer 8000 & #(running the server in background in port 8000)
3. java TCPEchoClient 127.0.0.1 8000 #(opening the client using the loopback IP and port 8000)
```
Assuming that the tests will all work, there's nothing to commit.

___
##### #Step 6: *Merge client branch into master and perform a pull request*

_This issue was allocated to Marcelo Rocha_

Now that our new feature development is tested and finalized, we can integrate it into the operational line by merging it into the master branch!
As before, some conflicts may appear during the merge, but we can resolve them just like we did previously.

```bash
git switch master
git merge client
```
Congratulations! We have reached the end of the feature development and successfully integrated it into the working project.

We can now mark this release with an annotated tag:
```bash
git tag 1.4.0 -m "Release version 1.4.0"
```

Finally, we can push our project to the remote repository to share the latest changes:
```
#push master and tags to remote
git push origin master --tags 

# To https://github.com/devops2526-1251995-1252009/devops2526-1251995-1252009.git
#  ! [rejected]        master -> master (protected branch hook declined)
# error: failed to push some refs to 'https://github.com/devops2526-1251995-1252009/devops2526-1251995-1252009.git'
# hint: Updates were rejected because the branch 'master' is protected.
# hint: You must open a pull request on GitHub and have it approved before changes can be merged.
# hint: See https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/about-protected-branches
```
Well, that’s a surprise!

If the ruleset of the repository is properly configured, any changes to the master branch are controlled to prevent errors from being introduced. Rulesets can be applied to ensure that any modification to a protected branch requires team approval.

This is where a **pull request** comes in. It allows us to request that changes from a branch be merged into the master branch. Team members can review the code, discuss, and approve the changes before they are incorporated. This keeps the master branch stable and fully operational, while still enabling collaboration, shared responsibility and controlled integration of new features.
___

#### Repository log

To review the final state of our repository and see the complete history of commits, merges, and contributors, we can use the following command:

```bash
git log --graph --decorate
```
And we should get a similar result to this, showing the branches, activity and contributors:
```
* commit d71049a40328e7318bdf6e9aec42066a049fa21e
| Merge: 86c246a 77b3087
| Author: Marcelo Rocha <1252009@isep.ipp.pt>
| Date:   Thu Nov 21 18:11:34 2025 +0000
|
|     Pull request #23 to push to the remote repository
|
|
*   commit 936406682da421f43bf86e37f670aabdc3a42c57 (tag: v1.3.0)
|\  Merge: 1bf0cbd f0fdee8
| | Author: Marcelo Rocha <1251995@isep.ipp.pt>
| | Date:   Fri Nov 21 17:45:12 2025 +0000
| | 
| |     Final merge after resolving conflicts
| | 
| | 
| *   commit 1bf0cbd9b5ecc3d420a3a92aff5e7f37f671db9b
| |\  Merge: 86c246a f20b0cd
| | | Author: Vitor Hugo Barros <1252009@isep.ipp.pt>
| | | Date:   Fri Nov 21 16:40:19 2025 +0000
| | | 
| | |     Merged cool-devops into client and resolved conflicts
| | | 
| | | 
| * | commit f20b0cd962bcdc7a990b464dfe4d1274d2362620
| | | Author: Vitor Hugo Barros <1252009@isep.ipp.pt>
| | | Date:   Fri Nov 21 16:37:29 2025 +0000
| | | 
| | |     Implemented client-side support for "DevOps is cool!" messages
| | | 
| | | 
| | * commit f20b0cd962bcdc7a990b464dfe4d1274d2362620
| | | Author: Marcelo Rocha <1251995@isep.ipp.pt>
| | | Date:   Fri Nov 21 15:55:10 2025 +0000
| | | 
| | |     Added server feature: repeat "DevOps is cool!" N times
| | | 
| | |     TCPEchoClient file altered to trigger merge conflict
| | | 
| | | 
* | | commit 4c2a8f1
| | | Author: Marcelo Rocha <1251995@isep.ipp.pt>
| | | Date:   Fri Nov 21 14:10:20 2025 +0000
| | | 
| | |     Created conflicting change on master to trigger merge conflict
| | | 
| |/  
| * commit d8421a3
| | Author: Vitor Hugo Barros <1252009@isep.ipp.pt>
| | Date:   Fri Nov 21 13:40:02 2025 +0000
| | 
| |     Initial setup for client-side message reading
| | 
|/  
* commit e0dfb63e9d8901c39b1b3255c31b40ac0381c7e3 (tag: ca1-part1)
| Author: Vitor Barros <1252009@isep.ipp.pt>
| Date:   Thu Nov 20 00:57:40 2025 +0000
|
|     Completed CA1 - part1 of README file
```
___

### Last considerations

#### Show Local Branches and Their Remote Tracking Branches

To make sure both collaborators are on the right branches and can safely push or pull changes, we need to check our local and remote branches. Git commands can show which branches exist locally, which remote branches they track, and the latest commits, helping everyone stay aligned and avoid conflicts.

As seen before, to get the list of local branches we can use `git branch` and the output should be:
```
  client
  cool-devops
* master
```

To see the local branches along with their corresponding remote tracking branches, we use:
```bash
git branch -vv
```
This command shows the local branches, the remote branch they track, and the last commit message on each branch.

Based on our workflow, the output should look like:
```
  client        a24b567 Merged cool-devops into client and resolved conflicts
  cool-devops   ecfa4e6 [origin/cool-devops] Added server feature: repeat "DevOps is cool!" N times
* master        f3d4c50 [origin/master] Final merge after resolving conflicts
```

- client is a local branch, so it does not show a tracked branch;
- cool-devops is a branch that exists both locally and on the remote repository as origin/cool-devops;
- master tracks origin/master, which is the main branch on the remote repository
___

### Summary of part 2 of CA1 (Git Workflow)

With this tutorial we:
- learned how to create and work with multiple branches;
- shared branches with the remote repository and tracked them;
- learned how to work on shared branches between team members;
- develop and implemented a new feature “DevOps is cool!” on the server and updated the client to handle it;
- merged branches and resolved conflicts;
- learned how to keep local and remote branches in sync and maintain a stable main branch;
- used pull requests to safely merge changes into master.

<hr style="height:2px; background-color:dodgerblue;">

# Chapter 2 - An overview of alternative version control systems

Before we dive into the different version control systems available, let’s quickly refresh our understanding of what a version control system is and how it functions.

## Version Control Systems

A Version Control System (VCS) is a tool that monitors changes of a project's files over time, records who made the change and why, and allows developers to revisit or revert to previous versions when needed, ensuring that every modification is recorded and recoverable. Resulting in a detailed and structured __history of the project’s evolution__, that makes it easier to trace the origin of bugs and review past decisions.

It also enables developers to collaborate and work simultaneously on the same codebase without interfering with one another’s changes by using __branches__. 

__Main__ or __master__ is where the stable and operational version of the project is, denominations may vary depending on the VCS. A __branch__ is a separate line of development within a repository, like a parallel timeline, where is possible to make changes without interfering with the main/master branch.

Teams can work on new features, bug fixes, or experiments in separate branches while keeping the main project stable and operational.
```
main branch:            (A)---(B)----(E)-------------(H)-----(I)
                                \      \             /
new feature branch:              \     (F)---------(G)
                                  \
test branch:                      (C)------(D)
```

Ultimately allows developers to work faster, collaborate effectively and keep complex projects organized and stable from start to finish.

<hr style="height:2px; background-color:dodgerblue;">

Now that we understand what a version control system is and why it plays such an important role in software development, we can take a closer look at the different systems that exist. Not all version control systems operate the same way, some are built for a single user working on one machine, while others support large, distributed teams. To better understand their strengths and how they influence collaboration, let’s explore the three types of version control systems.

### Local Version Control Systems (LVCS)

A Local Version Control System operates solely on your personal computer without any connection to a remote repository. All changes and log of the project is stored in each own isolated repository.
This setup has limited collaboration and sharing capabilities with other developers, only one contributor at a time.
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
- Simple and easy to use, with easy setup and simple workflow;
- Fast, since the data is stored locally;
- No network dependency, works offline;
- Uses few resources so is very lightweight.

Cons:
- Single user focused with limited collaboration;
- Does not allow branching/merging;
- Difficult to manage large and complex projects;
- Risk of lost data since is only stored in one place.

Some example tools: Revision Control System, Source Code Control System, etckeeper and Project Revision Control System.
<hr style="height:2px; background-color:dodgerblue;">

### Centralized Version Control Systems (CVCS)

A Centralized Version Control System uses a single central server to store all files and all versions of a project. This allows multiple users to connect to the server and access or modify the files, making it easier to collaborate, organize and coordinate work, and to manage and track a project's evolution.
```
                     ┌────────────────────────┐
                     │       Repository       │
                     │    (Central Server)    │
                     └────────────────────────┘
                      ^  │      ^  │      ^  │             
                      │  │      │  │      │  │
           --commit---   │      │  │      │   ---update--        
          │   --update---  commit  update  ---commit--   │
          │  │                  │  │                  │  │
          │  v                  │  v                  │  v
  ┌───────────────┐      ┌───────────────┐      ┌───────────────┐
  │ Working Copy  │      │ Working Copy  │      │  Working Copy │
  │ (Developer 1) │      │ (Developer 2) │      │ (Developer 3) │
  └───────────────┘      └───────────────┘      └───────────────┘
```
Pros:
- Simple setup;
- Easy to understand the workflow, only one server;
- Allows greater control, easy to manage permissions and access;
- No conflicts, every team member works on the same repository.

Cons:
- Limited branching;
- Dependency on a network connection;
- Risk of lost data, all date is stored on a single server;
- Can cause heavy load on the server, depending on the team;
- Not ideal for global or remote teams.

Some example tools: Subversion, Perforce Helix Core, Concurrent Versions System, Team Foundation Version Control and IBM Rational ClearCase.

<hr style="height:2px; background-color:dodgerblue;">

### Distributed Version Control Systems (DVCS)

A Distributed Version Control System consists of multiples repositories. Each developer has a complete copy of the entire remote repository, including all versions, stored in the local repository. This allows developers to make changes to a project, commit and review them locally  without connection to the remote server. Changes can be shared between users by pushing and pulling them from the central server.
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
- Resilient, there's multiple repositories with the complete project;
- Performance, task are made on developers own machine;
- No network dependency, every developer has a complete copy for offline work;
- Branching, easy to manage multiple branches and parallel development.

Cons:
- Local storage needed;
- More complex system, structure and concepts like merging can be harder to understand;
- Conflicts, team members can work on the same file and make changes.

Some example tools: Git, Mercurial, Fossil and Darcs.

<hr style="height:2px; background-color:dodgerblue;">

## Alternative Tools Compared to Git
Now that the three main types of version control systems have been introduced, lets take a closer look at how specific tools from each category compare to Git.

In this next section, we will explore alternative version control systems and see how each one handles the same tasks by Git, like tracking changes, managing branches, syncing updates, and marking releases.

### 1. Mercurial (hg)
Mercurial, like Git, is a distributed system. Internally, it functions similarly to Git by keeping snapshots of the repository connected by hashes, but instead of being as adaptable as Git, it adopts a more systematic methodology.

Unlike Git, which stores files directly in the local storage, Mercurial organizes its repository around revision logs. These revision logs allows Mercurial to track file changes, metadata, repository snapshots while ensuring good performance, even on large projects.

Mercurial’s approach to branching is also different. It encourages the use of long branches stored in the repository’s history, where as Git encourages the creation of short branches. This more conservative development practices, release cycles, and changes make it appealing to teams that prefer stability and predictable workflows.


### 2. Subversion

Subversion's main difference from Git is that it's centralized, meaning the repository is stored in a single central server, as explained earlier. Because of this architecture, where every update, commit, and history log interacts with the central repository, Subversion functions more like a conventional client–server application. Although this restricts offline work, it offers a highly controlled and predictable workflow, that may appeal to organizations with strict access regulations.

SVN uses a transactional filesystem to store repository history. Instead of Git’s snapshots, Subversion tracks file-by-file changes, storing them in deltas (differences between consecutive data points) managed by the repository’s backend, that handles the behind-the-scenes storage, management, and access. This allows SVN to efficiently manage large binary files.

In SVN, branches aren't treated as unique entities like in Git or Mercurial, they are simply a copy of a directory inside the repository, making them very lightweight.

### 3. Fossil
Fossil is a distributed version control system, but what makes it unique fit is its all-in-one design.
Unlike Git or Mercurial, Fossil includes not only a version control but and an integrated bug tracker, wiki, web interface, and a project forum for discussions. All of this components are all stored in a compact SQLite database, a lightweight database that stores all data in a single file. This makes the project self-contained, consistent across platforms and easy to manage.

Fossil keeps all repository data inside this SQLite database.  This allows it to generate built-in visualizations of project history, branches, and changes quickly.

Fossil  philosophy encourages frequent synchronization with the main server rather than long diverging branches. Developers can work offline  with their own copy of the repository, but regular synchronization keeps the project unified. This makes Fossil suitable for small or medium sized teams that want a simple, contained environment without relying on external tools.

### 4. Perforce (Helix Core)

Perforce is a centralized version control system that was created for large, high performance projects, especially for enterprises that work with heavy content files, such as games engines, multimedia assets, or complex software.
Unlike Git, Perforce treats all files as text based snapshots and blobs, and versioned files are stored in an optimized server-side repository. The server keeps all file history and details, while users work only with latest version they need.

Compared to Git, Perforce’s branching and merging system is called streams. These streams define wheres changes should be shared between different parts of the project, providing a clear and controlled merging process, so its ideal for parallel development.

Perforce also supports file locking, which helps to prevent conflicting edits to large binary asset, something Git cannot handle, unless extensions like Git LFS are used.
Because everything is stored on a central server, Perforce focuses on a controlled collaboration, structured workflows, and strict access permissions. This system also supports detailed inspect logs and monitoring, which is why widely used in industries as AAA game development, film production, and large enterprise software.

### 5. Revision Control System (RCS)

RCS is one of the earliest version control systems and works locally. Unlike Git, which is distributed and manages complete repository snapshots, RCS operates at the file level. These files contain the deltas, metadata, and revision required to reconstruct any previous version.

RCS handles files independently, meaning that each file’s history is stored and versioned separately. This simplifies RCS, but also restricts its ability to monitor changes across many files in one grouped commit. Since RCS revisions are file-specific, versioning an entire project requires manually grouping revisions or following strict naming rule.

RCS’s workflow is built around checking out a file for editing, applying changes, and checking it back in, it is possible to lock a file to prevent concurrent files. This architecture is well suited to single-user development or very strict workflows. Its simplicity and lack of external infrastructure also make it ideal for local-only version control tasks.

However, because it lacks branching, merging, distributed collaboration, and multi-file commits, it is not as suitable for complex or collaborative software development as systems like Git.
<hr style="height:2px; background-color:dodgerblue;">

## Situations Where They Might Be Used

| VCS            | Type                    | Collaboration<br/> Model | Typical <br/>Project Size | Key Features / <br/>Strengths                             | Best Use Cases / <br/>Notes                        |
|----------------|-------------------------|--------------------------|---------------------------|-----------------------------------------------------------|----------------------------------------------------|
| __Git__        | Distributed             | Multi-user, push/pull    | Small to very large       | Distributed, branching/merging, offline work              | Open-source, distributed teams, flexible workflows |
| __Mercurial__  | Distributed             | Multi-user, push/pull    | Small to very large       | Simpler commands than Git, revision logs, structured      | Teams valuing simplicity, predictable workflows    |
| __Subversion__ | Local                   | Single-user              | Small                     | File level versioning, lightweight, offline               | Single user projects, small assignments            |
| __Fossil__     | Distributed, all-in-one | Multi-user, push/pull    | Small to medium           | Integrated wiki, bug tracker, project forum, SQLite based | Self-contained projects                            |
| __Perforce__   | Centralized             | Central server           | Small to very large       | Handles large binaries, streams, file locking             | Enterprise software, games, multimedia projects    |                                               
| __RCS__        | Centralized             | Central server           | Small to large            | Transactional commits, controlled access                  | Enterprise projects, regulated environments        |
<hr style="height:2px; background-color:dodgerblue;">

## Design of Solution With Alternative Tools
In this section, we will explore different workflows, each representing a different type of version control system, to see how they handle the class assignment.
###  1. Mercurial

**#Step1: Person A – _Initial Setup_**
- Person A creates the mercurial remote repository and adds the project files;
- The first commit is pushed to the shared repository;
- Initial version is tagged as 1.1.0;

**#Step2: Person B – _String Reversal_**
- Person B pulls the latest version from the remote repository;
- Implements the string reversal feature on their local machine;
- Commits the changes and pushes them to the remote repository;

**#Step3: Person A – _Capitalization Swap_**
- Person A pulls the new updates to get Person B’s work;
- Implements the capitalization swap feature;
- Commits the changes and pushes them to the remote repository;

**#Step4: Person B – _Arbitrary Length Strings & Lowercase Count_**
- Person B pulls Person A’s changes;
- Implements the arbitrary length string and the lowercase character counting features;
- Commits the changes and pushes them to the remote repository;

**#Step5: Person A – _Send lowercase character count times message "DevOps is cool!" _**
- Person A pulls Person B’s changes;
- Implements the function that generate the required number of "DevOps is cool!" messages and updates the protocol on the server side;
- Updates the protocol on the client side;
- Both team members test the final version;
- Commits, adds final tag and pushes the final changes;

###  2. Perforce
_Note: Since Mercurial is a distributed system and Perforce is centralized, the overall workflow is very similar. 
 The main difference, as discussed, is that Perforce requires a connection to the central server for most operations, and there are no push/pull steps because all changes are saved directly to the remote repository._

###  3. RCS
_Note: Since RCS works locally, only one person can edit at a time, so the team must share the computer._

**#Step1: _Person A - Initial Setup_**
- Person A sets up the project folder and adds the project files;
- Initial version is tagged as 1.1.0;

**#Step2: _Person B – String Reversal_**
- Person B takes over the computer to implement the string reversal feature;
- Files are saved after completion;

**#Step3: _Person A – Capitalization Swap_**
- Person A takes over the computer after Person B finishes;
- Implements the capitalization swap feature and saves the file;
- Changes are saved;

**#Step4: _Person B – Arbitrary Length Strings and Lowercase Count_**
- Person B uses the computer again to implement arbitrary length strings and counting lowercase features;
- Changes are saved;

**#Step5: Person A – _Send lowercase character count times message "DevOps is cool!" _**
- Person A takes over the computer after Person B finishes;
- Implements the function that generate the required number of "DevOps is cool!" messages and updates the protocol on the server side;
- Updates the protocol on the client side;
- Both team members test the final version;
- Changes are saved, implementation is done!


<hr style="height:2px; background-color:dodgerblue;">

# Chapter 3 - Subversion

**Subversion** (`svn`) was chosen as the alternative version control system to be implemented in this class assignment.

As described [previously](#2-subversion), Subversion is different from Git, as it is a *centralized version control system* instead of a *distributed version control system*.

That means that collaborators do not keep the full history of the project in their local machines and instead have only one working copy of the latest state of the project. 
Every commit is stored in the online repository.
Because of this fact, this system will provide us with a slightly different workflow compared to Git.

<hr style="height:2px; background-color:navajowhite;">

### Before everything - Installing and Setting up Subversion

The very first step to use a git workflow is to install Subversion on our machine.

Since we are in the macOS environment, we can just use brew to install Subversion (similarly to Git), by running:

```bash
brew install subversion
```
After the installation process, check if the operation was successfull by running:

```bash
svn -- version
```

if you get a similar result to 

```bash
svn, version 1.14.5 (r1922182)
   compiled Nov 27 2024, 21:22:28 on arm-apple-darwin24.4.0

Copyright (C) 2024 The Apache Software Foundation.
This software consists of contributions made by many people;
see the NOTICE file for more information.
Subversion is open source software, see http://subversion.apache.org/

The following repository access (RA) modules are available:

* ra_svn : Module for accessing a repository using the svn network protocol.
  - with Cyrus SASL authentication
  - handles 'svn' scheme
* ra_local : Module for accessing a repository on local disk.
  - handles 'file' scheme
* ra_serf : Module for accessing a repository via WebDAV protocol using serf.
  - using serf 1.3.10 (compiled with 1.3.10)
  - handles 'http' scheme
  - handles 'https' scheme

The following authentication credential caches are available:

* Mac OS X Keychain
```

it means that we now have Subversion installed.

---

Unlike Git, we do not have commands that directly alter our configurations and instead need to manually configure the default state of subversion by editing its config file:

```bash
nano ~/.subversion/config
```

There we can perform some common tweaks, such as enabling automatic properties on new files (auto-props), or to allow subversion to cache passwords (handier, but less secure).

For the sake of this tutorial we will leave the configurations in their default state.

<hr style="height:2px; background-color:navajowhite;">

### Creating a Subversion repository

Unlike Git, Subversion is a centralized VCS. This means that we, and all other collaborators, will have one centralized repository (that can be hosted locally or remotely) and will only be working with copy of the project in our local machine.

There are two main ways of creating a new Subversion repository:

1. Create a local repository and then make it centralized:
   1. Take a local directory and turn it into a local Subversion repository (```svnadmin create /path/to/repo```);
   2. Make it accessible to others by starting a local network SVN server, running it as a daemon and specifying the root repository folder (`svnserve -d -r ~/svnrepos`);
2. Checking out (cloning) an existing Subversion repository from elsewhere and place it in a local directory (`svn checkout <repository_url> <local_directory>`).

With `svn checkout`, users download the latest snapshot of the centralized repository. Now they can make changes, commit and update directly to/from the centralized repository.

There are several web-based platforms for version control and collaboration that support Subversion (Assembla, Cloudforge or RiouxSVN, to name a few). The chosen one for this guide was **Assembla**.

<hr style="height:2px; background-color:navajowhite;">

### Setting up a web-based repository on Assembla

Setting up a web-based repository on Assembla turns out to be a very similar process to GitHub. 

There are some small changes in syntax for similar functions (issues vs ticket list for ex.), but you should not have any difficulties if you understood
the [setting up a web-based repository on Github](#setting-up-a-web-based-repository-on-github) section.

Assembla also provides a good [get started](https://articles.assembla.com/en/articles/748176-get-started-with-svn) page to help you out with this process.

<hr style="height:2px; background-color:navajowhite;">

### Connecting our local machine to Assembla

Before we are able to checkout (clone) the online repository created on the previous step to our local machine, we need to establish a secure connection with Assembla.

Currently, there are two ways to establish this connection:

- HTTPS, accessing by username/password;
- SSH, by sharing our public SSH key on Assembla;
- SVN Credential Caching, by caching our credentials locally (less secure).

We chose to work on our Assembla repository by establishing a **HTTPS** connection.

<hr style="height:2px; background-color:navajowhite;">

### Checking out a repository

Now it's time to checkout (or in Git syntax, to clone) a working copy of the remote repository into our local machine.

The first thing to do is to create or select a directory in our local machine to function as the root folder of the Subversion repository. Navigate into it:

```bash
cd /Users/vitorbarros/switchdev/devopsCA/devops2526-1251995-1252009_svn/
```
Afterwards, we need a URL to access our repository on Assembla. On the **Checkout** tab of our Assembla hosted repository, we can select **HTTPS** and copy the URL that is presented.

Let's checkout a working directory from our Assembla repository by using the ```svn checkout``` command, with the URL that we just copied and our destination directory (our current one in this case) marked with ```.```:

```bash
svn checkout https://eu-subversion.assembla.com/svn/devops2526-1251995-1252009^devops2526-1251995-1252009.devops2526-1251995-1252009/ .
```

and if the message shown after the command looks like this (you should have less items, as this is a `svn checkout` for a later revision):

```bash
A    devops2526-1251995-1252009^devops2526-1251995-1252009.devops2526-1251995-1252009/CA1
A    devops2526-1251995-1252009^devops2526-1251995-1252009.devops2526-1251995-1252009/CA1/CA1-ignore.txt
A    devops2526-1251995-1252009^devops2526-1251995-1252009.devops2526-1251995-1252009/CA1/README.md
A    devops2526-1251995-1252009^devops2526-1251995-1252009.devops2526-1251995-1252009/CA1/TCPEchoClient.java
A    devops2526-1251995-1252009^devops2526-1251995-1252009.devops2526-1251995-1252009/CA1/TCPEchoServer.java
A    devops2526-1251995-1252009^devops2526-1251995-1252009.devops2526-1251995-1252009/root-ignore.txt
 U   devops2526-1251995-1252009^devops2526-1251995-1252009.devops2526-1251995-1252009
Checked out revision 9.
```
This means the operation was successful. Nevertheless there are two more ways we can confirm the success of this operation, either by running the command:

````bash
ls -a /Users/vitorbarros/switchdev/devopsCA/devops2526-1251995-1252009_svn/devops2526-1251995-1252009^devops2526-1251995-1252009.devops2526-1251995-1252009
````
And noticing that there is a hidden **.svn** directory that was created on our root project folder.

Or alternatively, by running:

```bash
svn info
```
and if the command results in something similar:
```bash
Working Copy Root Path: /Users/vitorbarros/switchdev/devopsCA/devops2526-1251995-1252009_svn/devops2526-1251995-1252009^devops2526-1251995-1252009.devops2526-1251995-1252009
URL: https://eu-subversion.assembla.com/svn/devops2526-1251995-1252009%5Edevops2526-1251995-1252009.devops2526-1251995-1252009
Relative URL: ^/
Repository Root: https://eu-subversion.assembla.com/svn/devops2526-1251995-1252009%5Edevops2526-1251995-1252009.devops2526-1251995-1252009
Repository UUID: 4cd83213-068e-45b9-b7df-4b0596e35894
Revision: 9
Node Kind: directory
Schedule: normal
Last Changed Author: vitorhsbarros
Last Changed Rev: 9
Last Changed Date: 2025-11-18 10:58:37 +0000 (Ter, 18 Nov 2025)
```
We can rest assured that the checking out was successful.

At this point, ```svn checkout``` retrieved a working copy of the project from the remote repository in Assembla to our local machine in our specified directory.

We're closer to start developing our app, but there are still some final important details to take care of.

<hr style="height:2px; background-color:navajowhite;">

### README and configuring ignored files

___

#### README

Like GitHub, Assembla recognizes .md (markdown) files. We invite you to read the [README section in Chapter 1](#readme), as the exact same logic applies for Subversion.
___

#### Ignored Files

Unlike Git, Subversion does not support a file similar to .gitignore, where we can list all the files Git should ignore and not track for the entire project.

Instead, we will need to configure them manually for **each directory**, as the `svn:ignore` command is directory specific and all changes to the properties need to be commited separately and per directory.

For ease of use, we decided to create a .txt file (you can decide to hide them or not), for each directory, with the list of files we want ignored. Afterwards we can add the content of those files 
to the list of the SVN repository's ignored files. This way, we always have the ignored files list at hand, and we can quickly update and reconfigure the svn ignore files list.

It's not the only way to do it, but it is handier when dealing with a large number of ignored files.

Let's take the root folder as our example.

First, we need to create a .txt file with the type of files we don't want SVN to track:

```bash
nano -l root-igonore.txt
```

And then populate it with the type of files you want SVN to not track. The syntax is almost the same as in the .gitignore file:

```
*.log
*.class
*.jar
*.war
*.nar
*.ear
*.zip
*.tar.gz
*.rar
hs_err_pid*
replay_pid*
.DS_Store
```

Save and exit the file.

Now, we need to apply the configuration. Inside our root folder we can run:

```bash
svn propset svn:ignore -F root-ignore.txt .
```

To check the success of this operation, we can run:

```bash
svn propget svn:ignore .
```
And we should be getting the same list of files to not be tracked by Subversion as the ones we inserted in our .txt file.

To finish off everything, we need to commit these changes:

```bash
svn commit -m "Configured ignore patterns"
```

Our list of ignored files is now configured!

Let's move on to...

<hr style="height:2px; background-color:navajowhite;">

### Understanding Subversion workflow

Subversion has many similarities to Git, but there are some caveats.

SVN uses a centralized model, which means there is only one main repository that everyone works with. Instead of multiple local repositories (like in Git), SVN works with our local working copy and the central server with equal measure.

There are basically two main places where your files live:
- Your working copy (your local files on disk)
- The central repository (on the SVN server)

Using the same manufacturing analogy as before:
- The working copy is our *factory*, the place where we can create and edit all of our files;
- The central repository is the *regional distribution center*, the one source of truth where everyone sends their updates and retrieves the latest work; 

So, unlike Git, there is no staging area, nor any local repository. The files go straight from the working directory to the remote server.

Even though there is no staging area, SVN still tracks uncommitted changes in our working copy. It's not like the *shipping bay* of our factory, but more like a shipping log.

So, what we change locally is exactly what we commit. It’s a simpler process, but requires extra care because there are less safety margins.

#### Main Subversion commands

#### Adding and commiting files

The table below demonstrates the main commands to **move** changes between the two areas:

| Local Directory (Working Copy)                            | Central Repository (Assembla) |
|-----------------------------------------------------------|----------------------------|
| Make changes / `svn add` (for new files) / `svn commit` → | Receive updates            |
| Receive updates                                           | ← `svn update`             |

From local to remote:

- `svn add <file>` tells SVN to start tracking a **new** file so it can be committed (SVN does not track unadded files);
- `svn commit` sends all modified and added files directly from the working copy to the central repository.

From remote to local:

- `svn update` downloads the latest committed changes from the central repository into our working copy (may produce conflicts if both sides modified the same lines).

#### Checking status, history and differences

Similarly to Git, Subversion gives us three important commands to check the status, history and differences between our local machine and remote repository:

- `svn status` shows what's happening **right now** in our working copy:
    - files that were modified;
    - new files that are not added to version control yet;
    - files scheduled for addition or deletion;
    - conflicts that may exist after an update.

- `svn log` shows the **history** of commits in the central repository:
    - each revision is a snapshot of the project at a point in time;
    - shows revision number, author, date, and the commit message;
    - includes all changes made by every collaborator, not just locally.

- `svn diff` shows the **changes** between different versions of our files:
    - `svn diff` compares the changes between the working copy and the base version you last updated;
    - `svn diff -r <rev1>:<rev2>` compares the changes between two different repository revisions;
    - `svn diff -r HEAD -- file` compares your current working file with the latest version in the repository.

#### Undoing and fixing

Because we are dealing with two different kinds of version controlled systems, this time there will be some bigger differences between Git and Subversion.

Subversion has commands to undo and fix mistakes in our working copy or repository:

| Local Directory (Working Copy)        | Central Repository (Assembla) |
|---------------------------------|-------------------------------|
| `svn revert <file>`              | `svn merge -c -REV <url>`     |

- **Working Copy**
    - `svn revert <file>` discards all local changes in the working copy for that file or folder, restoring it to the version we last updated from the repository (ex: we edited a file and want to start over);
    - `svn revert -R .` recursively discards all local changes in the current directory and subdirectories (ex: we want to completely reset the working copy).

- **Central Repository**
    - `svn merge -c -REV <url>` undoes a specific commit in the repository by creating a new revision that **reverses the changes** of revision `REV` (ex: we committed something by mistake and want to revert it safely while keeping history intact);
    - After merging a reverse change, you need to `svn commit -m "Revert revision REV"` to push the undo to the repository.

Unlike Git, SVN does not have a staging area, and commits go directly to the central repository. Undoing local changes is done in the working copy, and undoing committed changes requires a reverse merge. There are no other safety-nets in what comes to handling the versions of our project.

It's also important to notice that, in Git, it is possible to rewrite the history of our local repository before pushing, but that is not a possibility in SVN. Once it's committed, it goes directly to the central repository, and it's permanent by default. 

#### Tags

Tags function differently in Subversion, when compared to Git.

In Subversion, tags are **copies of a specific directory at a certain revision**, usually placed in a `/tags` folder in the repository. They point us to a specific revision that has significance, such as a release or milestone.

The convention for tags is the same as in Git:

- major.minor.revision

The main commands, as you'll notice, are all related with the manipulation of the tags folder:

- `svn mkdir ^/tags -m "Create tags folder"` Creates a tags folder, if the repository still does not have one;

- `svn copy ^/trunk ^/tags/1.0.0 -m "Tagging version 1.0.0"` Creates a tag by copying the current trunk (or branch) into the `/tags` folder. This is a snapshot of that revision;

- `svn copy ^/@REV ^/tags/1.0.0 -m "Tagging revision 3 as version 1.0.0"` Creates a tag by copying the selected revision (REV) into the `/tags` folder. This is a snapshot of that revision;

- `svn list ^/tags` Lists all the tags present in the repository;

- `svn info ^/tags/1.0.0` Shows information about a specific tag, such as its revision and author;

- `svn update` or `svn checkout ^/tags/1.0.0` Retrieves the files at that specific tagged revision into your working copy;

Unlike Git, tags in SVN are **directories**. They can be modified, though by convention they are considered read-only snapshots of a specific revision;

In our case study, since we will be implementing additional features in an already functional app, we could start our tag with **1.0.0** and update the `/tags` folder with new snapshots as we release new versions.

#### Resolving conflicts

Solving conflicts can be a somewhat more complex process compared to Git.

If conflicts exist, when updating, SVN will **stop the process** and mark the conflicted files with special files in your working copy:

```bash
filename.ext.rOLDREV    # Base version from last update
filename.ext.mine       # Your local changes
filename.ext.rNEWREV    # Changes from the repository
```

The conflicted file itself (`filename.ext`) will contain conflict markers like:

```bash
<<<<<<< .mine
Your local changes

Changes from the repository

.rNEWREV
```

To solve these conflicts we need first to:

- identify the conflicted files by using `svn status`;
    - the conflicted files will be marked with a C.
- open the conflicted files and edit them manually;
- decide what to keep (keep our version, the remote version or a combination of both);
    - We need to delete all conflict markers (<<<<<<<, =======,>>>>>>>) after resolving;
- mark the conflicts as resolved `svn resolve --accept working <file>`

After this process, we commit our changes to the repository `svn commit -m "Resolved conflicts in <file>"`.

Unlike Git, SVN will not create a special merge commit. Instead, the resolved changes are simply commited as a new revision of the project. SVN doesn't track merge history explicitly, just records the changes and not the relationship between branches.

There is also the possibility of aborting the merge by simply reverting the working copy `svn revert <file>`.

This concludes the *setting up* phase of both our Subversion version control system, and we are now ready to advance to our Subversion case study!

#### Managing Branches

In Subversion, it’s also common to work on multiple branches rather than committing everything directly to the main line of development. Branches are often used for developing new features, fixing bugs, or maintaining stable releases.

The main branch (usually called trunk) represents the stable, tested version of the project. New work is typically done in feature branches or release branches to avoid disturbing the main line until changes are ready.

However, unlike Git, SVN branches are full copies of the project at a given revision. These copies are cheap and efficient because SVN internally stores differences rather than duplicating all files. However, Git is still king in this regard, as it is much cheaper and efficient. 

Essentially, a branch in SVN is a separate directory in the repository, usually under /branches/<branch-name>.

When you switch between branches using SVN commands, your working copy is updated to reflect the state of the branch you switched to.

So, let's learn a few commands to create, verify and navigate branches on SVN:

- `svn copy https://repo.url/trunk https://repo.url/branches/<branch-name> -m "Creating branch <branch-name>"` this is the act of creating a branch on SVN, where it basically copies the main branch directory (trunk) to a new directory (branches);
- `svn checkout https://repo.url/branches/<branch-name>` this creates a new local working copy of the new branch;
- `svn switch https://repo.url/branches/<branch-name>` to switch between branches in our local working copy;
- `svn list https://repo.url/branches` to list the remote branches of the project;
- `svn update` to sync our local working directory with the central repository;

To merge branches we need to, similarly to Git:

- `svn switch https://repo.url/trunk` switch to the branch we want to update;
- `svn merge https://repo.url/branches/<feature-branch>` merge the changes from the feature branch;

If any [conflicts](#resolving-conflicts-1) appear, they will need to be solved before moving on.

Afterwards, we need to commit to finish the merging process:

- `svn commit -m "Merged <feature-branch> into trunk"`

Unlike Git, SVN will always record the changes in this merge as a normal revision in our history. This means that every commit to any branch is visible to the entire team immediately after commit.

##### Sharing Branches

This process is simpler than Git, since we are working with a centralized repository.

We just need to checkout the branch we want (and this will create a new folder on the branches folder of our local working copy):

- `svn checkout https://repo.url/branches/<branch-name>`

Update the working copy:

- `svn update` 

And we are good to go!

If we want to delete a branch in our repository, we can run the following command:

- `svn delete https://repo.url/branches/<branch-name> -m "Deleting branch <branch-name>"`

<hr style="height:2px; background-color:dodgerblue;">

## Implementing new features on the TCPEcho client/server apps in Subversion

Now that we have a deeper understanding of Subversion, let's apply our knowledge!

In similar fashion, this case study will be divided in two parts, showcasing different Subversion workflows:

1. without using branches;
2. using branches.

We will again use **TCPEcho**, with a server and client side. Just to refresh our memory: **TCPEcho** is a simple application where we input a string on the client side, and we expect to get the same string back from the server side.

Before exploring different workflows, we still need to:

1. Create the folder for the CA1 assignment;
2. Create a README.md file in that folder;
3. Add the TCPEchoServer.java and TCPEchoClient.java files;
4. Configure the ignored files in SVN for the root and CA1 folder;
5. Commit them all to the repository;
6. Tag our initial version.

On the terminal, using SVN commands, we could do:

```bash
1. cd /Users/vitorbarros/switchdev/devopsCA/devops2526-1251995-1252009_svn
2. mkdir ./CA1
3. touch ./CA1/README.md 
4. mv /Users/vitorbarros/Downloads/tcp_echo/TCPEchoClient.java /Users/vitorbarros/Downloads/tcp_echo/TCPEchoServer.java ./CA1
5. nano root-ignore.txt #(populate with list of ignored files, save and exit)
6. nano ./CA1/CA1-ignore.txt #(populate with list of ignored files, save and exit)
7. svn propset svn:ignore -F root-ignore.txt .
8. svn propset svn:ignore -F ./CA1/CA1-ignore.txt ./CA1
9. svn propget svn:ignore . #(to check the sucess of the added ignored files in the root folder)
10. svn propget svn:ignore ./CA1 #(to check the sucess of the added ignored files in the CA1 folder)
11. svn add CA1
12. svn commit -m "Created README.md in CA1 folder and added TCPEchoClient.java and TCPEchoServer.java"
13. svn list ^/ #(make sure that the tags directory exists first)
14. svn mkdir ^/tags -m "Create tags folder" #(in case it did not exist before)
15. svn copy ^/CA1 ^/tags/1.0.0 -m "Tagging initial version 1.0.0"
16. svn update
```
### Using Subversion with no branches

It's now time to think about how can we generate an optimal workflow without resorting to branches on Subversion.

#### Analysis of the problem

The problem is exactly the same as the Git one, so we recommend you to revisit the [analysis of the problem in Chapter 1](#analysis-of-the-problem)

#### Design of the solution

The design of the solution will be, again, very similar to the one we used for Git. We just adapted it to include the tools provided by Assembla (in this case we used **ticket list** instead of **issues**).

The design solution will be in every other way identical to the one [described in Chapter 1](#design-of-the-solution).

Another thing to consider, because we are working in a centralised VCS, is that there are fewer possibilities for error management when compared to Git (no local repository or staging area - less "buffers" for our files). 

#### Implementation

##### #Step 1 *Implementing a string reversal feature*

*This ticket was allocated to Marcelo Rocha*

The first step was to develop a new method that will take a String as an input and returns the new String with the original String's characters reversed. So, in our IDE of choice (IntelliJ in this case):

```java
public static String stringReversal (String word) {

        String reversedWord = "";

        for (int i = word.length() - 1; i >= 0; i--) {

            reversedWord += word.charAt(i);

        }

        return reversedWord;

    }
```

Afterwards, let's apply it to the transformation of the input string, and send the new process to the server output:

```java
// String Reversal
String reversedInputLine = stringReversal(inputLine);

// Output
out.println(reversedInputLine);
```

Time to compile our code, test it and, if it's working, add the updated files to our repositories!

Let's simulate the workflow on the terminal after writing the code:

```bash
1. svn update (to make sure our working copy is up to date)
2. javac TCPEchoServer.java
3. java TCPEchoServer 8000 & (running the server in background in port 8000)
4. java TCPEchoClient 127.0.0.1 8000 (opening client using the loopback IP and port 8000)
```
Since we don't have a staging area, we do not need to constantly run commands to add files. `svn add` is used once per file to let SVN track that specific file.

Let's pretend that everything was alright with the code, we proceed with:

```bash
5. svn commit -m "implemented new string reversal feature on the TCPEchoServer" (after realizing that the code works)
6. svn copy ^/CA1 ^/tags/1.1.0 -m "Tagging current revision as version 1.1.0"
7. svn list ^/tags (to verify the new created tag)
```

And that's the implementation of our first requested feature!

##### #Step 2 *Implementing a case reversal feature*

*This ticket was allocated to Marcelo Rocha*

Let's assume that Marcelo waited until Vítor finished implementing his allocated issue (let's imagine Vítor did some small formatting changes on the README file).

The first thing to do was to update our local working copy in order to receive the changes made by Vítor to the project, or otherwise SVN will not allow us to commit.

```bash
svn update
```

The second step was to develop a new method that would reverse the capitalization of the input string. For that we coded:

```java
public static String invertCase (String word){

    String invertCase = "";

    for (int i = 0; i < word.length(); i++){

      if (Character.isLowerCase(word.charAt(i))) {

          invertCase += Character.toUpperCase(word.charAt(i));

      } else {

          invertCase += Character.toLowerCase(word.charAt(i));

      }

    }

    return invertCase;
}
```

Similarly to step #1, we apply it on the previously reversed string, and send the new processed string to the server output:

```java
// String Reversal
String reversedInputLine = stringReversal(inputLine);

// String invert capitalization
String stringInvertedCapitalization = invertCase(reversedInputLine);

// Output
out.println(stringInvertedCapitalization);
```
Assuming that the tests will all work, we could just do this on our terminal:

```bash
1. javac TCPEchoServer.java
2. java TCPEchoServer 8000 & (running the server in background in port 8000)
3. java TCPEchoClient 127.0.0.1 8000 (opening the client using the loopback IP and port 8000)
4. svn commit -m "implemented new case reversal feature on the TCPEchoServer" (after realizing that the code works)
7. svn copy ^/CA1 ^/tags/1.2.0 -m "Tagging current revision as version 1.2.0"
8. svn list ^/tags (to verify the new created tag)
```
Another requested feature implemented!

At this point, we can run `svn log` just to check out the history of our commits:

```
------------------------------------------------------------------------
r7 | marcelosiro | 2025-11-18 02:30:57 +0000 (Ter, 18 Nov 2025) | 1 line

Tagging current revision as version 1.2.0
------------------------------------------------------------------------
r6 | marcelosiro | 2025-11-18 02:26:42 +0000 (Ter, 18 Nov 2025) | 1 line

implemented new string with capitalization swap on the TCPEchoServer
------------------------------------------------------------------------
r5 | vitorhsbarros | 2025-11-18 02:20:23 +0000 (Ter, 18 Nov 2025) | 1 line

some formatting changes in README
------------------------------------------------------------------------
r4 | marcelosiro | 2025-11-18 02:13:57 +0000 (Ter, 18 Nov 2025) | 1 line

Tagging current revision as version 1.1.0
------------------------------------------------------------------------
r3 | marcelosiro | 2025-11-18 01:50:49 +0000 (Ter, 18 Nov 2025) | 1 line

implemented new string reversal feature on the TCPEchoServer
------------------------------------------------------------------------
r2 | marcelosiro | 2025-11-18 01:40:40 +0000 (Ter, 18 Nov 2025) | 1 line

Tagging current revision as version 1.0.0
------------------------------------------------------------------------
r1 | marcelosiro | 2025-11-18 01:20:57 +0000 (Ter, 18 Nov 2025) | 1 line

Added README, ignore .txt files and TCPEcho files

```

##### #Step 3 *Implementing the count of lower case characters*

*This ticket was allocated to Marcelo Rocha*

Let's assume that before Marcelo started to work on step 3 of the implementation, Vitor altered some lines of code in the same file and then committed.

A new method for counting the lower case characters of a string was created:

```java
public static int numberOfLowerCaseChars (String word) {

    int counter = 0;

    for (int i = 0; i < word.length(); i++) {

        if (Character.isLowerCase(word.charAt(i))) {

            counter++;

        }

    }

    return counter;

}
```

And, before implementing the feature on the server's output, Marcelo tried to commit his work. So:

```bash
svn commit -m "implemented new lowercase count feature on the TCPEchoServer"

```

And we got an output similar to this:

```bash
svn: Commit failed (details follow):
svn: Out of date: TCPEchoServer.java
```

SVN doesn't let us commit our files if someone else already updated the file we are trying to commit (similar to the git push/pull dynamic).

So, we need to update our file!

```bash
svn update TCPEchoServer.java
```

but then...

```
C    TCPEchoServer.java
Conflict discovered in 'TCPEchoServer.java'.
Select: (p) postpone, (df) diff-full, (e) edit, (mc) mine-conflict, (tc) theirs-conflict
```

Uh oh! we got a conflict! So we need to manage it before proceeding. C (from conflict) marks the files that have conflicted information between the repository and our working copy.

Additionally, SVN will create the following files in the working directory:

```
TCPEchoServer.java #(file with conflict markers <<<<<< ====== >>>>>)
TCPEchoServer.java.mine #(our version before updating)
TCPEchoServer.java.rOLDREV #(the base revision)
TCPEchoServer.java.rNEWREV #(the repository version)
```

So, we must manually edit TCPEchoServer.java (with all the conflict markers) and when we're done, we mark it as resolved:

```bash
svn resolve --accept working TCPEchoServer.java
```
And finally, we can successfully commit our changes:

```bash
svn commit -m "Resolved conflicts and added lowercase count feature"
```

Great! now we can continue implementing the new features in the app.

We transformed the output on the server side:

```java
// String Reversal
String reversedInputLine = stringReversal(inputLine);

// String invert capitalization
String stringInvertedCapitalization = invertCase(reversedInputLine);

// Counting lower case characters
int lowerCaseCount = numberOfLowerCaseChars(stringInvertedCapitalization);

// Output
out.println(stringInvertedCapitalization);
out.println("[" + lowerCaseCount + " lowercase characters]");
```

And changed the client side to accommodate more outputs from the server side:

```java
while ((userInput = stdIn.readLine()) != null) {
                
    out.println(userInput);

    // Receives processed string
    String processed = in.readLine();
    System.out.println(processed);

    // Receives lowercase count
    System.out.println(in.readLine());

}
```

And now we follow the standard procedure of compiling, testing, commiting and pushing our files, assuming that everything went smoothly:

```bash
1. javac TCPEchoServer.java TCPEchoClient.java
2. java TCPEchoServer 8000 & #(running the server in background in port 8000)
3. java TCPEchoClient 127.0.0.1 8000 #(opening the client using the loopback IP and port 8000)
4. svn commit -m "integrated new lowercase count feature on the TCPEcho server and client" #(after realizing that the code works)
5. svn copy ^/CA1 ^/tags/1.3.0 -m "Tagging current revision as version 1.3.0"
6. svn list ^/tags #(to verify the new created tag)
```

We pretty much had our job done at this point, but let's also assume that after the commit, Marcelo found a bug and needed to revert his changes.

What to do? We can start by refreshing the concepts learned at the [undoing and fixing in Subversion](#undoing-and-fixing-1) chapter.

We should firstly identify the commit we want to revert to. For that we can run:

```bash
svn log
```

And we should get something similar to this at this point:

```
------------------------------------------------------------------------
r11 | marcelosiro | 2025-11-18 02:55:42 +0000 (Ter, 18 Nov 2025) | 1 line

Tagging current revision as version 1.3.0
------------------------------------------------------------------------
r10 | marcelosiro | 2025-11-18 02:51:42 +0000 (Ter, 18 Nov 2025) | 1 line

integrated new lowercase count feature on the TCPEcho server and client
------------------------------------------------------------------------
r9 | marcelosiro | 2025-11-18 02:45:42 +0000 (Ter, 18 Nov 2025) | 1 line

Resolved conflicts and added lowercase count feature
------------------------------------------------------------------------
r8 | vitorhsbarros | 2025-11-18 02:40:42 +0000 (Ter, 18 Nov 2025) | 1 line

some small alterations in TCPEchoServer
------------------------------------------------------------------------
r7 | marcelosiro | 2025-11-18 02:30:57 +0000 (Ter, 18 Nov 2025) | 1 line

Tagging current revision as version 1.2.0
------------------------------------------------------------------------
r6 | marcelosiro | 2025-11-18 02:26:42 +0000 (Ter, 18 Nov 2025) | 1 line

implemented new string with capitalization swap on the TCPEchoServer
------------------------------------------------------------------------
r5 | vitorhsbarros | 2025-11-18 02:20:23 +0000 (Ter, 18 Nov 2025) | 1 line

some formatting changes in README
------------------------------------------------------------------------
r4 | marcelosiro | 2025-11-18 02:13:57 +0000 (Ter, 18 Nov 2025) | 1 line

Tagging current revision as version 1.1.0
------------------------------------------------------------------------
r3 | marcelosiro | 2025-11-18 01:50:49 +0000 (Ter, 18 Nov 2025) | 1 line

implemented new string reversal feature on the TCPEchoServer
------------------------------------------------------------------------
r2 | marcelosiro | 2025-11-18 01:40:40 +0000 (Ter, 18 Nov 2025) | 1 line

Tagging current revision as version 1.0.0
------------------------------------------------------------------------
r1 | marcelosiro | 2025-11-18 01:20:57 +0000 (Ter, 18 Nov 2025) | 1 line

Added README, ignore .txt files and TCPEcho files
```
We can identify the commit with the bug as r10. Since the commit was already pushed to the remote repository, our safest option is to use a reverse merge: `svn merge -c`.

This will do permanent changes in the repository, but will keep the history intact. After, we can just do a new commit the reverse merge, and our repository will be reverted to the revision that we did the reverse merge.

So, if we want to do a reverse merge in revision 10, we can run:

```bash
svn merge -c -10 https://eu-subversion.assembla.com/svn/devops2526-1251995-1252009^devops2526-1251995-1252009.devops2526-1251995-1252009/
svn commit -m "Reverted revision 10"
```
Then, we can check again our log with

```bash
svn log ^/
```

And we should get a similar result to this, indicating our reverse merge:

```
------------------------------------------------------------------------
r12 | marcelosiro | 2025-11-18 03:10:42 +0000 (Ter, 18 Nov 2025) | 1 line

Reverted revision 10
------------------------------------------------------------------------
r11 | marcelosiro | 2025-11-18 02:55:42 +0000 (Ter, 18 Nov 2025) | 1 line

Tagging current revision as version 1.3.0
------------------------------------------------------------------------
r10 | marcelosiro | 2025-11-18 02:51:42 +0000 (Ter, 18 Nov 2025) | 1 line

integrated new lowercase count feature on the TCPEcho server and client
------------------------------------------------------------------------
r9 | marcelosiro | 2025-11-18 02:45:42 +0000 (Ter, 18 Nov 2025) | 1 line

Resolved conflicts and added lowercase count feature
------------------------------------------------------------------------
r8 | vitorhsbarros | 2025-11-18 02:40:42 +0000 (Ter, 18 Nov 2025) | 1 line

some small alterations in TCPEchoServer
------------------------------------------------------------------------
r7 | marcelosiro | 2025-11-18 02:30:57 +0000 (Ter, 18 Nov 2025) | 1 line

Tagging current revision as version 1.2.0
------------------------------------------------------------------------
r6 | marcelosiro | 2025-11-18 02:26:42 +0000 (Ter, 18 Nov 2025) | 1 line

implemented new string with capitalization swap on the TCPEchoServer
------------------------------------------------------------------------
r5 | vitorhsbarros | 2025-11-18 02:20:23 +0000 (Ter, 18 Nov 2025) | 1 line

some formatting changes in README
------------------------------------------------------------------------
r4 | marcelosiro | 2025-11-18 02:13:57 +0000 (Ter, 18 Nov 2025) | 1 line

Tagging current revision as version 1.1.0
------------------------------------------------------------------------
r3 | marcelosiro | 2025-11-18 01:50:49 +0000 (Ter, 18 Nov 2025) | 1 line

implemented new string reversal feature on the TCPEchoServer
------------------------------------------------------------------------
r2 | marcelosiro | 2025-11-18 01:40:40 +0000 (Ter, 18 Nov 2025) | 1 line

Tagging current revision as version 1.0.0
------------------------------------------------------------------------
r1 | marcelosiro | 2025-11-18 01:20:57 +0000 (Ter, 18 Nov 2025) | 1 line

Added README, ignore .txt files and TCPEcho files
```

After this reversal process, we can redo the code and proceed with business as usual by committing files to our repository.

<hr style="height:2px; background-color:navajowhite;">

### Last Considerations

There are different ways of doing similar things, and for the sake of what's requested for the class assignment, it's important to state them:

#### Show repository activity and contributors

We can use more specific commands to pinpoint specific information about the project.

In SVN, there isn’t a concept of a “default branch” in the same way as Git.
SVN is directory-based, and the default/main line of development is simply whatever folder you choose to treat as your main branch — usually trunk (by convention) or the repository root if trunk doesn’t exist.

Let's run the command:

```bash
svn info
```

This gives us a lot of information about the repository:

```
Path: .
Working Copy Root Path: /Users/vitorbarros/switchdev/devopsCA/devops2526-1251995-1252009_svn/devops2526-1251995-1252009^devops2526-1251995-1252009.devops2526-1251995-1252009
URL: https://eu-subversion.assembla.com/svn/devops2526-1251995-1252009%5Edevops2526-1251995-1252009.devops2526-1251995-1252009
Relative URL: ^/
Repository Root: https://eu-subversion.assembla.com/svn/devops2526-1251995-1252009%5Edevops2526-1251995-1252009.devops2526-1251995-1252009
Repository UUID: 4cd83213-068e-45b9-b7df-4b0596e35894
Revision: 12
Node Kind: directory
Schedule: normal
Last Changed Author: vitorhsbarros
Last Changed Rev: 12
Last Changed Date: 2025-11-18 23:26:05 +0000 (Ter, 18 Nov 2025)
```

We can tell the default branch of our local repository by checking URL, which gives us the full path to our working copy in the repository (devops2526-1251995-1252009^devops2526-1251995-1252009.devops2526-1251995-1252009)

to know when the last commit was made, we can run `git log`, or more specifically:

```bash
svn log -r HEAD
```

And get the latest commit made in the repository. Ex:

```
------------------------------------------------------------------------
r20 | vitorhsbarros | 2025-11-18 23:47:18 +0000 (Ter, 18 Nov 2025) | 1 line

Tagging revision 6 as version 1.3.0
------------------------------------------------------------------------
```

To show how many unique contributors have commited to the repository, we can run a combination of commands with the `svn log --quiet`. We can do:

```bash
svn log --quiet | awk -F '|' '{print $2}' | sort | uniq
```

This will get the second argument of the list (name of the contributors), sort them and show only the unique results.

We will get a similar result to this:

```bash
 marcelosiro 
 vitorhsbarros 
```

<hr style="height:2px; background-color:navajowhite;">

### Summary of part 1 of CA1 (Subversion Workflow)

All done! With this SVN tutorial we:

- learned how to set up and configure a SVN repository;
- understood SVN's workflow and main commands;
- learned how to resolve conflicts in SVN;
- developed and implemented all the required app features by using SVN with only one branch;
- used the `svn log` command to view the commit history of our repository;
- reverted the changes to a specific commit;
- used `svn info`, a command that shows detailed information about our repository;
- used `svn log -r HEAD` to pinpoint the latest commit made;
- used a combination of commands based on `svn log --quiet` to identify unique contributors to the repository.

<hr style="height:2px; background-color:navajowhite;">

### Using Subversion with branches

Now that we have explored how to use Subversion (SVN) without branches, it is time to design an optimal workflow that does take advantage of SVN's branching model.

___

#### Analysis of the Problem

The problem is identical to the one already analyzed for Git in [analysis of the problem in Chapter 1](#analysis-of-the-problem-1), so we recommend you to revisit it.

___

#### Design of the solution

The design for this part is essentially the same as in the Git. We recommend revisiting the [Design of the Solution from Chapter 1](#design-of-the-solution-1), which already explains how the server and client should behave.

However, since we are working with SVN, we adapted our workflow to fit SVN’s centralized model. To organize development, we followed the standard SVN directory layout while keeping a branching strategy similar to what we used in Git:

- `/trunk`: contains the stable, working version of the TCPEcho application;
- `/branches/client/`: dedicated branch for implementing and testing the client-side updates required for the new feature;
- `/branches/cool-devops/`: A shared branch where both collaborators worked on the server-side logic that generates and sends the repeated “DevOps is cool!” message;
- `/tags/`: Stores snapshots of the application once all changes are merged and tested, marking specific release points.

For this section of the assignment, the ticket list included:

2. Develop new features for the TCPEcho app using Subversion with several branches:
   1. Create cool-devops branch and implement the “DevOps is cool!” message generator function; 
   2. Create client branch and update the TCPEchoClient to handle the new feature;
   3. Merge cool-devops into client and test the integrated feature; 
   4. Merge client branch into trunk and tag final commit;
   5. Update README.md.

<hr style="height:2px; background-color:navajowhite;">

#### Implementation

Assuming that all necessary folders and subdirectories already exist, you can proceed with the implementation.

If some folders are missing in your working copy, you can check them out from the repository using:
```bash
# Checkout trunk
svn checkout <trunk-URL> 

# Checkout branches
svn checkout <branches-URL>
```
___
##### #Step 1: *Create cool-devops branch and implement the “DevOps is cool!” message generator function*

*This ticket was allocated to Marcelo Rocha*

Now let's create the cool-devops branch, which will be used to develop the server-side feature.

First, create the branch on the repository by copying trunk to a new directory called cool-devops:
```bash
svn copy <URL-link>/trunk <URL-link>/branches/cool-devops -m "Creating cool-devops branch from trunk"
```
This only creates the branch on the repository, our working copy is not affected yet.

Lets checkout the branch locally so we can start working on it:
```bash
svn checkout <trunk-URL>/branches/cool-devops cool-devops
cd ^/cool-devops
```
_The final argument `cool-devops` in the first command tells SVN the name of the foder we want to create._

Now, we need to extend this functionality with the new feature:
```java
// Output

    out.println(stringInvertedCapitalization);
    out.println("[" + lowerCaseCount + " lowercase characters]");
    out.println(lowerCaseCount);

    for (int i = 0; i < lowerCaseCount; i++){
        
        out.println("DevOps is cool!");
        
    }
```

After implementing the feature locally, we need to send the changes to the repository, since is already under version control all we need to do is commit:
```bash
svn commit -m "Implemented 'DevOps is cool!' message generator"
```
To create merge conflicts with the client branch later, we added a small note in the TCPEchoClient.java file.

<hr style="height:2px; background-color:navajowhite;">

##### #Step 2: *Create client branch and update the TCPEchoClient to handle the new feature*

*This ticket was allocated to Vitor Barros*

As we did before with the server branch, let's create the client branch (by copying trunk into a new directory called client) on the repository and then check it out locally:
```bash
svn copy <URL-link>/trunk <URL-link>/branches/client -m "Creating client branch from trunk"
svn checkout <trunk-URL>/branches/client client
``` 

To handle the new server feature, we need to update the TCPEchoClient. So:
```java
while ((userInput = stdIn.readLine()) != null) {
    

    out.println(userInput);

    // Receives processed string
    String processed = in.readLine();
    System.out.println(processed);

    // Receives lowercase count
    System.out.println(in.readLine());

    // Receives lowercase number of messages from server
    int count = Integer.parseInt(in.readLine());

    for (int i = 0; i < count; i++) {

        String message = in.readLine();
        System.out.println(message);

    }

}
```
Here’s what happens in a nutshell:
- We send the user input to the server;
- The client receives the processed string and prints it;
- Then it reads how many lowercase characters were in the string;
- Lastly, it prints each “DevOps is cool!” message, one for every lowercase letter.

Finally, we commit the changes:
```bash
svn commit -m "Updated TCPEchoClient to handle new feature"
```

<hr style="height:2px; background-color:navajowhite;">

##### #Step 3: *Merge cool-devops into client and test the integrated feature*

*This ticket was allocated to Marcelo Rocha*

After completing the server-side feature in the cool-devops branch and the client-side updates in the client branch, we need to merge the two branches to test the feature.

First, we must be on the client branch and make sure the copy is updated:
````bash
cd ^/client
svn update
````
and then merge cool-devops branch into client:
```bash
svn merge <URL-link>/branches/cool-devops
```
Since we previously added some small notes to the files, conflicts may appear. We resolve them by following the steps described in the [resolving conflicts section](#resolving-conflicts-1). After the resolution of this conflict we need to commit to complete the branch merging process.

Once resolved, commit the merge to the repository:
```bash
svn commit -m "Merged cool-devops branch into client and resolved conflicts"
```

Lastly, we perform the tests:
```bash
1. javac TCPEchoServer.java TCPEchoClient.java 
2. java TCPEchoServer 8000 & #(running the server in background in port 8000)
3. java TCPEchoClient 127.0.0.1 8000 #(opening the client using the loopback IP and port 8000)
```
If the tests run successfully and no additional issues are found, we can tag the release version:
```bash
svn copy <URL-link>/trunk <URL-link>/tags/v1.4.0 -m "tagging release v1.4.0"
```

<hr style="height:2px; background-color:navajowhite;">

##### #Step 4: *Merge client branch into trunk and tag final commit*
*This ticket was allocated to Vitor Barros*

_To create merge conflicts with the client branch, we fist added a small note in the TCPEchoClient.java file._

Now that our new feature development is tested and finalized, we can integrate it into the operational line by merging it into the master branch! As before, some conflicts may appear during the merge, but we can resolve them just like we did previously.
```bash
cd ^/trunk
svn merge ^/branches/client
svn commit -m "Merged client branch into master and resolved conflicts"
```

After completing the merge, we tag the final commit to mark the release:
```bash
svn copy <URL-link>/trunk <URL-link>/tags/ca1-part2 -m "Tagging release ca1-part2"
```
This creates a snapshot of the trunk branch at its current state as a tag.

As we saw earlier, in GitHub the master branch can be protected, requiring pull requests and approvals before changes can be merged. In Subversion, there are no pull requests or branch protection; all commits go directly to the repository. Any restrictions on who can commit must be managed through repository permissions.

<hr style="height:2px; background-color:navajowhite;">

##### Repository log

To review the final state of our repository and see the complete history of resivions, merges, and contributors, we can use the following command:
```bash
svn log ^/
```
And we should get a similar result to this, showing the activity and contributors:
```
------------------------------------------------------------------------
r20 | marcelosiro | 2025-11-24 02:53:49 +0000 (Mon, 24 Nov 2025) | 1 line

Tagging release ca1-part2
------------------------------------------------------------------------
r19 | vitorhsbarros | 2025-11-24 02:53:07 +0000 (Mon, 21 Nov 2025) | 1 line

Merged client branch into master and resolved conflicts
------------------------------------------------------------------------
r18 | marcelosiro | 2025-11-24 02:49:18 +0000 (Mon, 21 Nov 2025) | 1 line

Tagging release v1.4.0
------------------------------------------------------------------------
r17 | marcelosiro | 2025-11-24 02:14:19 +0000 (Mon, 21 Nov 2025) | 1 line

Merged cool-devops branch into client and resolved conflicts
------------------------------------------------------------------------
r16 | vitorhsbarros | 2025-11-24 01:45:27 +0000 (Mon, 21 Nov 2025) | 1 line

Updated TCPEchoClient to handle new feature
------------------------------------------------------------------------
r15 | vitorhsbarros | 2025-11-24 01:14:22 +0000 (Mon, 21 Nov 2025) | 1 line

Created client branch from trunk
------------------------------------------------------------------------
r14 | marcelosiro | 2025-11-21 01:08:19 +0000 (Fri, 21 Nov 2025) | 2 lines

Implemented 'DevOps is cool!' message generator
------------------------------------------------------------------------
r13 | marcelosiro | 2025-11-21 01:02:27 +0000 (Fri, 21 Nov 2025) | 1 line

Creating cool-devops branch from trunk
------------------------------------------------------------------------
r12 | marcelosiro | 2025-11-18 03:10:42 +0000 (Ter, 18 Nov 2025) | 1 line

Reverted revision 10
------------------------------------------------------------------------
```

As we can see, unlike Git, SVN has a linear revision history. Since branches in SVN are basically directory copies inside the repository, we don't really natively have the same level of graphical information as in Git about collaborator's commits and their branch locations. 

However, it would be possible to use external tools to get the same level of branching history as in Git, if so required. 

<hr style="height:2px; background-color:navajowhite;">

### Last Considerations

#### Show Local Branches and Their Remote Tracking Branches

In SVN, branches are different from Git. This can be consulted on [chapter 2 - alternatives tools](#2-subversion). But to be brief, every branch exists on the server, and the local working copy is just a checkout of a specific branch. SVN does not have remote tracking like Git.

But if we want to see all branches on the repository:
```bash
svn list ^/branches
```
Based on our workflow, the output should look like:
```bash
client/
cool-devops/
```

And if we want to see all the local directory's and no files we can use:
```bash
svn list -R ^/ | grep '/$'
```

And the output should look like:
```
branches/
branches/client/
branches/client/CA1/
branches/cool-devops/
branches/cool-devops/CA1/
tags/
tags/1.0.0/
tags/1.0.0/CA1/
tags/1.1.0/
tags/1.1.0/CA1/
tags/1.2.0/
tags/1.2.0/CA1/
tags/1.3.0/
tags/1.3.0/CA1/
tags/v1.3.0/
tags/v1.3.0/CA1/
tags/v1.4.0/
tags/v1.4.0/CA1/
tags/v1.4.0/trunk/
tags/v1.4.0/trunk/CA1/
trunk/
trunk/CA1/
```
Finally, if we want compare the local working copy with the latest version on the server:
```bash
svn status -u
```

<hr style="height:2px; background-color:navajowhite;">

### Summary of part 2 of CA1 (Subversion Workflow)

All done! With this SVN tutorial we:
- Understood the importance of organizing development using trunk, branches, and tags;
- Learned to create and work with multiple branches;
- Merged branches and resolved conflicts; 
- Learned to keep branches in sync and maintain a stable main branch; 
- Practiced parallel development without affecting the main branch; 
- Gained experience with a centralized workflow where all branches exist on the server;
- Coordinated branch strategies for smoother team collaboration.

<hr style="height:2px; background-color:navajowhite;">

# Conclusion and self-evaluation

Given the distribution of work, each team member contributed roughly equally between writing the report and implementing the features of the app, resulting in a 50% / 50% workload split.

As part of a class assignment focused on technologies that support smooth team workflows, we believe we successfully learned and applied the concepts involved. We explored different tools and implemented two of them (Git and SVN) while dividing and coordinating all the tasks required both for developing the new features in the application and for creating this technical report.
