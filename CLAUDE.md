# CLAUDE.md

This file provides guidance to Claude (and other AI coding assistants) when working with the **TACustomTabBarController** repository.

## Project Overview

**TACustomTabBarController** is an iOS CocoaPods library (Swift) that provides a highly customisable tab bar controller. It allows developers to control tab bar item design (background colours, text position, font, etc.) and supports several built-in transition animations.

- **Version:** 0.1.2
- **Platform:** iOS 9.0+
- **License:** Apache License 2.0
- **Author:** Tarek (tarekabd1995@gmail.com)
- **CocoaPods:** `pod "TACustomTabBarController"`

## Repository Structure

```
TACustomTabBarController/
├── TACustomTabBarController/   # Library source code (Classes/**/*)
├── Example/                    # Example Xcode project
├── resources/                  # GIF demos of animations
├── TACustomTabBarController.podspec
├── .travis.yml                 # CI configuration (Travis CI)
├── LICENSE                     # Apache License 2.0
└── README.md
```

## Getting Started

### Running the Example App

```bash
git clone https://github.com/tarekabdallah/TACustomTabBarController.git
cd TACustomTabBarController/Example
pod install
open TACustomTabBarController.xcworkspace
```

### Installing via CocoaPods

Add to your `Podfile`:
```ruby
pod 'TACustomTabBarController'
```
Then run:
```bash
pod install
```

## Key API Usage

```swift
// 1. Create the controller
let customTabBarController = TACustomTabBarController()

// 2. Set an optional starting (non-tab) view controller
customTabBarController.setStartingViewController(viewController: myHomeVC)

// 3. Set the tab view controllers
customTabBarController.setViewControllers(viewControllers: [feedVC, profileVC, settingsVC])

// 4. Set the delegate (for animation & event callbacks)
customTabBarController.delegate = self

// 5. Navigate programmatically
self.CustomTabController?.jumpToStartingViewController()
self.CustomTabController?.selectItem(atIndex: 2)
```

## Supported Transition Animations

| Animation | Description |
|-----------|-------------|
| `ScaleTransform` | Scales down the presenting view; scales up the presented view from the same frame |
| `ScaleOutAndTransform` | Scales down the presenting view and scrolls it out |
| `ScaleUp` | Scales down presenting view; zooms in to reveal the presented view |
| `ScaleDown` | Scales down presenting view; zooms out to reveal the presented view |

Animations are configured via the delegate.

## CI

This project uses **Travis CI** (`.travis.yml`). Ensure all builds pass before merging PRs.

To validate the podspec locally:
```bash
pod lib lint TACustomTabBarController.podspec
```

## Development Notes

- Source files live under `TACustomTabBarController/Classes/` — this is what CocoaPods packages.
- The `Example/` project is the best place to test changes end-to-end.
- Always run `pod install` inside `Example/` after modifying the podspec or source structure.
- Bump `s.version` in `TACustomTabBarController.podspec` when releasing a new version, and tag the commit accordingly.
