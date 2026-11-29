---
title: Project Structure
---

### `desktop/`

Contains the desktop application.

The Tauri and Rust implementation is located in `desktop/src-tauri/`.

### `website/`

Contains the browser-based version of WinScript.

### `shared/`

Contains code and assets used by both frontends.

| Path                 | Purpose                                      |
| -------------------- | -------------------------------------------- |
| `shared/scripts/`    | Script generators                            |
| `shared/components/` | Shared UI components                         |
| `shared/i18n/`       | Translation files and localization utilities |
| `shared/public/`     | Shared icons, flags, logos, and backgrounds  |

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

These are not shared imports as they differ in functionality.

## Where Should I Make Changes?

| If you want to...                  | Look in...                     |
| ---------------------------------- | ------------------------------ |
| Add or modify a tweak              | `shared/scripts/tweaks.ts`     |
| Add an application                 | `shared/scripts/appinstall.ts` |
| Modify unattended setup generation | `shared/scripts/unattend.ts`   |
| Change shared UI components        | `shared/components/`           |
| Add or update translations         | `shared/i18n/locales/`         |
| Add shared icons                   | `shared/public/`               |
| Modify native functionality        | `desktop/src-tauri/`           |
| Update documentation               | `docs/src/content/`            |
