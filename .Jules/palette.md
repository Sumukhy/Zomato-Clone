## 2025-05-14 - Mobile Phone Input Optimization
**Learning:** Mobile users expect specific keyboards for specific inputs. Providing a numeric/phone keyboard for phone number fields significantly reduces cognitive load and input errors.
**Action:** Always specify `keyboardType: TextInputType.phone` and use `FilteringTextInputFormatter.digitsOnly` for phone inputs in Flutter.
