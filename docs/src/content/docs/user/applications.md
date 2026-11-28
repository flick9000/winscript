---
title: Applications
---

WinScript makes it easy to install and manage applications using the 2 most popular Windows package managers, **Winget** and **Chocolatey**.

Instead of downloading and installing applications individually, you can select everything you need directly inside WinScript and have it included in your generated script.

## Selecting Applications

Navigate to the 'Browse Apps' section to browse the available applications. Applications are organized into categories to make finding what you need easier. 

Your selected applications will be included when generating your script.

## Package Managers

WinScript supports two package managers for installing applications:

### Winget

[Winget](https://learn.microsoft.com/en-us/windows/package-manager/winget/) is Microsoft's official Windows package manager.

It allows you to install applications from configured package sources using their package IDs.

### Chocolatey

[Chocolatey](https://chocolatey.org/) is a popular Windows package manager that provides access to a large collection of software packages.

WinScript supports Chocolatey packages alongside Winget, giving you additional flexibility when choosing applications.

## Installing Applications

Depending on the selected package manager, applications will be installed using Winget or Chocolatey.

An active internet connection is required to download applications.

Some installations may also require administrator privileges or additional user interaction.

## Adding Applications Manually

Can't find the application you're looking for? You can manually add applications using their package IDs.

This allows you to install applications that aren't included in WinScript's predefined application list.

### Winget Package IDs

You can find package IDs by searching the [Winget package repository](https://github.com/microsoft/winget-pkgs) or using the following command:

```powershell
winget search <application-name>
```

Once you've found the correct package, copy its ID and enter it into WinScript's manual application input.

### Chocolatey Package IDs

You can find package IDs by searching the [Chocolatey Community Repository](https://community.chocolatey.org/packages) or using the following command:

You can also search for packages using:

```powershell
choco search <application-name>
```

Copy the package ID and enter it into WinScript's manual application input.

## Updating Installed Applications

WinScript also provides a convenient way to update already installed applications.

Instead of updating applications individually, you can use the update functionality to check for available updates and apply them in one go.

This helps keep your applications up to date with little to no effort.

Keep in mind that:
- Certain applications may need to be closed before updating.
- Review any prompts displayed by the package manager during the process.

## Additional Notes

- Package availability depends on the configured package sources.
- Some applications may have additional installation requirements.
- Always verify manually entered package IDs before including them in a script.
