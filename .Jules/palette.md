## 2024-05-22 - Phone Number Input Field
**Learning:** For phone number input fields, do not hardcode a `maxLength` as this is a critical flaw that does not support international numbers. Instead, use `keyboardType: TextInputType.phone` and an `inputFormatter` like `FilteringTextInputFormatter.digitsOnly` to allow flexible, digits-only input.
**Action:** Apply this to the phone number input field on the login page.
