//
//  ImagesCollectionViewCell.swift
//  FlowLayout
//
//  Created by Kaustubh Gade on 15/09/25.
//

import UIKit

class ImagesCollectionViewCell: UICollectionViewCell {

    static let identifier = "collectionViewCell"
    public var imageName: String?

    let imageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true
        return imageView
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        self.backgroundColor = .systemPink
        contentView.addSubview(imageView)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        imageView.frame = contentView.bounds
    }

    public func configure(_ image: String) {
        imageName = image
        imageView.image = UIImage(named: image)
    }
}
