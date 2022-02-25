//
//  MaterialCell.swift
//  Plasso_Plastics
//
//  Created by Admin on 19/01/22.
//

import UIKit

class MaterialCell: UITableViewCell {

    @IBOutlet weak var materialCollCell: UICollectionView!
    @IBOutlet weak var viewMain: UIView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
         initSetup()
        viewMain.backgroundColor = UIColor.init(red: 0/255, green: 0/255, blue: 0/255, alpha: 0.06)

    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}

extension MaterialCell{
    func initSetup(){
        materialCollCell.delegate = self
        materialCollCell.dataSource = self
        materialCollCell.register(UINib(nibName: "MaterialCollectionCell", bundle: nil), forCellWithReuseIdentifier: "MaterialCollectionCell")
    }
    
}


extension MaterialCell: UICollectionViewDelegate{

}
extension MaterialCell: UICollectionViewDataSource{
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return 8
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "MaterialCollectionCell", for: indexPath as IndexPath) as? MaterialCollectionCell else {
            fatalError("not found")
        }
        //cell.imgView.image =  UIImage(named: "sellertImgUnselected")
        return cell
    }

}

extension MaterialCell: UICollectionViewDelegateFlowLayout{
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
       
            let widths = collectionView.bounds.width
            let heights = collectionView.bounds.height
            return CGSize(width: widths/2, height: 220)
        }
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumLineSpacingForSectionAt section: Int) -> CGFloat {
        return 0
    }
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumInteritemSpacingForSectionAt section: Int) -> CGFloat {
        return 0
    }
}
