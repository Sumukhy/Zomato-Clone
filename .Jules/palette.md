## 2025-05-14 - Selective Semantics for Interactive Elements
**Learning:** Labeling non-functional elements as buttons (via `Semantics(button: true)`) is an accessibility anti-pattern. It provides misleading feedback to screen reader users, indicating an interactivity that doesn't exist. Also, standard Flutter buttons like `TextButton` already have built-in semantics, making additional wrappers redundant.
**Action:** Only add interactive semantics to elements that have actual interaction handlers (like `onTap`). Trust built-in widget semantics for standard buttons.
