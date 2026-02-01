## 2025-02-01 - Avoid misleading semantics on non-interactive elements

**Learning:** Adding `Semantics(button: true)` to elements that do not have actual interaction handlers (like `onTap`) is a significant accessibility mistake. It misleads screen reader users into thinking they can interact with those elements.

**Action:** Always verify if an element is actually interactive before marking it as a button or providing action labels in `Semantics`. If an element is just a placeholder or decorative, it should either have no semantics or be marked as decorative.

## 2025-02-01 - Revert unintended lock file changes

**Learning:** Running `flutter test` or other package-related commands can sometimes trigger unintended updates to `pubspec.lock`, which might include major SDK or dependency upgrades.

**Action:** Always check and revert unintended changes to `pubspec.lock` before submitting, especially for micro-UX tasks.
