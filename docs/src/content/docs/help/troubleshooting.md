---
title: Troubleshooting
---

If you encounter problems while using WinScript, this guide covers common issues and possible solutions.

## WinScript Won't Start

If WinScript does not open, displays a blank window, or closes unexpectedly:

- Make sure you are using a supported version of Windows.
- **Check that Microsoft Edge WebView2 Runtime is installed.** WinScript is built with Tauri, which relies on WebView2 on Windows to display its interface.
- If WebView2 is missing or outdated, install or repair the [Microsoft Edge WebView2 Runtime](https://developer.microsoft.com/en-us/microsoft-edge/webview2/).
- Download the latest WinScript release from the [GitHub repository](https://github.com/flick9000/winscript).
- Restart your computer and try launching WinScript again.

## Application Installation Issues

If an application fails to install:

- Check your internet connection.
- Make sure the package ID is correct if you entered one manually.
- Verify that the application is available through the selected package manager.
- Check whether Winget or Chocolatey is installed and working.

## Tweaks Not Applying

If a selected tweak does not appear to take effect:

- Restart Windows if the change requires it.
- Verify that another application or Windows setting is not overriding the change.
- Check whether the tweak is compatible with your Windows version.

## Autounattend Issues

If Windows Setup does not use your generated `autounattend.xml` file:

- Make sure the filename is exactly `autounattend.xml`.
- Place the file in the root directory of your Windows installation USB.

For more information, see the [Autounattend](../user/autounattend) guide.

## Getting Further Help

If the problem persists, visit the [GitHub repository](https://github.com/flick9000/winscript) to check existing issues or report a new one.

When reporting a bug, provide enough information for others to reproduce the problem. This makes it easier to investigate and resolve.
