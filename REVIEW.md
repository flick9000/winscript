# Review of uncommitted changes

Checked: all `shared/tweaks/*.ps1` parse without errors, all locale JSON files are valid, and the new `debloatedge.ps1` policy list contains all 39 keys from the old file (none lost).

## Bugs

### 1. The basic preset lost part of the Recall tweak

`shared/tweaks/recall.ps1` no longer sets `DisableAIDataAnalysis` and no longer removes the `\Microsoft\Windows\WindowsAI\` tasks. Both moved to `shared/tweaks/aicore.ps1`.

The `basic` preset (`shared/scripts/tweaks.ts`) still includes `recall` but not `aicore`. Result: the basic preset no longer disables AI data analysis and no longer removes the WindowsAI tasks, which it did before this change.

Fix: add `aicore` to the `basic` preset, or keep those two actions in `recall`.

### 2. Spanish locale was not renamed

`shared/i18n/locales/es.json` still has `debloat.ai.aiappxpackages` and has no `debloat.ai.aicore`. The page asks for `debloat.ai.aicore`, so the Spanish UI falls back to the English text "Remove AI Core".

Fix: rename the key in `es.json`. The other 14 locale files also keep the old key. Display is covered by the English fallback, but the key is now dead in every file.

## Improvements

### 1. `aifiles.ps1` adds the Office AI paths twice

The 4 Office paths are in the list twice: once before the blank line and once after it. The second block also has no commas between the strings. It works because `@()` collects each line, so nothing is lost, but the doubles are removed twice and the grouping is easy to misread.

Fix: keep one entry per path and use commas between all items.

### 2. Copilot policies are copied in two files

`copilot.ps1` sets 13 Edge Copilot policies that `debloatedge.ps1` also sets. If one list changes, the other will not. Consider one shared list or helper for the Edge Copilot keys.

### 3. Appx removal workaround is copied

`aicore.ps1` carries the same `AppxAllUserStore` / `NonRemovable` block that `Remove-Packages` does not handle. It is now a separate copy. If another tweak needs it, it will be copied again. Consider adding an option to `Remove-Packages`.
