# TACustomTabBarController

[![CI Status](http://img.shields.io/travis/Tarek/TACustomTabBarController.svg?style=flat)](https://travis-ci.org/Tarek/TACustomTabBarController)
[![Version](https://img.shields.io/cocoapods/v/TACustomTabBarController.svg?style=flat)](http://cocoapods.org/pods/TACustomTabBarController)
[![License](https://img.shields.io/cocoapods/l/TACustomTabBarController.svg?style=flat)](http://cocoapods.org/pods/TACustomTabBarController)
[![Platform](https://img.shields.io/cocoapods/p/TACustomTabBarController.svg?style=flat)](http://cocoapods.org/pods/TACustomTabBarController)

A fully customizable tab bar controller for iOS that gives you fine-grained control over the design — including per-item background color, text position, text font, separator color, tab bar height, and transition animations.

## Requirements

- iOS 9.0+
- Swift 5.0+

## Installation

TACustomTabBarController is available through [CocoaPods](http://cocoapods.org). To install it, add the following line to your `Podfile`:

```ruby
pod 'TACustomTabBarController'
```

Then run:

```bash
pod install
```

## Example

To run the example project, clone the repo and run `pod install` from the `Example` directory first.

## Usage

### Create the tab bar controller

```swift
let customTabBarController = TACustomTabBarController()
```

### Set the view controllers

```swift
customTabBarController.setViewControllers(viewControllers: [firstVC, secondVC, thirdVC])
```

Set the view controllers that will appear in the tab bar.

### Set a starting view controller (optional)

```swift
customTabBarController.setStartingViewController(viewController: splashVC)
```

Sets a view controller that is shown first but is **not** part of the tab bar items.

### Set the delegate

```swift
customTabBarController.delegate = self
```

Implement `TACustomTabBarControllerDelegate` to customise colours, fonts, animations, and more.

### Jump to the starting view controller

```swift
self.CustomTabController?.jumpToStartingViewController()
```

Call this from any child view controller to navigate back to the starting view controller.

### Select a tab programmatically

```swift
self.CustomTabController?.selectItem(atIndex: 2)
```

Select a tab bar item at a specific index.

## Animations

### ScaleTransform
Scales down the presenting view and scales up the presented view from the same frame.

<img src='https://github.com/tarekabdallah/TACustomTabBarController/blob/master/resources/ScaleTransform.gif' alt='ScaleTransform animation' width='450'>

### ScaleOutAndScroll
Scales down the presenting view and scrolls it out.

<img src='https://github.com/tarekabdallah/TACustomTabBarController/blob/master/resources/scaleOutAndScroll.gif' alt='ScaleOutAndScroll animation' width='450'>

### ScaleUp
Scales down the presenting view and zooms in to reveal the presented view.

<img src='https://github.com/tarekabdallah/TACustomTabBarController/blob/master/resources/scaleUp.gif' alt='ScaleUp animation' width='450'>

### ScaleDown
Scales down the presenting view and zooms out to reveal the presented view.

<img src='https://github.com/tarekabdallah/TACustomTabBarController/blob/master/resources/scaleDown.gif' alt='ScaleDown animation' width='450'>

## Documentation

Full API documentation is available at [CocoaDocs](http://cocoadocs.org/docsets/TACustomTabBarController/).

## Author

Tarek — tarekabd1995@gmail.com

## License

TACustomTabBarController is available under the Apache 2.0 license. See the LICENSE file for more info.
