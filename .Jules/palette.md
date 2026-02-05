## 2026-02-05 - Handling Network Image Failures for UX and Testability
**Learning:** In Flutter, `Image.network` widgets can cause test failures in environments where network access is restricted. From a UX perspective, a failed image load leaves a blank space or a broken icon. Adding an `errorBuilder` provides a graceful fallback UI and prevents tests from crashing.
**Action:** Always provide an `errorBuilder` (and ideally a `loadingBuilder`) for `Image.network` widgets to ensure a robust user experience and smoother testing.
