## 2024-07-25 - International-Friendly Phone Number Validation
**Learning:** Hardcoding a `maxLength` on phone number inputs is a critical flaw that fails to support international number formats. A better user experience allows for a flexible number of digits.
**Action:** For phone number input fields, use `keyboardType: TextInputType.phone` to present a numeric keyboard and `inputFormatters: [FilteringTextInputFormatter.digitsOnly]` to ensure only digits are entered, without enforcing a restrictive length.
