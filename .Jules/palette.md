PALETTE'S JOURNAL - CRITICAL LEARNINGS ONLY:

## 2024-05-21 - Input Field Keyboard Types
**Learning:** For mobile apps, setting the correct keyboard type on input fields is a critical micro-UX enhancement. Forcing a user to switch keyboards manually is an unnecessary point of friction.
**Action:** Always check `TextField` and `TextFormField` widgets to ensure the `keyboardType` property is set appropriately (e.g., `TextInputType.phone` for phone numbers, `TextInputType.emailAddress` for emails).
