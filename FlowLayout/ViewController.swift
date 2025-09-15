//
//  ViewController.swift
//  FlowLayout
//
//  Created by Kaustubh Gade on 15/09/25.
//

import UIKit

class ViewController: UIViewController {

    let images = ["rengoku", "tengen", "giyu", "gyomei", "zenitsu"]
    let collectionView: UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        layout.itemSize = CGSize(width: 100, height: 80)
        layout.scrollDirection = .horizontal
        let collection = UICollectionView(frame: .zero, collectionViewLayout: layout)
        collection.register(ImagesCollectionViewCell.self, forCellWithReuseIdentifier: ImagesCollectionViewCell.identifier)
        collection.translatesAutoresizingMaskIntoConstraints = false
        return collection
    }()

    let imageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFit
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.isHidden = true
        return imageView
    }()

    var selectedImageViewFrame: CGRect?

    override func viewDidLoad() {
        super.viewDidLoad()
        view.addSubview(collectionView)
        view.addSubview(imageView)
        collectionView.delegate = self
        collectionView.dataSource = self
        setupConstraints()
    }

    func setupConstraints() {
        let constraints: [NSLayoutConstraint] = [
            collectionView.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -40),
            collectionView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            collectionView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            collectionView.heightAnchor.constraint(equalToConstant: 80),
            
            imageView.topAnchor.constraint(equalTo: view.topAnchor, constant: 200),
            imageView.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -400),
            imageView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            imageView.trailingAnchor.constraint(equalTo: view.trailingAnchor)
        ]
        NSLayoutConstraint.activate(constraints)
    }

    func animateImageTransition(fromCell cell: UICollectionViewCell) {
        guard let selectedCell = cell as? ImagesCollectionViewCell,
              let image = selectedCell.imageView.image else { return }

        selectedImageViewFrame = cell.convert(cell.bounds, to: view)

        imageView.image = image
        imageView.frame = selectedImageViewFrame ?? CGRect.zero
        imageView.isHidden = false

        UIView.animate(withDuration: 0.5, animations: {
            self.imageView.frame = CGRect(x: 0, y: 100, width: self.view.bounds.width, height: 400)
        }) { _ in

        }
    }
}

extension ViewController: UICollectionViewDelegate, UICollectionViewDataSource {

    func numberOfSections(in collectionView: UICollectionView) -> Int {
        return 1
    }

    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return images.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: ImagesCollectionViewCell.identifier, for: indexPath) as? ImagesCollectionViewCell else {
            return UICollectionViewCell()
        }
        cell.configure(images[indexPath.row])
        return cell
    }

    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        collectionView.deselectItem(at: indexPath, animated: true)
        
        if let cell = collectionView.cellForItem(at: indexPath) {
            animateImageTransition(fromCell: cell)
        }
    }
}
