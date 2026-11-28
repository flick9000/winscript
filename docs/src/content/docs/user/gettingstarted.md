---
title: Getting Started
---

## Requirements

Before getting started, make sure your system meets the following requirements:

- Windows 11
- An internet connection if installing applications.

## Downloading WinScript

To get started, you'll first need to download WinScript.

1. Visit the [official WinScript repository](https://github.com/flick9000/winscript).
2. Navigate to the Releases section.
3. Download the latest available release.

Alternatively, you can run the portable version by pasting this command into an administrator PowerShell session:

```ps1
irm "https://winscript.cc/irm" | iex
```

Or install it via Winget:

```ps1
winget install winscript
```

## Familiar Interface

WinScript provides an interface identical to Windows Settings for browsing available tweaks, configuring options, and selecting applications.

The interface is divided into different categories, making it easy to find the settings and features you're looking for.

You can also change the application language to one of the available translations using the localization options.

### Create a Restore Point

Some tweaks modify important Windows settings or system components. Creating a system restore point beforehand gives you a recovery option if something doesn't work as expected.

I strongly recommend creating one before running your first script.

### Review Your Selections

Take your time browsing the available tweaks and applications. Read their descriptions and make sure you understand what each selection does.

Only select options you're comfortable applying to your system. You don't need to select everything!

## Using WinScript

### Presets

If you're unsure where to start, WinScript provides presets that let you quickly select predefined groups of tweaks.

You can find these in the **Run Script** tab. Presets are a convenient starting point, but i recommend reviewing their selections before generating or executing a script.

### Installing Applications

WinScript also allows you to select applications to install through package managers such as Winget and Chocolatey. Browse the available applications and select the ones you want included in your configuration.

You can also manually enter package IDs for applications that aren't listed. This gives you access to a much wider selection of applications beyond the predefined list.

### Importing & Exporting Configurations

WinScript supports importing and exporting configurations using its own configuration format.

This allows you to:

- **Export:** Save your current selections to a WinScript configuration file.
- **Import:** Load a previously saved configuration to restore or reuse its selections.
- **Share:** Send your configuration to other users so they can import the same selections.

Configuration files make it easy to maintain multiple setups or recreate your preferred configuration without manually selecting everything again.