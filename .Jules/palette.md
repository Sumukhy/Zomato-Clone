## 2025-05-15 - Improving Form Input and Image Accessibility

**Learning:** Phone number fields without proper keyboard types and input formatters lead to poor UX. Additionally, `Image.network` widgets without `errorBuilder` can cause broken UI and test failures in environments where network access is restricted. `Semantics` wrappers are necessary for `InkWell` when the child is a complex widget that doesn't provide its own descriptive label.

**Action:** Always specify `keyboardType: TextInputType.phone` and `FilteringTextInputFormatter.digitsOnly` for phone fields. Always provide an `errorBuilder` for network images to ensure a graceful fallback. Use `Semantics` to label interactive containers.
