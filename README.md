# TACustomTabBarController

[![CI Status](http://img.shields.io/travis/Tarek/TACustomTabBarController.svg?style=flat)](https://travis-ci.org/Tarek/TACustomTabBarController)
[![Version](https://img.shields.io/cocoapods/v/TACustomTabBarController.svg?style=flat)](http://cocoapods.org/pods/TACustomTabBarController)
[![License](https://img.shields.io/cocoapods/l/TACustomTabBarController.svg?style=flat)](http://cocoapods.org/pods/TACustomTabBarController)
[![Platform](https://img.shields.io/cocoapods/p/TACustomTabBarController.svg?style=flat)](http://cocoapods.org/pods/TACustomTabBarController)

A fully customisable tab bar controller for iOS. Supports per-item background colour, icon/text layout, custom fonts, separator colour, bar height, and animated transitions between view controllers.

## Requirements

- iOS 9.0+
- Swift 5

## Installation

TACustomTabBarController is available through [CocoaPods](http://cocoapods.org). Add the following line to your `Podfile`:

```ruby
pod 'TACustomTabBarController'
```

## Usage

### Create the tab bar controller

```swift
let customTabBarController = TACustomTabBarController()
```

### Set the view controllers

```swift
customTabBarController.setViewControllers(viewControllers: [vcOne, vcTwo, vcThree])
```

These are the view controllers shown in the tab bar.

### Set a starting view controller (optional)

```swift
customTabBarController.setStartingViewController(viewController: homeViewController)
```

The starting view controller is shown first and is **not** part of the tab bar items.

### Set the delegate

```swift
customTabBarController.delegate = self
```

Implement `TACustomTabBarControllerDelegate` to customise appearance and animations.

### Jump to the starting view controller

```swift
self.CustomTabController?.jumpToStartingViewController()
```

### Select a tab programmatically

```swift
self.CustomTabController?.selectItem(atIndex: 1)
```

## Animations

### ScaleTransform
Scales down the presenting view and scales up the presented view from the same frame.

<img src='https://github.com/tarekabdallah/TACustomTabBarController/blob/master/resources/ScaleTransform.gif' alt="ScaleTransform animation" width='450'>

### ScaleOutAndTransform
Scales down the presenting view and scrolls it off-screen.

<img src='https://github.com/tarekabdallah/TACustomTabBarController/blob/master/resources/scaleOutAndScroll.gif' alt="ScaleOutAndScroll animation" width='450'>

### ScaleUp
Scales down the presenting view and zooms in to preview the presented view.

<img src='https://github.com/tarekabdallah/TACustomTabBarController/blob/master/resources/scaleUp.gif' alt="ScaleUp animation" width='450'>

### ScaleDown
Scales down the presenting view and zooms out to reveal the presented view.

<img src='https://github.com/tarekabdallah/TACustomTabBarController/blob/master/resources/scaleDown.gif' alt="ScaleDown animation" width='450'>

## Example

To run the example project, clone the repo and run `pod install` from the `Example` directory first.

## Author

Tarek — tarekabd1995@gmail.com

## License

TACustomTabBarController is available under the Apache 2.0 license. See the LICENSE file for more info.
