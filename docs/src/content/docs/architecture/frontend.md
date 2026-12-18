---
title: Frontend
---

WinScript has two frontends: a native desktop application and a browser-based website.

Both are built with Astro and share UI components, localization, assets, PowerShell tweaks, and helpers through the `shared/` workspace.

## Shared Components

| Component                                                | Purpose                                                 |
| -------------------------------------------------------- | ------------------------------------------------------- |
| `ScriptToggle`, `DebloatToggle`, `AppToggle`             | Individual selectable tweaks or applications            |
| `ScriptGroup`, `DebloatGroup`, `AppGroup`, `GroupToggle` | Groups related entries                                  |
| `ButtonEntry`                                            | Represents an action rather than a persistent selection |
| `ScriptRadio`                                            | Radio options                                           |
| `Select`                                                 | Dropdown selection                                      |
| `Tab`                                                    | Tab content container                                   |
| `MockupCode`                                             | Code preview                                            |

## Application State

Each frontend has its own `main.ts` in its `src/scripts/` directory.

These files handle platform-specific behavior:

- The desktop `main.ts` uses Tauri APIs for native dialogs, file access, updates, running the script, shortcuts, and reading the OS locale.
- The website `main.ts` uses browser APIs for file download, clipboard access, and detecting the browser locale.

Shared behavior, such as selection state, presets, and script assembly, lives in `shared/scripts/`. Because the two `main.ts` files are separate, changes to shared behavior that is not in `shared/scripts/` may need to be maintained in both.

## Tweaks

Each tweak is a PowerShell file in `shared/tweaks/`. Tweak are not stored in the TypeScript code.

When adding a new tweak:

1. Create `shared/tweaks/<id>.ps1`. The file name must match the `inputId` of the toggle or group item.
2. Use the helper functions in `shared/tweaks/helpers/` when possible.
3. Add the option to the `MainPage.astro` of both frontends.
4. Add the translation keys to the locale files.
5. Add the id to a preset in `shared/scripts/tweaks.ts` if it belongs to one.

## Internationalization

WinScript supports multiple languages through shared localization files.

Translations are stored in:

```text
shared/i18n/locales/
```

Both frontends use locale-specific routes and the shared localization utility:

```text
shared/i18n/utils.ts
```

### Translation Workflow

When adding a new UI string:

1. Search the original key in `en.json`.
2. Add the corresponding translation to the locale file, preferably in the same key position as in `en.json`.
3. Make sure to respect the code style set by the prettier config.
4. Verify that the text displays correctly in the translated languages.

Each language also has a corresponding flag stored in:

```text
shared/public/icons/flags/
```

## Styling and Assets

WinScript uses vanilla CSS for styling.

Shared styles are located in:

```text
shared/styles/
```

This includes:

- `reset.css`
- `atom-one.css`

Each frontend also maintains its own stylesheet in its respective `src/styles/` directory.
