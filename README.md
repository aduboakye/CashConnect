# CashPay

CashPay is a personal finance and payments app I am building in Flutter. It covers peer-to-peer transfers, group savings, scheduled payments and spending analytics, with a focus on polished, animated UI.

> **Status:** front end in active development (about 40 screens, ~28,000 lines of Dart). Screens currently use sample data; the backend and database are the next stage, and all money movement will be tested in provider sandboxes before anything goes live.

## Screenshots
<p>
  <img width="220" alt="CashPay screen 1" src="https://github.com/user-attachments/assets/f3f7ecb1-861e-4acd-986d-e88dec61d005" />
  <img width="220" alt="CashPay screen 2" src="https://github.com/user-attachments/assets/cf82ad64-99ce-4ada-93c6-7997ec719f2c" />
  <img width="220" alt="CashPay screen 3" src="https://github.com/user-attachments/assets/511a4f08-607e-4f08-8c17-894352615320" />
  <img width="220" alt="CashPay screen 4" src="https://github.com/user-attachments/assets/7e252f29-ec1c-44b3-88fa-6a4b7ce89eb7" />
</p>

## Features

**Transfers**
- Send and request money, with a custom in-app keypad and confirmation and success screens
- Multi-send: pay several people in one batch
- Split a payment across a group of members
- Scheduled transfers and recurring auto-pay
- QR code scan to pay
- Transfer limits

**Group savings (susu)**
- Create a susu group, add members and track contributions
- Rotating payout schedule so each member receives the pot in turn

**Money management**
- Savings vault
- Expense analytics with charts
- Loans and credit overview

**Account and community**
- Sign-up, login and linking a bank account
- In-app messaging and support
- Business ads and stories feed
- Animated splash screen

## Tech stack

- **Flutter / Dart** (Dart SDK ^3.10)
- **Charts:** fl_chart
- **QR scanning:** mobile_scanner
- **Scheduling UI:** table_calendar
- **Animation and effects:** shimmer, animated_text_kit, zoom_tap_animation, glow_effects, flutter_shaders_ui, drawing_animation_plus
- **Fonts and icons:** google_fonts, Material Symbols, Fluent UI icons

## Project structure

```
lib/
├── splashscreen page/      # Animated launch screen
├── login and signup page/  # Auth and bank linking
├── cashpay Dashboard/      # Home dashboard
├── TransferPage/           # Send, request, multi-send, split, schedule, QR scan
├── Susu_page/              # Group savings and rotation
├── saiving vault/          # Savings vault
├── Expense Analytics/      # Spending charts
├── loans and credit/       # Loans and credit
├── Messaging and support/  # Chat and support
└── Bussines ads hub/       # Ads and stories feed
```

## Run it locally

```bash
git clone https://github.com/aduboakye/cashconnect.git
cd cashconnect
flutter pub get
flutter run
```

## Roadmap

- [x] Design and Flutter interface for core screens
- [ ] Backend API and database (users, accounts, transfers, groups)
- [ ] Connect screens to live data
- [ ] Integrate a Banking-as-a-Service provider in sandbox mode
- [ ] Testing, then release

## Author

**Adu Boakye Yiadom Owusu**, Computer Science student at Framingham State University
[GitHub](https://github.com/aduboakye)
