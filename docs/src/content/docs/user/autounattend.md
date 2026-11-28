---
title: Autounattend
---

WinScript can generate an `autounattend.xml` file to automate parts of the Windows installation process. This answer file contains settings that Windows Setup reads during installation, allowing you to configure certain options without manually going through every setup screen.

## What Is autounattend.xml?

`autounattend.xml` is a Windows unattended installation answer file. It provides Windows Setup with configuration options that would otherwise need to be entered manually.

## Generating the Answer File

To generate your file:

1. Open WinScript.
2. Navigate to the **Run Script** section.
3. Review your selections carefully.
4. Use the 'Create Autounattend' button to generate `autounattend.xml`.

The generated file contains the configuration based on your selections.

## Using `autounattend.xml`

You can use the generated answer file with a Windows installation USB.

### 1. Create Windows Installation Media

First, prepare a bootable Windows installation USB using the official Windows installation media creation process or third-party tools like Rufus.

### 2. Copy the Answer File

Copy the generated `autounattend.xml` file to the **root directory** of the installation USB.
