# Devops2526-1251995-1252009
Class assignment for the SWitCH DEVOPS subject 25/26
_____
## Class Assignment 1 - Version Control Systems

This tutorial is aimed at delivering a comprehensive guide to establishing a software developing workflow resorting to a version control system.

In the first part of this tutorial we will be focusing on Git.   

Later on, there will be an overview of alternative version control systems.
____
### Git Setup

The first step to use a git workflow is to configure it the right way.

For that we can use the command:
```
git config -l
```
This allows us to review our current git configurations.

To setup our identity (user name and email) we use the commands:
```
git config --global user.name "Vitor Barros"
git config --global user.email 1252009@isep.ipp.pt
```
It's also important to set the default text editor. Nano has been the standard in our DEVOPS subject as it is a simple, but powerful text editor. For that we need to use the following command: 
```
git config --global core.editor nano
```

Now we are ready to create a repository.
___
### Creating a Git repository

There are two main ways of creating a git repository.

We can take a local directory and turn it into a git repository **or** we can clone an existing git repository from elsewhere.

In both cases, this will create a Git repository on our local machine. 

For this tutorial we will focus on how to do the latter.

### Setting up a repository on GitHub


___
## Implementing new features on the TCPEcho app

On the first part of this assignment, there was a request to implement a couple of new features:  

- To reverse both the order of characters and order of capitalization of an input string from the client side;
- To deliver the count of lowercase characters of the resulting reversed string.

For easiness of implementation, it was decided to divide the implementation pipeline in several steps. All the transformations of the input string must happen on the Sever side of the app.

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

For that, we need to 

________
### Git


## Alternative Version Control Systems
Lest explore system with diferent achitecture (centralized vs distributed, cases uses and design philosophy. Here's a breakdown:

### 1. Beanstalk
Beanstalk is a cloud-based plataform ideal for projects that involve outsourcing


### 2. HelixCore

### 3. Apache Subversion

### 4. AWS CodeCommit

### 5. Microsoft Team Foundation Server

### 6. Mercurial

### 7. Concurrent Versions System (CVS)

### 8. Bitbucket
