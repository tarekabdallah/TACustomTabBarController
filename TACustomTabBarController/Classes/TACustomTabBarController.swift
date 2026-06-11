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
    /// Set the item text font at index.
    @objc optional func setItemTextFont(tabBar: TACustomTabBarController, atIndex itemIndex: Int) -> UIFont
    /// Set the color of the separator. Default: white
    @objc optional func seperatorColor(tabBar: TACustomTabBarController) -> UIColor
    /// Set the tabBar height. Default: 49
    @objc optional func tabBarHeight(tabBar: TACustomTabBarController) -> CGFloat
    /// Set containerView background image to view animations.
    @objc optional func containerViewBackgoundImage(tabBar: TACustomTabBarController) -> UIImage
    /// Set containerView background color to view animations.
    @objc optional func containerViewBackgoundColor(tabBar: TACustomTabBarController) -> UIColor
    /// Set animation used while switching view controllers. Default: .none
    @objc optional func animationType(tabBar: TACustomTabBarController) -> AnimationType
}

/**
 Animation used while changing from one view controller to another.

 - none:              No animation.
 - scaleTransform:    Scales down the presenting view and scales up the presented view from the same frame.
 - scaleDown:         Scales down the presenting view and zooms out to reveal the presented view.
 - scaleUp:           Scales down the presenting view and zooms in to preview the presented view.
 - scaleOutAndScroll: Scales down the presenting view and scrolls it off-screen.
 */
@objc public enum AnimationType: Int {
    case none = 0, scaleTransform = 1, scaleDown = 2, scaleUp = 3, scaleOutAndScroll = 4
}

/**
 `TACustomTabBarController` can be used instead of the default `UITabBarController`. It provides additional
 customisation: text position relative to the icon, per-item background colour, text colour, separator
 colour, tab bar height, and animated transitions between view controllers.

 It also supports an optional *starting* view controller that sits outside the tab bar items and can be
 jumped back to at any time.
 */
open class TACustomTabBarController: UIViewController {

    // MARK: - Public read-only properties

    /// Container view where all child view controllers are displayed.
    public internal(set) var containerView = UIView(frame: .zero)
    /// Array of view controllers managed by the tab bar.
    public internal(set) var viewControllers: [UIViewController]!
    /// The starting view controller (not part of the tab bar items).
    public internal(set) var startingViewController: UIViewController!
    /// Index path of the currently selected tab bar item.
    /// `nil` when the starting view controller is being shown.
    public internal(set) var selectedIndexPath: IndexPath?
    /// The underlying tab bar collection view.
    public internal(set) var tabBar: UICollectionView!
    /// The animation applied when switching between view controllers.
    public internal(set) var preferredAnimation: AnimationType = .none

    // MARK: - Public properties

    /// The delegate for customising appearance and behaviour.
    public weak var delegate: TACustomTabBarControllerDelegate?
    /// Height of the tab bar. Defaults to 49.
    public var tabBarHeight: CGFloat = 49

    // MARK: - Lifecycle

    override open func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        view.insertSubview(containerView, at: 0)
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
            if let indexPath = selectedIndexPath {
                tabBar.delegate?.collectionView?(tabBar, didSelectItemAt: indexPath)
                tabBar.selectItem(at: indexPath, animated: true, scrollPosition: .top)
            }
            startingViewController = viewControllers.first
        }
    }

    // MARK: - Private setup

    private func addChildViewControllers() {
        for viewController in viewControllers {
            addChild(viewController)
            viewController.view.frame = containerView.bounds
            viewController.CustomTabController = self
        }
    }

    private func setTabBar() {
        let flowLayout = UICollectionViewFlowLayout()
        flowLayout.minimumInteritemSpacing = 1
        flowLayout.minimumLineSpacing = 1
        flowLayout.sectionInset = .zero
        flowLayout.scrollDirection = .horizontal

        let size = CGSize(width: UIScreen.main.bounds.width, height: tabBarHeight)
        tabBar = UICollectionView(frame: CGRect(origin: .zero, size: size), collectionViewLayout: flowLayout)
        tabBar.backgroundColor = .white
        giveTabBarEffect(view: tabBar)
        view.addSubview(tabBar)
        tabBar.backgroundColor = delegate?.seperatorColor?(tabBar: self) ?? .white
    }

    private func setTabBarConstraints() {
        tabBar.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            tabBar.heightAnchor.constraint(equalToConstant: tabBarHeight),
            tabBar.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            tabBar.leftAnchor.constraint(equalTo: view.leftAnchor),
            tabBar.rightAnchor.constraint(equalTo: view.rightAnchor)
        ])
        tabBar.delegate = self
        tabBar.dataSource = self
    }

    private func setContainerView() {
        containerView.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            containerView.topAnchor.constraint(equalTo: view.topAnchor),
            containerView.leftAnchor.constraint(equalTo: view.leftAnchor),
            containerView.rightAnchor.constraint(equalTo: view.rightAnchor),
            containerView.bottomAnchor.constraint(equalTo: tabBar.topAnchor)
        ])
        containerView.backgroundColor = delegate?.containerViewBackgoundColor?(tabBar: self) ?? .black
        if let image = delegate?.containerViewBackgoundImage?(tabBar: self) {
            let backgroundImage = UIImageView(frame: UIScreen.main.bounds)
            backgroundImage.image = image
            backgroundImage.contentMode = .scaleAspectFill
            containerView.backgroundColor = .clear
            view.insertSubview(backgroundImage, at: 0)
        }
    }

    private func giveTabBarEffect(view: UIView) {
        view.clipsToBounds = false
        view.layer.shadowOffset = CGSize(width: 0, height: -1.0 / UIScreen.main.scale)
        view.layer.shadowRadius = 0
        view.layer.shadowColor = UIColor.black.cgColor
        view.layer.shadowOpacity = 0.4
    }

    // MARK: - Public API

    /**
     Sets the view controllers to be shown in the tab bar.
     - parameter viewControllers: The list of view controllers.
     */
    public func setViewControllers(viewControllers: [UIViewController]) {
        self.viewControllers = viewControllers
    }

    /**
     Sets a starting view controller that is displayed first but is not part of the tab bar items.
     - parameter viewController: The view controller to display at launch.
     */
    public func setStartingViewController(viewController: UIViewController) {
        startingViewController = viewController
        addChild(viewController)
        viewController.view.frame = containerView.bounds
        viewController.CustomTabController = self
        containerView.addSubview(viewController.view)
    }

    /**
     Navigates back to the starting view controller and deselects any tab bar item.
     */
    public func jumpToStartingViewController() {
        if let currentIndexPath = selectedIndexPath {
            tabBar.deselectItem(at: currentIndexPath, animated: true)
            selectedIndexPath = nil
        }
        for (index, viewController) in viewControllers.enumerated() {
            if viewController === startingViewController {
                tabBar.selectItem(at: IndexPath(item: index, section: 0), animated: true, scrollPosition: .top)
                return
            }
        }
        if selectedIndexPath == nil {
            startingViewController.view.frame = containerView.bounds
            containerView.addSubview(startingViewController.view)
        }
    }

    /**
     Selects the tab bar item at the given index.
     - parameter index: Zero-based index of the view controller to select.
     */
    public func selectItem(atIndex index: Int) {
        guard index >= 0, index < viewControllers.count else {
            assertionFailure("[TACustomTabBarController] selectItem(atIndex:) — index \(index) is out of range (0..<\(viewControllers.count)).")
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
        let defaultBackground: UIColor
        if #available(iOS 13.0, *) {
            defaultBackground = .systemGroupedBackground
        } else {
            defaultBackground = UIColor.groupTableViewBackground
        }
        cell.backgroundColor = delegate?.setItemBackgroundColor?(tabBar: self, atIndex: indexPath.item) ?? defaultBackground
        cell.inactiveColor = delegate?.setItemTextColor?(tabBar: self, atIndex: indexPath.item) ?? .gray
        cell.selectedColor = delegate?.setSelectedItemColor?(tabBar: self, atIndex: indexPath.item) ?? .blue
        cell.titleTextPosition = delegate?.setTextPositionWithRespectToImage?(tabBar: self, atIndex: indexPath.item) ?? .belowImage
        if let textFont = delegate?.setItemTextFont?(tabBar: self, atIndex: indexPath.item) {
            cell.titleLabel.font = textFont
        } else {
            cell.titleLabel.font = cell.titleLabel.font.withSize(12)
        }
        if let viewTabBarItem = viewControllers[indexPath.item].tabBarItem {
            cell.titleLabel.text = viewTabBarItem.title
            cell.titleImageView.image = viewTabBarItem.image
            cell.inactiveImage = viewTabBarItem.image
            cell.selectedImage = viewTabBarItem.selectedImage
        }
        return cell
    }

    public func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let columnCount = min(viewControllers.count, 5)
        let width = (UIScreen.main.bounds.width / CGFloat(columnCount)) - 1
        return CGSize(width: width, height: collectionView.frame.height)
    }

    public func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        if selectedIndexPath == nil {
            startingViewController.view.removeFromSuperview()
        }
        let viewController = viewControllers[indexPath.item]
        containerView.addSubview(viewController.view)
        viewController.view.frame = containerView.bounds
        viewController.didMove(toParent: self)

        guard let previousIndexPath = selectedIndexPath, previousIndexPath != indexPath else {
            selectedIndexPath = indexPath
            return
        }

        let selectedCell = collectionView.cellForItem(at: indexPath)
        let previousVC = viewControllers[previousIndexPath.item]

        switch preferredAnimation {
        case .scaleDown:
            TACustomTabBarAnimations.scaleDown(presentingViewController: previousVC, presentedViewController: viewController, inTabBar: self, selectedCell: selectedCell)
        case .scaleUp:
            TACustomTabBarAnimations.scaleUp(presentingViewController: previousVC, presentedViewController: viewController, inTabBar: self, selectedCell: selectedCell)
        case .scaleTransform:
            TACustomTabBarAnimations.scaleTransform(presentingViewController: previousVC, presentedViewController: viewController, inTabBar: self, selectedCell: selectedCell)
        case .scaleOutAndScroll:
            if indexPath.row > previousIndexPath.row {
                TACustomTabBarAnimations.scaleOutAndScrollRight(presentingViewController: previousVC, presentedViewController: viewController, inTabBar: self, selectedCell: selectedCell)
            } else {
                TACustomTabBarAnimations.scaleOutAndScrollLeft(presentingViewController: previousVC, presentedViewController: viewController, inTabBar: self, selectedCell: selectedCell)
            }
        default:
            break
        }
        selectedIndexPath = indexPath
    }

    public func collectionView(_ collectionView: UICollectionView, didDeselectItemAt indexPath: IndexPath) {}

    public func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, insetForSectionAt section: Int) -> UIEdgeInsets {
        return .zero
    }
}

// MARK: - UIViewController extension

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
