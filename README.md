# SocioTemplate - The Ultimate Multi-Purpose Flutter App Template

SocioTemplate is a robust, production-ready Flutter 3.x application template designed to jumpstart your development for **Social Media**, **E-Commerce**, **Food Delivery**, and **Real Estate** platforms. It features a clean, feature-first architecture, dynamic theming, and a comprehensive suite of pre-built UI components.

## 🚀 Key Features

### 4 Distinct App Modes
The app transforms completely based on the selected configuration:

*   **Social Mode** (Default): A full social network UI with Feed, Stories (Reels), Chat, People Discovery, and Post Creation.
*   **Food Mode**: A delivery app interface with Restaurant Listings, Food Search, Cart, Checkout, and Order Live Tracking.
*   **Shopping Mode**: An e-commerce platform with Product Catalog (Grid/List), Shopping Cart, Wishlist, and Order History.
*   **Real Estate Mode**: A professional CRM for agents with Dashboard (Sales Graph), Lead Management, Tasks/Activities, Contacts, and MLS-style Property Listings.

### Core Capabilities
*   **Dynamic Theming**: Instantly switch between Light/Dark mode and auto-adjust primary colors based on the active App Mode.
*   **State Management**: Built with `Provider` for efficient, reactive state updates.
*   **Navigation**: robust routing with `GoRouter`, including Auth Guards and deep linking support.
*   **Animations**: Hero transitions, custom painters (Graphs), and smooth page transitions.
*   **Mock Data**: Integrated `DummyService` provides realistic data for effortless prototyping.

## 📱 Screenshots

| Social Feed | Food Delivery | Shopping Cart | Real Estate CRM |
|:-----------:|:-------------:|:-------------:|:---------------:|
| *(Add Screenshot)* | *(Add Screenshot)* | *(Add Screenshot)* | *(Add Screenshot)* |

## 🛠️ Tech Stack

*   **Framework**: Flutter 3.x
*   **Language**: Dart 3.x
*   **State Management**: `provider`
*   **Navigation**: `go_router`
*   **UI Components**: `google_fonts`, `cached_network_image`, `flutter_animate` (optional integration ready)
*   **Backend Integration**: Firebase (FCM ready stub), easily replaceable interactions via Service Repository pattern.

## 🏁 Getting Started

### Prerequisites
*   Flutter SDK (Latest Stable)
*   Android Studio / VS Code
*   Xcode (for iOS)

### Installation

1.  **Clone the repository:**
    ```bash
    git clone https://github.com/yourusername/sociotemplate.git
    cd sociotemplate
    ```

2.  **Install Dependencies:**
    ```bash
    flutter pub get
    ```

3.  **Run the App:**
    ```bash
    flutter run
    ```

## ⚙️ Configuration

You can change the active mode and theme dynamically within the app settings or default it in code.

**Change Default Mode:**
Open `lib/core/config/app_config.dart` and modify the default `AppConfig`:
```dart
  AppConfig({
    this.appName = 'SocioTemplate',
    this.appMode = AppMode.social, // Change to .food, .shopping, or .realEstate
    // ...
  });
```

## 📂 Project Structure

```
lib/
├── core/
│   ├── config/       # App-wide configuration & Router
│   ├── models/       # Data models (Post, Product, Lead, etc.)
│   ├── providers/    # Global state providers (Auth, Theme)
│   ├── services/     # Data services (API, Mock, LocalStorage)
│   └── theme/        # Theme definitions
├── features/
│   ├── auth/         # Login, Signup, Landing pages
│   ├── dashboard/    # Main container & Bottom Navigation
│   ├── social/       # Social Network pages (Feed, Chat, etc.)
│   ├── food/         # Food Delivery pages (Search, Cart, Tracking)
│   ├── shopping/     # E-Commerce pages (Catalog, Wishlist)
│   ├── real_estate/  # Real Estate CRM pages (Leads, Tasks, Dashboard)
│   └── settings/     # App Settings & Configuration
└── shared/           # Reusable widgets (Buttons, Inputs, Cards)
```

## 🤝 Contribution

Contributions are welcome! Please fork the repository and submit a Pull Request.

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.
