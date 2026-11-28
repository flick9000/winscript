---
title: Tweaks
---

Tweaks are the core features of WinScript. They allow you to customize Windows by modifying system settings, managing built-in components, configuring privacy options, and changing various aspects of the operating system.

WinScript organizes its tweaks into categories, making it easy to find and select the changes you want to apply.

## Categories

WinScript currently organizes tweaks into seven main categories.

### Tools

The Tools category provides additional utilities and maintenance operations that can be included in your generated script.

It includes:

- **Shortcuts:** Quickly open Windows utilities such as Settings, Device Manager, Control Panel, System Configuration, and other system tools.
- **Cleanup:** Run cleanup operations such as Disk Cleanup, temporary file cleanup, and emptying the Recycle Bin.
- **Repair:** Run system repair utilities such as DISM and System File Checker (SFC).
- **System Restore Point:** Create a Windows system restore point (recommended).
- **Browser History:** Clear Chrome, Edge, Firefox, and Brave browser history.
- **Network Reset:** Flush DNS, renew your IP address, and reset Winsock and TCP/IP stacks to fix connectivity issues.
- **MAS:** Run Microsoft Activation Scripts to activate Windows and/or Office.

Some tools perform maintenance operations rather than changing persistent Windows settings.

### Debloat

The Debloat category contains options for removing or disabling unwanted Windows components and applications.

It includes:

- **Windows Features:** Manage optional Windows components such as Hyper-V, Internet Explorer, and other built-in features.
- **Windows AI:** Manage Windows AI-related components and features, including Copilot, Recall, and other AI integrations.
- **Microsoft Apps:** Remove selected preinstalled Microsoft applications.
- **Third-Party Apps:** Remove selected preinstalled third-party applications.
- **Extensions:** Manage built-in media and image extensions, such as HEVC, HEIF, VP9, and WebP.
- **Additional Components:** Manage components such as Xbox, Microsoft Store, OneDrive, Microsoft Edge, Brave, and Windows Widgets.

Be careful when removing applications or disabling Windows features. Some components may be required by applications or workflows you use.

### Privacy

The Privacy category contains settings that control application permissions and certain Windows behaviors related to privacy.

It includes:

- **App Permissions:** Manage access to location, camera, microphone, contacts, calendar, notifications, and other sensitive resources.
- **Background Apps:** Configure background application behavior.
- **Cloud Sync:** Manage cloud synchronization-related settings.
- **Activity Feed:** Configure Windows activity-related functionality.
- **Biometrics:** Manage biometric-related functionality.
- **Other Settings:** Additional privacy-related options, including lock screen camera access and other Windows settings.

These options help you customize how Windows and applications access and use certain system resources.

### Telemetry

The Telemetry category provides options for managing data collection, feedback, and update-related settings.

It includes:

- **Windows Telemetry:** Configure various Windows telemetry and diagnostic data settings.
- **Third-Party Telemetry:** Manage telemetry-related settings for selected applications, including Adobe, NVIDIA, Visual Studio Code, and others.
- **Windows Update:** Choose between allowing only security updates or disabling updates altogether (not recommended).
- **Update Settings:** Configure additional options related to Delivery Optimization, metered connections, and driver updates.

Make sure you understand the consequences before changing these settings.

### Gaming

The Gaming category contains settings related to Windows gaming functionality and gaming-related behavior.

Available tweaks include:

- Windowed Optimizations
- Fullscreen Optimizations
- Mouse Acceleration
- Game Mode
- Xbox Game Bar
- Screen Recording and Captures

### Performance

The Performance category contains system configuration options that affect Windows behavior, power management, and resource usage.

It includes:

- **DNS:** Choose between different DNS providers, including Google, Cloudflare, Quad9, OpenDNS, and AdGuard.
- **Power Plans:** Select a power plan, including Balanced, High Performance, and Ultimate Performance.
- **Power Plan Settings:** Configure additional power management options, including USB selective suspend and disk timeouts.
- **System Settings:** Manage options such as HAGS, IPv6, Windows Search, Fast Startup, and Storage Sense.
- **Services:** Start selected Windows services only when needed rather than automatically.

Performance tweaks can have different effects depending on your hardware and Windows configuration.

### Miscellaneous

The Miscellaneous category contains additional Windows customization options that don't belong to other categories.

It includes:

- **UI Settings:** Customize Windows appearance and interface behavior, including Dark Mode, the classic context menu, file extensions, hidden files, and taskbar alignment.
- **Additional Settings:** Configure options such as Num Lock at startup, Sticky Keys, Snap Layouts, detailed BSOD information, and verbose logon messages.

These tweaks are primarily intended to let you personalize your Windows experience.

## Presets

If you don't want to manually select individual tweaks or are unsure of what to choose, WinScript provides three presets: **Balanced**, **Strict**, and **Extreme**.

You can find these in the **Run Script** tab.

Presets may include changes that aren't suitable for everyone. Always review the selected options before proceeding.

## Important Considerations

Before applying tweaks, keep the following in mind:

- **Create a restore point:** Create a restore point before applying significant changes.
- **Read descriptions:** Understand what each option does before selecting it.
- **Check compatibility:** Some tweaks may behave differently depending on your Windows configuration and hardware.
- **Be careful with debloating:** Removing applications or disabling Windows features may affect other functionality.
- **Review generated scripts:** Always inspect the generated PowerShell script before executing it.

## Reverting Changes

Not every tweak can be automatically reversed.

Some modifications can be undone by restoring their original Windows settings, while others may require additional steps or reinstalling removed components.

A system restore point can help recover from unwanted changes, but it should not be considered a replacement for understanding what a tweak does before applying it.

Work is currently underway on an undo feature for all tweaks.
