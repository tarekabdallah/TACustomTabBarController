//
//  TACustomCollectionViewCell.swift
//  CustomTabBarController
//
//  Created by Apple on 5/19/17.
//  Copyright © 2017 Tarek. All rights reserved.
//

import UIKit

/**
 Text position relative to the icon image.

 - aboveImage
 - belowImage
 - toTheLeftOfImage
 - toTheRightOfImage
 */
@objc public enum ItemTextPosition: Int {
    case aboveImage = 0, belowImage = 1, toTheLeftOfImage = 2, toTheRightOfImage = 3
}

public class TACustomCollectionViewCell: UICollectionViewCell {

    internal var titleTextPosition: ItemTextPosition = .belowImage
    internal let titleImageView = UIImageView()
    internal let titleLabel = UILabel()
    internal var inactiveImage: UIImage?
    internal var selectedImage: UIImage?
    internal var selectedColor: UIColor?
    internal var inactiveColor: UIColor?

    /// Tracks whether subviews have been set up to prevent duplicate additions.
    private var didSetupSubviews = false

    override public var isSelected: Bool {
        didSet {
            titleImageView.image = isSelected ? (selectedImage ?? inactiveImage) : inactiveImage
            titleLabel.textColor = isSelected ? selectedColor : inactiveColor
        }
    }

    override public init(frame: CGRect) {
        super.init(frame: frame)
        setupSubviews()
    }

    required public init?(coder: NSCoder) {
        super.init(coder: coder)
        setupSubviews()
    }

    override public func prepareForReuse() {
        super.prepareForReuse()
        titleLabel.text = nil
        titleImageView.image = nil
        inactiveImage = nil
        selectedImage = nil
    }

    override public func layoutSubviews() {
        super.layoutSubviews()
        // Refresh selection state after a layout pass.
        isSelected = isSelected
        if !isSelected {
            titleLabel.backgroundColor = backgroundColor
            titleLabel.textColor = inactiveColor
        }
    }

    // MARK: - Subview Setup (called once)

    private func setupSubviews() {
        setupImageView()
        setupTextPosition()
    }

    private func setupImageView() {
        contentView.addSubview(titleImageView)
        titleImageView.clipsToBounds = true
        titleImageView.contentMode = .scaleAspectFit
        titleImageView.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            titleImageView.widthAnchor.constraint(equalToConstant: 25),
            titleImageView.heightAnchor.constraint(equalTo: titleImageView.widthAnchor)
        ])
    }

    private func setupTextPosition() {
        contentView.addSubview(titleLabel)
        titleLabel.translatesAutoresizingMaskIntoConstraints = false

        if titleImageView.image == nil {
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
