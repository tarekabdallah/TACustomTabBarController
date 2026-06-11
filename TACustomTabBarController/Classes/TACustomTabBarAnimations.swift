//
//  TACustomTabBarAnimations.swift
//  CustomTabBarController
//
//  Created by Apple on 5/26/17.
//  Copyright © 2017 Tarek. All rights reserved.
//

import UIKit

class TACustomTabBarAnimations {

    // MARK: - Scale Transform

    /**
     Scales down the presenting view and scales up the presented view from the same frame.
     - parameter presenting:   The view controller being transitioned away from.
     - parameter presented:    The view controller being transitioned to.
     - parameter tabBar:       The hosting tab bar controller.
     - parameter selectedCell: The tapped tab bar cell (optional).
     */
    internal static func scaleTransform(
        presentingViewController presenting: UIViewController,
        presentedViewController presented: UIViewController,
        inTabBar tabBar: TACustomTabBarController,
        selectedCell: UICollectionViewCell? = nil
    ) {
        tabBar.view.isUserInteractionEnabled = false
        presented.view.transform = CGAffineTransform(scaleX: 0.6, y: 0.6)
        presented.view.alpha = 0

        UIView.animateKeyframes(withDuration: 1, delay: 0, options: .calculationModeCubic) {
            UIView.addKeyframe(withRelativeStartTime: 0, relativeDuration: 0.3) {
                presenting.view.transform = CGAffineTransform(scaleX: 0.6, y: 0.6)
            }
            UIView.addKeyframe(withRelativeStartTime: 0.3, relativeDuration: 0.4) {
                presented.view.alpha = 1
                presenting.view.alpha = 0
            }
            UIView.addKeyframe(withRelativeStartTime: 0.7, relativeDuration: 0.3) {
                presenting.view.transform = .identity
                presented.view.transform = .identity
            }
        } completion: { _ in
            tabBar.view.isUserInteractionEnabled = true
        }
    }

    // MARK: - Scale Down

    /**
     Scales down the presenting view and zooms out to reveal the presented view.
     - parameter presenting:   The view controller being transitioned away from.
     - parameter presented:    The view controller being transitioned to.
     - parameter tabBar:       The hosting tab bar controller.
     - parameter selectedCell: The tapped tab bar cell (optional).
     */
    internal static func scaleDown(
        presentingViewController presenting: UIViewController,
        presentedViewController presented: UIViewController,
        inTabBar tabBar: TACustomTabBarController,
        selectedCell: UICollectionViewCell? = nil
    ) {
        tabBar.view.isUserInteractionEnabled = false
        presented.view.transform = CGAffineTransform(scaleX: 1.5, y: 1.5)
        presented.view.alpha = 0

        UIView.animate(withDuration: 1) {
            presenting.view.transform = CGAffineTransform(scaleX: 0.5, y: 0.5)
            presenting.view.alpha = 0
            presented.view.transform = .identity
            presented.view.alpha = 1
        } completion: { _ in
            presenting.view.transform = .identity
            tabBar.view.isUserInteractionEnabled = true
        }
    }

    // MARK: - Scale Up

    /**
     Scales down the presenting view and zooms in to preview the presented view.
     - parameter presenting:   The view controller being transitioned away from.
     - parameter presented:    The view controller being transitioned to.
     - parameter tabBar:       The hosting tab bar controller.
     - parameter selectedCell: The tapped tab bar cell (optional).
     */
    internal static func scaleUp(
        presentingViewController presenting: UIViewController,
        presentedViewController presented: UIViewController,
        inTabBar tabBar: TACustomTabBarController,
        selectedCell: UICollectionViewCell? = nil
    ) {
        tabBar.view.isUserInteractionEnabled = false
        presented.view.transform = CGAffineTransform(scaleX: 0.5, y: 0.5)
        presented.view.alpha = 0

        UIView.animate(withDuration: 1) {
            presenting.view.transform = CGAffineTransform(scaleX: 1.5, y: 1.5)
            presenting.view.alpha = 0
            presented.view.transform = .identity
            presented.view.alpha = 1
        } completion: { _ in
            presenting.view.transform = .identity
            tabBar.view.isUserInteractionEnabled = true
        }
    }

    // MARK: - Scale Out & Scroll Left

    /**
     Scales down the presenting view, scrolls it off to the left, and scales up the presented view.
     - parameter presenting:   The view controller being transitioned away from.
     - parameter presented:    The view controller being transitioned to.
     - parameter tabBar:       The hosting tab bar controller.
     - parameter selectedCell: The tapped tab bar cell (optional).
     */
    internal static func scaleOutAndScrollLeft(
        presentingViewController presenting: UIViewController,
        presentedViewController presented: UIViewController,
        inTabBar tabBar: TACustomTabBarController,
        selectedCell: UICollectionViewCell? = nil
    ) {
        tabBar.view.isUserInteractionEnabled = false
        presented.view.transform = CGAffineTransform(scaleX: 0.5, y: 0.5)
        presented.view.frame.origin.x = -presented.view.frame.width

        UIView.animateKeyframes(withDuration: 1, delay: 0, options: .calculationModeLinear) {
            UIView.addKeyframe(withRelativeStartTime: 0, relativeDuration: 0.3) {
                presenting.view.transform = CGAffineTransform(scaleX: 0.5, y: 0.5)
            }
            UIView.addKeyframe(withRelativeStartTime: 0.3, relativeDuration: 0.4) {
                presented.view.layer.position = tabBar.containerView.center
                presenting.view.frame.origin.x = UIScreen.main.bounds.width
            }
            UIView.addKeyframe(withRelativeStartTime: 0.7, relativeDuration: 0.3) {
                presented.view.transform = .identity
                presented.view.frame = tabBar.containerView.frame
            }
        } completion: { _ in
            presenting.view.removeFromSuperview()
            presenting.view.transform = .identity
            tabBar.view.isUserInteractionEnabled = true
        }
    }

    // MARK: - Scale Out & Scroll Right

    /**
     Scales down the presenting view, scrolls it off to the right, and scales up the presented view.
     - parameter presenting:   The view controller being transitioned away from.
     - parameter presented:    The view controller being transitioned to.
     - parameter tabBar:       The hosting tab bar controller.
     - parameter selectedCell: The tapped tab bar cell (optional).
     */
    internal static func scaleOutAndScrollRight(
        presentingViewController presenting: UIViewController,
        presentedViewController presented: UIViewController,
        inTabBar tabBar: TACustomTabBarController,
        selectedCell: UICollectionViewCell? = nil
    ) {
        tabBar.view.isUserInteractionEnabled = false
        presented.view.transform = CGAffineTransform(scaleX: 0.5, y: 0.5)
        presented.view.frame.origin.x = UIScreen.main.bounds.width

        UIView.animateKeyframes(withDuration: 1, delay: 0, options: .calculationModeLinear) {
            UIView.addKeyframe(withRelativeStartTime: 0, relativeDuration: 0.3) {
                presenting.view.transform = CGAffineTransform(scaleX: 0.5, y: 0.5)
            }
            UIView.addKeyframe(withRelativeStartTime: 0.3, relativeDuration: 0.4) {
                presented.view.layer.position = tabBar.containerView.center
                presenting.view.frame.origin.x = -presenting.view.frame.width
            }
            UIView.addKeyframe(withRelativeStartTime: 0.7, relativeDuration: 0.3) {
                presented.view.transform = .identity
                presented.view.frame = tabBar.containerView.frame
            }
        } completion: { _ in
            presenting.view.removeFromSuperview()
            presenting.view.transform = .identity
            tabBar.view.isUserInteractionEnabled = true
        }
    }
}
