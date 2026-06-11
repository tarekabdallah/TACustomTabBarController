//
//  TACustomTabBarController.swift
//  CustomTabBarController
//
//  Created by Apple on 5/19/17.
//  Copyright © 2017 Tarek. All rights reserved.
//

import UIKit
import ObjectiveC

/**
 This is the Controller Delegate. It should be implemented in order to set the position of the text with respect to the image.
 */
@objc public protocol TACustomTabBarControllerDelegate: AnyObject {
    /// Decide where to display the text in the collection view. Default: belowImage
    @objc optional func setTextPositionWithRespectToImage(tabBar: TACustomTabBarController, atIndex itemIndex: Int) -> ItemTextPosition
    /// Set the background color of item at index. Default: systemGroupedBackground
    @objc optional func setItemBackgroundColor(tabBar: TACustomTabBarController, atIndex itemIndex: Int) -> UIColor
    /// Set the text color of item at index.
    @objc optional func setItemTextColor(tabBar: TACustomTabBarController, atIndex itemIndex: Int) -> UIColor
    /// Set the selected item text color of item at index.
    @objc optional func setSelectedItemColor(tabBar: TACustomTabBarController, atIndex itemIndex: Int) -> UIColor
    /// Set the item text font of item at index.
    @objc optional func setItemTextFont(tabBar: TACustomTabBarController, atIndex itemIndex: Int) -> UIFont
    /// Set the color of the separator. Default: white
    @objc optional func separatorColor(tabBar: TACustomTabBarController) -> UIColor
    /// Set the tabBar height. Default: 49
    @objc optional func tabBarHeight(tabBar: TACustomTabBarController) -> CGFloat
    /// Set containerView background image to use with animations.
    @objc optional func containerViewBackgroundImage(tabBar: TACustomTabBarController) -> UIImage
    /// Set containerView background color to use with animations.
    @objc optional func containerViewBackgroundColor(tabBar: TACustomTabBarController) -> UIColor
    /// Set the animation used while switching view controllers. Default: .none
    @objc optional func animationType(tabBar: TACustomTabBarController) -> AnimationType
}

/**
 Animation used while changing from one view controller to another.

 - none: No animation.
 - scaleTransform: Scales down the presenting view and scales up the presented view from the same frame.
 - scaleDown: Scales down the presenting view and zooms out to reveal the presented view.
 - scaleUp: Scales down the presenting view and zooms in to preview the presented view.
 - scaleOutAndScroll: Scales down the presenting view and scrolls it out.
 */
@objc public enum AnimationType: Int {
    case none = 0, scaleTransform = 1, scaleDown = 2, scaleUp = 3, scaleOutAndScroll = 4
}

/**
 TACustomTabBarController can be used instead of the default UITabBarController.
 It provides additional features such as configurable text position relative to icons,
 per-item background color, text color, separator color, and tab bar height.

 It also supports a starting view controller that is not part of the tab bar,
 and allows jumping back to it at any time.
 */
open class TACustomTabBarController: UIViewController {

    /// Container view where all the view controllers will be displayed. Get only.
    public internal(set) var containerView = UIView(frame: .zero)
    /// Array of view controllers managed by the tab bar. Get only.
    public internal(set) var viewControllers: [UIViewController]!
    /// The starting view controller (not part of the tab bar). Get only.
    public internal(set) var startingViewController: UIViewController!
    /// IndexPath of the currently selected item. Nil when the starting view controller is shown.
    public internal(set) var selectedIndexPath: IndexPath?
    /// The tab bar collection view. Get only.
    public internal(set) var tabBar: UICollectionView!
    /// Animation used on presentation.
    public internal(set) var preferredAnimation: AnimationType = .none

    /// Weak delegate reference to avoid retain cycles.
    public weak var delegate: TACustomTabBarControllerDelegate?
    /// Height of the tab bar. Settable.
    public var tabBarHeight: CGFloat!

    override open func viewDidLoad() {
        super.viewDidLoad()
        self.view.backgroundColor = .white
        self.view.insertSubview(containerView, at: 0)
        tabBarHeight = delegate?.tabBarHeight?(tabBar: self) ?? 49
        setTabBar()
        setTabBarConstraints()
        setContainerView()
        addChildViewControllers()
        tabBar.register(TACustomCollectionViewCell.self, forCellWithReuseIdentifier: "tabBarItem")
        preferredAnimation = delegate?.animationType?(tabBar: self) ?? .none
    }

    override open func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        if startingViewController == nil {
            selectedIndexPath = IndexPath(item: 0, section: 0)
            tabBar.delegate?.collectionView!(tabBar, didSelectItemAt: selectedIndexPath!)
            tabBar.selectItem(at: selectedIndexPath, animated: true, scrollPosition: .top)
            startingViewController = viewControllers.first
        }
    }

    private func addChildViewControllers() {
        for viewController in viewControllers {
            addChild(viewController)
            viewController.view.frame = containerView.bounds
            viewController.CustomTabController = self
        }
    }

    /// Sets up the tab bar collection view and adds it to the view hierarchy.
    private func setTabBar() {
        let flowLayout = UICollectionViewFlowLayout()
        flowLayout.minimumInteritemSpacing = 1
        flowLayout.minimumLineSpacing = 1
        flowLayout.sectionInset = .zero
        flowLayout.scrollDirection = .horizontal

        tabBar = UICollectionView(frame: .zero, collectionViewLayout: flowLayout)
        tabBar.backgroundColor = .white
        giveTabBarEffect(view: tabBar)
        self.view.addSubview(tabBar)
        tabBar.backgroundColor = delegate?.separatorColor?(tabBar: self) ?? .white
    }

    /// Adds Auto Layout constraints for the tab bar.
    private func setTabBarConstraints() {
        tabBar.translatesAutoresizingMaskIntoConstraints = false
        tabBar.delegate = self
        tabBar.dataSource = self

        // Respect the safe area so the tab bar sits above the home indicator on modern devices.
        NSLayoutConstraint.activate([
            tabBar.bottomAnchor.constraint(equalTo: self.view.safeAreaLayoutGuide.bottomAnchor),
            tabBar.leftAnchor.constraint(equalTo: self.view.leftAnchor),
            tabBar.rightAnchor.constraint(equalTo: self.view.rightAnchor),
            tabBar.heightAnchor.constraint(equalToConstant: tabBarHeight)
        ])
    }

    /// Adds Auto Layout constraints for the container view.
    private func setContainerView() {
        containerView.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            containerView.topAnchor.constraint(equalTo: self.view.topAnchor),
            containerView.leftAnchor.constraint(equalTo: self.view.leftAnchor),
            containerView.rightAnchor.constraint(equalTo: self.view.rightAnchor),
            containerView.bottomAnchor.constraint(equalTo: self.tabBar.topAnchor)
        ])

        containerView.backgroundColor = delegate?.containerViewBackgroundColor?(tabBar: self) ?? .black

        if let image = delegate?.containerViewBackgroundImage?(tabBar: self) {
            let backgroundImage = UIImageView(frame: self.view.bounds)
            backgroundImage.image = image
            backgroundImage.contentMode = .scaleAspectFill
            containerView.backgroundColor = .clear
            self.view.insertSubview(backgroundImage, at: 0)
        }
    }

    /// Applies the standard tab bar drop-shadow effect to the given view.
    private func giveTabBarEffect(view: UIView) {
        view.clipsToBounds = false
        view.layer.shadowOffset = CGSize(width: 0, height: -1.0 / UIScreen.main.scale)
        view.layer.shadowRadius = 0
        view.layer.shadowColor = UIColor.black.cgColor
        view.layer.shadowOpacity = 0.4
    }

    /**
     Sets the view controllers to be displayed in the tab bar.
     - parameter viewControllers: List of view controllers to show in the tab bar.
     */
    public func setViewControllers(viewControllers: [UIViewController]) {
        self.viewControllers = viewControllers
    }

    /**
     Sets the starting view controller. If not called, the first view controller in the list is used.
     - parameter viewController: The view controller shown at launch; not added to the tab bar.
     */
    public func setStartingViewController(viewController: UIViewController) {
        startingViewController = viewController
        addChild(viewController)
        viewController.view.frame = containerView.bounds
        viewController.CustomTabController = self
        containerView.addSubview(viewController.view)
    }

    /**
     Navigates back to the starting view controller.
     */
    public func jumpToStartingViewController() {
        if let currentIndex = selectedIndexPath {
            tabBar.deselectItem(at: currentIndex, animated: true)
            selectedIndexPath = nil
        }
        for (index, viewController) in viewControllers.enumerated() {
            if viewController === startingViewController {
                tabBar.selectItem(at: IndexPath(item: index, section: 0), animated: true, scrollPosition: .top)
                return
            }
        }
        // startingViewController is not in viewControllers — show it directly.
        if selectedIndexPath == nil {
            startingViewController.view.frame = containerView.bounds
            containerView.addSubview(startingViewController.view)
        }
    }

    /**
     Selects the tab bar item at the given index.
     - parameter index: The index of the view controller to select.
     */
    public func selectItem(atIndex index: Int) {
        guard index >= 0, index < viewControllers.count else {
            assertionFailure("TACustomTabBarController: selectItem(atIndex:) index \(index) is out of bounds (count: \(viewControllers.count)).")
            return
        }
        tabBar.selectItem(at: IndexPath(item: index, section: 0), animated: true, scrollPosition: .top)
    }
}

// MARK: - UICollectionView DataSource & Delegate
extension TACustomTabBarController: UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {

    public func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return viewControllers.count
    }

    public func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "tabBarItem", for: indexPath) as? TACustomCollectionViewCell else {
            return UICollectionViewCell()
        }

        cell.backgroundColor = delegate?.setItemBackgroundColor?(tabBar: self, atIndex: indexPath.item)
            ?? UIColor.systemGroupedBackground
        cell.inactiveColor = delegate?.setItemTextColor?(tabBar: self, atIndex: indexPath.item) ?? .gray
        cell.selectedColor = delegate?.setSelectedItemColor?(tabBar: self, atIndex: indexPath.item) ?? .systemBlue
        cell.titleTextPosition = delegate?.setTextPositionWithRespectToImage?(tabBar: self, atIndex: indexPath.item) ?? .belowImage
        cell.titleLabel.font = delegate?.setItemTextFont?(tabBar: self, atIndex: indexPath.item)
            ?? cell.titleLabel.font.withSize(12)

        if let tabBarItem = viewControllers[indexPath.item].tabBarItem {
            cell.titleLabel.text = tabBarItem.title
            cell.titleImageView.image = tabBarItem.image
            cell.inactiveImage = tabBarItem.image
            cell.selectedImage = tabBarItem.selectedImage
        }
        return cell
    }

    public func collectionView(_ collectionView: UICollectionView,
                               layout collectionViewLayout: UICollectionViewLayout,
                               sizeForItemAt indexPath: IndexPath) -> CGSize {
        let totalWidth = collectionView.bounds.width
        let count = CGFloat(viewControllers.count)
        let columns = min(count, 5)
        return CGSize(width: (totalWidth / columns) - 1, height: collectionView.frame.height)
    }

    public func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        if selectedIndexPath == nil {
            startingViewController.view.removeFromSuperview()
        }
        let viewController = viewControllers[indexPath.item]
        containerView.addSubview(viewController.view)
        viewController.view.frame = containerView.bounds
        viewController.didMove(toParent: self)

        guard let previousIndex = selectedIndexPath, previousIndex != indexPath else {
            selectedIndexPath = indexPath
            return
        }

        let selectedCell = collectionView.cellForItem(at: indexPath)
        let presenting = viewControllers[previousIndex.item]

        switch preferredAnimation {
        case .scaleDown:
            TACustomTabBarAnimations.scaleDown(presentingViewController: presenting, presentedViewController: viewController, inTabBar: self, selectedCell: selectedCell)
        case .scaleUp:
            TACustomTabBarAnimations.scaleUp(presentingViewController: presenting, presentedViewController: viewController, inTabBar: self, selectedCell: selectedCell)
        case .scaleTransform:
            TACustomTabBarAnimations.scaleTransform(presentingViewController: presenting, presentedViewController: viewController, inTabBar: self, selectedCell: selectedCell)
        case .scaleOutAndScroll:
            if indexPath.row > previousIndex.row {
                TACustomTabBarAnimations.scaleOutAndScrollRight(presentingViewController: presenting, presentedViewController: viewController, inTabBar: self, selectedCell: selectedCell)
            } else {
                TACustomTabBarAnimations.scaleOutAndScrollLeft(presentingViewController: presenting, presentedViewController: viewController, inTabBar: self, selectedCell: selectedCell)
            }
        default:
            break
        }

        selectedIndexPath = indexPath
    }

    public func collectionView(_ collectionView: UICollectionView, didDeselectItemAt indexPath: IndexPath) {}

    public func collectionView(_ collectionView: UICollectionView,
                               layout collectionViewLayout: UICollectionViewLayout,
                               insetForSectionAt section: Int) -> UIEdgeInsets {
        return .zero
    }
}

// MARK: - UIViewController Extension (Associated Object)
private var customViewControllerKey: UInt8 = 0

extension UIViewController {
    public var CustomTabController: TACustomTabBarController? {
        get {
            return objc_getAssociatedObject(self, &customViewControllerKey) as? TACustomTabBarController
        }
        set {
            objc_setAssociatedObject(self, &customViewControllerKey, newValue, .OBJC_ASSOCIATION_RETAIN_NONATOMIC)
        }
    }
}
