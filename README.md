# FlexStreak

An ADHD-friendly habit tracking app for iOS with flexible streaks and positive reinforcement.

## Features

- **Flexible Streaks**: Don't start over when you miss a day. We celebrate progress, not perfection.
- **ADHD-Friendly Design**: Simple, encouraging, and judgment-free interface.
- **HealthKit Integration**: Sync with Apple Health for step count, active energy, exercise minutes, mindful minutes, and sleep analysis.
- **Achievement System**: Unlock achievements to stay motivated.
- **Home Screen Widgets**: View your progress at a glance with customizable widgets.
- **iCloud Sync**: Seamlessly sync your habits across all your Apple devices.
- **Data Export**: Export your data in JSON or CSV format.

## Requirements

- iOS 17.0+
- Xcode 15.0+

## Installation

1. Clone the repository:
```bash
git clone https://github.com/asunnyboy861/flexstreak.git
```

2. Open `flexstreak/flexstreak.xcodeproj` in Xcode.

3. Build and run on your iOS device or simulator.

## Configuration

### Required Capabilities

The app requires the following capabilities to be enabled in Xcode:

- **HealthKit**: For reading and writing health data
- **iCloud**: For CloudKit synchronization
- **App Groups**: For sharing data between the app and widgets

### Entitlements

Make sure the following entitlements are configured:

- `com.apple.developer.healthkit`
- `com.apple.developer.icloud-container-identifiers`
- `com.apple.developer.icloud-services` (CloudKit)
- `com.apple.security.application-groups`

## Project Structure

```
flexstreak/
├── Models/              # Data models
├── Services/            # Business logic and external integrations
├── Views/
│   ├── Main/           # Main tab views
│   ├── Habit/          # Habit-related views
│   ├── Components/     # Reusable UI components
│   └── Onboarding/     # First-time user experience
└── Extensions/         # Swift extensions
```

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## License

This project is licensed under the MIT License.
