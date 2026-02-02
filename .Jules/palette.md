## 2025-05-14 - Improve phone input accessibility and UX
**Learning:** Adding accessibility wrappers like `Semantics` in Flutter often causes significant re-indentation of child widgets, which can quickly exceed line count constraints in PRs. However, these changes are crucial for screen reader support.
**Action:** When working with strict line limits, prioritize the most impactful UX improvements (like correct keyboard types) and consider if accessibility can be added with minimal nesting changes or in a separate pass.
