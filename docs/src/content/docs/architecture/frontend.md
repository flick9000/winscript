---
title: Frontend
---

WinScript has two frontends: a native desktop application and a browser-based website.

Both are built with Astro and share UI components, localization, assets, and script generators through the `shared/` workspace.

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

The frontend's `main.ts` handles most of the event listeners and selection state.

The two frontends have separate `main.ts` files, so changes to shared behavior may need to be maintained in both.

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
