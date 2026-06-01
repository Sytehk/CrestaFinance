<p align="center"><img src="assets/images/app-logo.png" alt="CrestaFinance" width="160"></p>

# CrestaFinance

CrestaFinance is a cross-platform internet banking app for Android and iOS. Customers manage their accounts, move money and apply for savings and loan products from their phone.

## Features

- **Accounts:** sign up, OTP verification, profile and account details.
- **Transfers:** send money to saved beneficiaries and view the full transaction history.
- **Deposits and withdrawals:** add funds and withdraw through the available methods.
- **Savings and loans:** deposit pension schemes (DPS), fixed deposits (FDR) and loan applications.
- **Airtime:** mobile top-ups by operator.
- **Extras:** referrals, support tickets, push notifications and multiple languages.

## Tech stack

- Flutter and Dart 3
- GetX for state and navigation
- Dio and HTTP for the API
- Firebase Cloud Messaging for push notifications

## Running the app

Set your backend address in one place: `domainUrl` in `lib/core/utils/url.dart` (it ships as the placeholder `https://api.example.com/`).

The Firebase config files are not in the repo. Create your own Firebase project and run `flutterfire configure` to generate them.

```bash
flutter pub get
flutter run
```

## Author

Built by [AceNetics](https://acenetics.dev).
