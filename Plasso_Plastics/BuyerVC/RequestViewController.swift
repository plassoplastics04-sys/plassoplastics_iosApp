//
//  RequestViewController.swift
//  Plasso_Plastics
//
//  Created by Admin on 27/01/22.
//

import UIKit
import IBAnimatable

class RequestViewController: UIViewController {

    @IBOutlet weak var heightTf: NSLayoutConstraint!
    @IBOutlet weak var heightviewWashStatus: NSLayoutConstraint!
    @IBOutlet weak var ViewDashed: UIView!
    @IBOutlet weak var imgCollectionview: UICollectionView!
    @IBOutlet weak var btnAddImage: UIButton!
    
    @IBOutlet weak var tfWashStatus: AnimatableTextField!
    
    @IBOutlet weak var TFSelectWash: AnimatableTextField!
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        initSetup()
        heightTf.constant = 0
        heightviewWashStatus.constant = 50
        TFSelectWash.isHidden = true
        // Do any additional setup after loading the view.
    }
    

   

}

extension RequestViewController {
    func initSetup(){
        imgCollectionview.delegate = self
        imgCollectionview.dataSource = self
        ViewDashed.addDashedBorder(remove: false)
        
    }
}
extension RequestViewController: UICollectionViewDelegate{

}
extension RequestViewController: UICollectionViewDataSource{
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return 0
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "ImageCollectionCell", for: indexPath as IndexPath) as? ImageCollectionCell else {
            fatalError("not found")
        }
        //cell.imgView.image =  UIImage(named: "sellertImgUnselected")
        return cell
    }

}

extension RequestViewController: UICollectionViewDelegateFlowLayout{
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








class ImageCollCell: UICollectionViewCell{
    
    
    @IBOutlet weak var imgView: UIImageView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }
}
