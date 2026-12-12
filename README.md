# doctor_g

A Flutter medical appointment and doctor discovery application (`doctor_g`) built with modular screens, custom reusable widgets, dynamic color theming (`AppColors.e5A88C6` as the primary accent color), and connected navigation flows.

## Features & Screens

* **Authentication Flow (`SignInScreen`, `CreateAccountScreen`, Forgot Password Flow)**:
  * `SignInScreen` supports email and password inputs, a `Forgot Password` bottom sheet flow (`ForgotPasswordSheet` -> `EnterCodeSheet` -> `ResetPasswordSheet`) that routes to `HomeScreen` upon password update, and direct navigation to `HomeScreen` when pressing `Sign In`.
  * `CreateAccountScreen` (`Create New Account`) includes `Full Name`, `Password`, `Email`, and `Mobile Number` fields, social login options, a link back to `Sign In`, and routes directly to `HomeScreen` when pressing `Sign Up`.
* **Home Screen (`HomeScreen`)**:
  * Features a unified top `appBar` displaying the user avatar (`assets/images/profile.jpg`), welcome greeting (`Hi,Welcome Back,`), user name (`Pankaj Sharma`), and a notification bell with an unread indicator dot.
  * Includes a search bar (`Search a Doctor`), a `Medical Center` banner card (`assets/images/medical.png`) with banner indicator dots, horizontal `Categories` chips (`Denteeth`, `Theripist`, `Surgeon`), an `All Doctors` section with `See All` routing to `AllDoctorsScreen`, and a featured doctor card (`Dr.Pankaj`, `assets/images/dr.pankaj.png`) with favorite toggle, `5.0` rating, and `Book` button routing to `AppointmentScreen`.
  * Uses a bottom navigation bar (`Home`, `Schedule` / `SelectDateTimeScreen`, `Chat`, and `Profile` / `AppointmentScreen`) with state updates and screen navigation.
* **Appointment Details Screen (`AppointmentScreen`)**:
  * Displays a back button that returns to `HomeScreen`, the `Appointment` title, doctor profile image (`assets/images/profile.jpg`), doctor name (`Dr.Pankaj`), chat and phone icon buttons, specialty (`Denteeth`), fee (`$120.00`), `Details` description, interactive `Working Hours` (`10.00 AM`, `11.00 AM`, `12.00 PM`) and `Date` (`Sun 4`, `Mon 5`, `Tue 6`) selectors with `See All` links to `SelectDateTimeScreen`, and a `Book an Appointment` button routing to `SelectDateTimeScreen`.
* **Select Date And Time Screen (`SelectDateTimeScreen`)**:
  * Provides a back button to `HomeScreen`, `Select Date And Time` header, month/year header (`May` / `2023`), weekday headers (`M T W T F S S`), an interactive monthly calendar grid, `Available Time Slot` buttons (`10.00 AM`, `11.00 AM`, `12.00 PM`), a `Set Appointment` button routing to `PaymentScreen`, and bottom navigation support.
* **Payment Screen (`PaymentScreen`)**:
  * Top section in the primary color with a circular back button, `Payment` title, and amount (`$120.00`), above a rounded white sheet with `Doctor Chanalding Payment Method`, `Card Payment` and `Cash Payment` toggle buttons, `Card Number`, `Expiry Date`, `CVV`, and `Name` fields, and a `Pay Now` button routing to `PaymentSuccessScreen`.
* **Payment Success Screen (`PaymentSuccessScreen`)**:
  * Displays a circular checkmark badge, `Congratulations` heading, `Your Payment Is Successfully` message, and a `Back` button that exits the app via `SystemNavigator.pop()`.

## Navigation Flow

1. `SignInScreen` / `CreateAccountScreen` / Reset Password -> `HomeScreen`
2. `HomeScreen` (`See All` / `Book` / Profile nav item) -> `AllDoctorsScreen` or `AppointmentScreen`
3. `AppointmentScreen` (`Book an Appointment` / `See All`) or `HomeScreen` (Time nav item) -> `SelectDateTimeScreen`
4. `SelectDateTimeScreen` (`Set Appointment`) -> `PaymentScreen`
5. `PaymentScreen` (`Pay Now`) -> `PaymentSuccessScreen`
6. `PaymentSuccessScreen` (`Back`) -> Exits application (`SystemNavigator.pop()`)

## Assets & Project Structure

Expected image assets under `assets/images/`:

![Profile](assets/images/profile.jpg)
![Medical Center](assets/images/medical.png)
![Dr. Pankaj](assets/images/dr.pankaj.png)
![DoctorG](assets/images/DoctorG.png)
![Dr. Pankaj 2](assets/images/dr.pankaj2.png)
![Dr. Pankaj 3](assets/images/dr.pankaj3.png)

Core and screen modules:

* `lib/core/app_colors.dart`
* `lib/core/app_styles.dart`
* `lib/screens/sign_in_screen.dart`
* `lib/screens/create_account_screen.dart`
* `lib/screens/home_screen.dart`
* `lib/screens/all_doctors_screen.dart`
* `lib/screens/appointment_screen.dart`
* `lib/screens/select_date_time_screen.dart`
* `lib/screens/payment_screen.dart`
* `lib/screens/payment_success_screen.dart`

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.