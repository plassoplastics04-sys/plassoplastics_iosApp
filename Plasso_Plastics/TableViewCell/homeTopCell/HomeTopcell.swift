//
//  HomeTopcell.swift
//  Plasso_Plastics
//
//  Created by Admin on 19/01/22.
//

import AVFoundation
import UIKit
import Kingfisher

class HomeTopcell: UITableViewCell {

    var delegate : images?
    var arrayBnaner = [Banner](){
    didSet{
        AdCollectionView.reloadData()
    }
    }
    @IBOutlet weak var AdCollectionView: UICollectionView!
    @IBOutlet weak var labelNamw: UILabel!
    @IBOutlet weak var lblHead: UILabel! 
    
    override func awakeFromNib() {
        super.awakeFromNib()
        initSetup()
        // Initialization code
    }

    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}

extension HomeTopcell{
    func initSetup(){
        AdCollectionView.delegate = self
        AdCollectionView.dataSource = self
        AdCollectionView.register(UINib(nibName: "AdCell", bundle: nil), forCellWithReuseIdentifier: "AdCell")
    }
}
//MARK: - extension CollectionViewDelegate
extension HomeTopcell: UICollectionViewDelegate{

}
//MARK: - extension CollectionViewDataSource
extension HomeTopcell: UICollectionViewDataSource{
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return arrayBnaner.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "AdCell", for: indexPath as IndexPath) as? AdCell else {
            fatalError("not found")
        }
        let tapGestureRecognizer = UITapGestureRecognizer(target: self, action: #selector(ImagesTapped(tapGestureRecognizer:)))
        tapGestureRecognizer.numberOfTapsRequired = 1
        cell.imgView?.isUserInteractionEnabled = true
        cell.imgView?.addGestureRecognizer(tapGestureRecognizer)
        cell.imgView.tag = indexPath.row
      
        if arrayBnaner[indexPath.row].file_type == 2{
            let new = arrayBnaner[indexPath.row].file?.replacingOccurrences(of: " ", with: "%20")
            let url = URL(string: new ?? "")
            if let thumbnailImage = getThumbnailImage(forUrl: url!) {
                   cell.imgView.image = thumbnailImage
                cell.playBtn.isHidden = false
               }
        }else if arrayBnaner[indexPath.row].file_type == 1{
        
            cell.imgView.kf.setImage(with: URL(string: "\(arrayBnaner[indexPath.row].file ?? "")"), placeholder: nil, options: nil)
            cell.playBtn.isHidden = true
        }
 
        return cell
    
    }
func getThumbnailImage(forUrl url: URL) -> UIImage? {
        let asset: AVAsset = AVAsset(url: url)
        let imageGenerator = AVAssetImageGenerator(asset: asset)

        do {
            let thumbnailImage = try imageGenerator.copyCGImage(at: CMTimeMake(value: 1, timescale: 60), actualTime: nil)
            return UIImage(cgImage: thumbnailImage)
        } catch let error {
            print(error)
        }

        return nil
    }
    @objc func ImagesTapped(tapGestureRecognizer: UITapGestureRecognizer)
    {
        let tappedImage = tapGestureRecognizer.view as! UIImageView
        delegate?.tapOnImage(index: tappedImage.tag)
        
    }
    
}
//MARK: - Protocol Delegate
protocol images {
    func tapOnImage(index:Int?)
}
//MARK: - extension CollectionViewDelegateFlowLayout
extension HomeTopcell: UICollectionViewDelegateFlowLayout{
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
       
            let widths = collectionView.bounds.width
            
            let heights = collectionView.bounds.height
            return CGSize(width: widths, height: heights)
        }
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumLineSpacingForSectionAt section: Int) -> CGFloat {
        return 0
    }
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumInteritemSpacingForSectionAt section: Int) -> CGFloat {
        return 0
    }
    
    
}
