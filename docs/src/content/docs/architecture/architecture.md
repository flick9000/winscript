---
title: Architecture
---

This page introduces the technical architecture and design principles behind WinScript. It is intended for developers who want to understand how the project is organized and how its main parts work together.

## Overview

WinScript is a monorepo containing three workspaces:

- **`desktop/`** – The native Windows application, built with Tauri v2, Astro, and Rust.
- **`website/`** – The browser-based version, built with Astro.
- **`shared/`** – Common UI components, translations, assets, PowerShell tweaks, and helpers used by both frontends.

The desktop application and website share most of their implementation. Both use the same UI components, localization files, tweak files, and helpers.

This ensures that script generation behaves consistently regardless of which frontend is being used.

## Design Principles

- **File-based tweaks:** Tweak files are discovered by name at build time. A file is added to the generated script when its matching option is selected.
- **Reusable helpers:** Common PowerShell functions live in `shared/tweaks/helpers/` and are added to the generated script as helper functions.
- **Internationalization:** All user-facing text is translatable and stored in locale files rather than hard-coded into components or scripts.
- **Small binaries:** Release builds prioritize executable size and performance.

## Architecture at a Glance

```text
                 WinScript Monorepo
                        |
          +-------------+-------------+
          |             |             |
       desktop/      website/      shared/
          |             |             |
       Tauri v2        Astro       Astro Components
       Astro           Browser     Localization
       Rust            Frontend    Styles & Assets
          |             |          Tweaks & Helpers
          |             |
          |             |
          +-------------+-------------+
                        |
                Shared Application Logic
```

## Website

The website runs entirely in the browser. It can generate, preview, copy, and export scripts, but it does not have a native backend.

Operations requiring direct access to the operating system are exclusive to the desktop application.
