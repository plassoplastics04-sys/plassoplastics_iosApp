//
//  UploadImageCell.swift
//  Plasso_Plastics
//
//  Created by Admin on 17/02/22.
//

import UIKit

class UploadImageCell: UITableViewCell {

    @IBOutlet weak var heightCollectionView: NSLayoutConstraint!
    @IBOutlet weak var viewBack: UIView!
    @IBOutlet weak var imgCollecetion: UICollectionView!
    
    var imgArray : [UIImage] = []
    {
        didSet{
            imgCollecetion.reloadData()
            height()
        }
    }
    override func awakeFromNib() {
        super.awakeFromNib()
        initSetup()
    
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
    }
    
}

extension UploadImageCell{
func initSetup(){
    viewBack.backgroundColor = UIColor.init(red: 0/255, green: 0/255, blue: 0/255, alpha: 0.06)
    imgCollecetion.delegate = self
    imgCollecetion.dataSource = self
    imgCollecetion.register(UINib(nibName: "ImageCell", bundle: nil), forCellWithReuseIdentifier: "ImageCell")
    imgCollecetion.register(UINib(nibName: "ImageViewCell", bundle: nil), forCellWithReuseIdentifier: "ImageViewCell")
}
    func height(){
        if imgArray.count == 0 || imgArray.count == 1{
            heightCollectionView.constant = 100
        }
        else if imgArray.count == 2 || imgArray.count == 3 {
        heightCollectionView.constant = 200
        } else{
            heightCollectionView.constant = 300
        }
    
    
}
}

extension UploadImageCell: UICollectionViewDelegate{
//    func numberOfSections(in collectionView: UICollectionView) -> Int {
//        return 2
//    }

}
extension UploadImageCell: UICollectionViewDataSource{
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
//        if section == 0{
//            return 1
//        }
//        else{
        return imgArray.count + 1
       // }
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        if indexPath.item == 0{
            guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "ImageCell", for: indexPath as IndexPath) as? ImageCell else {
                fatalError("not found")
            }

            return cell
        }
        else{
            guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "ImageViewCell", for: indexPath as IndexPath) as? ImageViewCell else {
                fatalError("not found")
            }
            cell.imgView.image = imgArray[indexPath.row - 1]
            return cell
        }
}
}

extension UploadImageCell: UICollectionViewDelegateFlowLayout{
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
       
            let widths = (collectionView.frame.size.width - 10) / 2
            let heights = collectionView.bounds.height
            return CGSize(width: widths , height: 100)
        }
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumLineSpacingForSectionAt section: Int) -> CGFloat {
        return 10
    }
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumInteritemSpacingForSectionAt section: Int) -> CGFloat {
        return 0
    }
}

