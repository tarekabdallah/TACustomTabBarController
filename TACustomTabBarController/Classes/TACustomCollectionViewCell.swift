//
//  TACustomCollectionViewCell.swift
//  CustomTabBarController
//
//  Created by Apple on 5/19/17.
//  Copyright © 2017 Tarek. All rights reserved.
//

import UIKit

/**
 Text position with respect to the image.

 - aboveImage
 - belowImage
 - toTheLeftOfImage
 - toTheRightOfImage
 */
@objc public enum ItemTextPosition: Int {
    case aboveImage = 0, belowImage = 1, toTheLeftOfImage = 2, toTheRightOfImage = 3
}

public class TACustomCollectionViewCell: UICollectionViewCell {

    // MARK: - Internal properties

    internal var titleTextPosition: ItemTextPosition = .belowImage
    internal let titleImageView = UIImageView()
    internal let titleLabel = UILabel()
    internal var inactiveImage: UIImage?
    internal var selectedImage: UIImage?
    internal var selectedColor: UIColor?
    internal var inactiveColor: UIColor?

    // MARK: - Private state

    private var didSetupLayout = false

    // MARK: - Selection

    override public var isSelected: Bool {
        didSet {
            titleImageView.image = isSelected ? (selectedImage ?? inactiveImage) : inactiveImage
            titleLabel.textColor = isSelected ? selectedColor : inactiveColor
        }
    }

    // MARK: - Init

    override public init(frame: CGRect) {
        super.init(frame: frame)
        setupViews()
    }

    required public init?(coder: NSCoder) {
        super.init(coder: coder)
        setupViews()
    }

    // MARK: - Layout

    override public func layoutSubviews() {
        super.layoutSubviews()
        // Re-apply selection state so colours/images update after a cell reconfigure.
        isSelected = isSelected
        if !isSelected {
            titleLabel.backgroundColor = backgroundColor
            titleLabel.textColor = inactiveColor
        }
    }

    // MARK: - Private setup

    /// Adds subviews and installs constraints **once**.
    private func setupViews() {
        // Image view
        titleImageView.clipsToBounds = true
        titleImageView.contentMode = .scaleAspectFit
        titleImageView.translatesAutoresizingMaskIntoConstraints = false
        contentView.addSubview(titleImageView)

        NSLayoutConstraint.activate([
            titleImageView.widthAnchor.constraint(equalToConstant: 25),
            titleImageView.heightAnchor.constraint(equalTo: titleImageView.widthAnchor)
        ])

        // Label
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        contentView.addSubview(titleLabel)

        applyTextPosition()
    }

    /// Installs position-specific constraints. Should only be called after `titleTextPosition` is set.
    internal func applyTextPosition() {
        // Remove previously installed positional constraints before re-applying
        // (image size constraints are permanent and stay).
        contentView.constraints.forEach { constraint in
            let involves = [titleImageView, titleLabel].contains { view in
                constraint.firstItem as? UIView == view || constraint.secondItem as? UIView == view
            }
            if involves {
                // Only remove constraints that are not the width/height ones we set in setupViews
                if constraint.firstAttribute != .width && constraint.firstAttribute != .height {
                    constraint.isActive = false
                }
            }
        }

        guard titleImageView.image != nil else {
            NSLayoutConstraint.activate([
                titleLabel.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),
                titleLabel.centerXAnchor.constraint(equalTo: contentView.centerXAnchor)
            ])
            return
        }

        switch titleTextPosition {
        case .toTheRightOfImage:
            NSLayoutConstraint.activate([
                titleImageView.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),
                titleLabel.centerYAnchor.constraint(equalTo: titleImageView.centerYAnchor),
                titleLabel.centerXAnchor.constraint(equalTo: contentView.centerXAnchor, constant: 17),
                titleImageView.rightAnchor.constraint(equalTo: titleLabel.leftAnchor, constant: -4)
            ])
        case .toTheLeftOfImage:
            NSLayoutConstraint.activate([
                titleImageView.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),
                titleLabel.centerYAnchor.constraint(equalTo: titleImageView.centerYAnchor),
                titleLabel.centerXAnchor.constraint(equalTo: contentView.centerXAnchor, constant: -17),
                titleImageView.leftAnchor.constraint(equalTo: titleLabel.rightAnchor, constant: -4)
            ])
        case .aboveImage:
            NSLayoutConstraint.activate([
                titleImageView.centerYAnchor.constraint(equalTo: contentView.centerYAnchor, constant: 4),
                titleImageView.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
                titleLabel.centerXAnchor.constraint(equalTo: titleImageView.centerXAnchor),
                titleLabel.bottomAnchor.constraint(equalTo: titleImageView.topAnchor)
            ])
        case .belowImage:
            NSLayoutConstraint.activate([
                titleImageView.centerYAnchor.constraint(equalTo: contentView.centerYAnchor, constant: -4),
                titleImageView.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
                titleLabel.centerXAnchor.constraint(equalTo: titleImageView.centerXAnchor),
                titleLabel.topAnchor.constraint(equalTo: titleImageView.bottomAnchor, constant: 2)
            ])
        }
    }
}
