//
//  ScrapImagesCell.swift
//  Plasso_Plastics
//
//  Created by Admin on 17/01/22.
//

import UIKit

class ScrapImagesCell: UITableViewCell {
    
    
    
    //var images : [OrderImage]?
//MARK: - Outlet's
    @IBOutlet weak var viewMain: UIView!
    @IBOutlet weak var viewBack: UIView!
    @IBOutlet weak var HeightCollectionView: NSLayoutConstraint!
    @IBOutlet weak var imageCollectionCell: UICollectionView!
    
    var details : [OrderImage]?
    {
        didSet{
            imageCollectionCell.reloadData()
            height()
        }
    }
    var delegate : ImageShow!
    override func awakeFromNib() {
        super.awakeFromNib()
        initSetup()
        //viewBack.dropShadow()
        viewBack.layer.cornerRadius = 12
        viewMain.backgroundColor = UIColor.init(red: 0/255, green: 0/255, blue: 0/255, alpha: 0.06)

    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
        // Configure the view for the selected state
    }
    
    
}
extension ScrapImagesCell{
    func initSetup(){
        imageCollectionCell.delegate = self
        imageCollectionCell.dataSource = self
        imageCollectionCell.register(UINib(nibName: "ScrapImageCell", bundle: nil), forCellWithReuseIdentifier: "ScrapImageCell")
    }
    func height(){
    if details?.count ?? 0 <= 2{
        HeightCollectionView.constant = 80
    }
    else if details?.count == 4 {
        HeightCollectionView.constant = 160
    }
    else if details?.count ?? 0 > 4{
        HeightCollectionView.constant = 240
    }
}
}
extension ScrapImagesCell: UICollectionViewDelegate {
    
}

//MARK: - Collection View Data source
extension ScrapImagesCell: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return details?.count ?? 0
    }
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
            guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "ScrapImageCell", for: indexPath as IndexPath) as? ScrapImageCell else {
                fatalError("not found")
            }
        let tapGestureRecognizer = UITapGestureRecognizer(target: self, action: #selector(imageTapped(tapGestureRecognizer:)))
        tapGestureRecognizer.numberOfTapsRequired = 1
        cell.imgView?.isUserInteractionEnabled = true
        cell.imgView?.addGestureRecognizer(tapGestureRecognizer)
        cell.imgView.tag = indexPath.row
        cell.imgView.layer.cornerRadius = 12
        cell.imgView.kf.setImage(with: URL(string: "\(details?[indexPath.row].image ?? "")"), placeholder: nil, options: nil)
            return cell
        }
    }
//MARK: - Collection View Delegate Flow Layout
extension ScrapImagesCell: UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
            let heights = collectionView.bounds.height
            let width = collectionView.bounds.width
        return CGSize(width: width/2, height: heights)
    }
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumLineSpacingForSectionAt section: Int) -> CGFloat {
        return 10
    }
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumInteritemSpacingForSectionAt section: Int) -> CGFloat {
        return 0
    }
    
    
    @objc func imageTapped(tapGestureRecognizer: UITapGestureRecognizer)
    {
        let tappedImage = tapGestureRecognizer.view as! UIImageView
        delegate.tapOnImage(index: tappedImage.tag)
        
    }
    
}

protocol ImageShow {
    func tapOnImage(index:Int?)
}
