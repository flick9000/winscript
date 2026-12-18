---
title: Project Structure
---

### `desktop/`

Contains the desktop application.

| Path                 | Purpose                                             |
| -------------------- | --------------------------------------------------- |
| `desktop/src/`       | Astro components, layouts, pages, scripts, styles   |
| `desktop/src-tauri/` | Rust backend, Tauri configuration, and capabilities |

### `website/`

Contains the browser version of WinScript.

| Path           | Purpose                                           |
| -------------- | ------------------------------------------------- |
| `website/src/` | Astro components, layouts, pages, scripts, styles |

### `shared/`

Contains code and assets used by both frontends.

| Path                     | Purpose                                                                    |
| ------------------------ | -------------------------------------------------------------------------- |
| `shared/tweaks/`         | One PowerShell script per tweak, named after its `inputId`                 |
| `shared/tweaks/helpers/` | Reusable PowerShell helper functions                                       |
| `shared/scripts/`        | Shared scripts for tweak selection, app installation, and unattended setup |
| `shared/components/`     | Shared UI components                                                       |
| `shared/i18n/`           | Translation files and localization utilities                               |
| `shared/public/`         | Shared icons, flags, logos, and backgrounds                                |
| `shared/styles/`         | Shared stylesheets                                                         |

## Repository Map

Other important files and directories:

| Path                 | Purpose                                             |
| -------------------- | --------------------------------------------------- |
| `desktop/src-tauri/` | Rust backend, Tauri configuration, and capabilities |
| `docs/`              | Documentation website and content                   |
| `irm.ps1`            | Bootstrap script served through `winscript.cc/irm`  |
| `.github/workflows/` | CI and release automation                           |

## Specific Files

The following files also exist separately in both workspaces:

- `Dialogs.astro`
- `MainPage.astro`
- `Sidebar.astro`
- `Layout.astro`
- `main.ts`

These are not shared imports as they differ in functionality. The desktop workspace also contains `Titlebar.astro`, and the website workspace also contains `Background.astro`.

## Where Should I Make Changes?

| If you want to...                       | Look in...                     |
| --------------------------------------- | ------------------------------ |
| Add or modify a tweak                   | `shared/tweaks/`               |
| Add a PowerShell helper function        | `shared/tweaks/helpers/`       |
| Change presets or tweak selection logic | `shared/scripts/tweaks.ts`     |
| Add an application                      | `shared/scripts/appinstall.ts` |
| Modify unattended setup generation      | `shared/scripts/unattend.ts`   |
| Change shared UI components             | `shared/components/`           |
| Add or update translations              | `shared/i18n/locales/`         |
| Add shared icons                        | `shared/public/`               |
| Modify native functionality             | `desktop/src-tauri/`           |
| Update documentation                    | `docs/src/content/`            |
