# Noorva AI - Technical Documentation

A high-fidelity Flutter implementation of the Noorva AI interface, engineered with a focus on 1:1 UI/UX compliance, modular scalability, and optimized rendering performance.

## 🏛 Architectural Overview

The project implements a **Hybrid Clean Architecture** pattern. This approach decouples the core business logic from the UI layer, ensuring that the presentation remains thin and reactive.

### Core Layers:
- **Presentation Layer**: Utilizes a Controller-based pattern (e.g., `HomeController`). UI is composed primarily of optimized `StatelessWidget` fragments to minimize the widget rebuild cycle.
- **Domain/Data Layer**: Feature-specific logic encapsulated within the `features/` directory, following a modular structure for easier maintenance and testing.
- **Core Layer**: Centralized repository for shared infrastructure, including dependency injection (`app_dependencies.dart`), navigation logic, and design system constants.

## 🛠 Engineering Principles

### 1. Zero-Hardcoding Policy
Strict adherence to a centralized constants system. No literal strings, hex colors, or magic numbers exist within the UI layer.
- `AppStrings`: Manages all localized and static text.
- `AppColors`: Implements the design's specific glassmorphism palette (e.g., `white05` through `white12` overlays).
- `AppSpacing`: Standardized padding and margin values to maintain vertical and horizontal rhythm.

### 2. UI Fidelity & Rendering
- **Pixel-Perfect Icons**: Fixed 40x40 and 36x36 SVG rendering using the `flutter_svg` package. 
- **Glassmorphism**: Custom `BackdropFilter` and `BoxDecoration` configurations are used to achieve the depth-effect required by the Figma specification on a pure black (`#000000`) canvas.
- **Stateless Reusability**: Componentized the UI into reusable widgets (Pills, Input Bars, Priority Cards) to ensure consistency across different application states.

### 3. Asset Pipeline
All iconography is vector-based (SVG) to ensure crisp rendering across different device pixel densities (DPI).
- **Targeting**: Hamburger/Menu -> `target.svg`
- **Actions**: Attachments/Edit -> `docs.svg`
- **Flow**: Navigation Arrow -> `vector.svg`

##  Technical Setup

### Dependency Injection
Dependencies are initialized via `app_dependencies.dart`, ensuring a single source of truth for service and controller lifecycles.

### Build Instructions
```bash
# Fetch dependencies
flutter pub get

# Run development build
flutter run

# Generate release bundle
flutter build apk --release
```

## 🛡 Performance Optimization
- Used `const` constructors wherever possible to reduce memory footprint.
- Optimized the background image rendering to prevent jank during transitions.
- Implemented `SafeArea` and `MediaQuery` constraints to ensure responsive layout across various aspect ratios.

---
**Noorva AI | Professional Flutter Implementation**
