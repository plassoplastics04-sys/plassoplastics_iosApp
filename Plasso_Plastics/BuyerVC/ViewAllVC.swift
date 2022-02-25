//
//  ViewAllVC.swift
//  Plasso_Plastics
//
//  Created by Admin on 25/02/22.
//

import UIKit

class ViewAllVC: UIViewController {
    
    var DataArray = [BuyerRequestData]()

    @IBOutlet weak var AllCollectionView: UICollectionView!
    @IBOutlet weak var viewBack: UIView!
    override func viewDidLoad() {
        super.viewDidLoad()
        AllCollectionView.delegate = self
        AllCollectionView.dataSource = self
        // Do any additional setup after loading the view.
    }
    

    @IBAction func btnBack(_ sender: Any) {
        popup()
    }
    
}

extension ViewAllVC : UICollectionViewDelegate , UICollectionViewDataSource, UICollectionViewDelegateFlowLayout{
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return DataArray.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "ViewAllCell", for: indexPath) as? ViewAllCell else{
            fatalError("wrong")
            }
//        cell.lblColor.text = DataArray[indexPath.row].scrap_color
//        cell.lblQuantity.text = DataArray[indexPath.row].quantity
//        cell.lblType.text = DataArray[indexPath.row].scrap_type?.scrap_type_name
//        cell.imgView.kf.setImage(with: URL(string: "\(DataArray[indexPath.row].order_images?[0].image ?? "")"), placeholder: nil, options: nil)
//
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
       let size = (collectionView.frame.size.width - 20) / 2
       let height = (collectionView.frame.size.height)
       return CGSize(width: size, height: 226)
   }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumInteritemSpacingForSectionAt section: Int) -> CGFloat {
        return 10
    }
    
    
    
   func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {

//       let vc = (AppStoryboard.Main.instance.instantiateViewController(withIdentifier: "ItemDetailVc") as? ItemDetailVc)!
//       vc.index = DataArray[indexPath.row].id
//       vc.hidesBottomBarWhenPushed = true
//       UIApplication.topViewController()?.navigationController?.pushViewController(vc, animated: true)

   }
}





class ViewAllCell: UICollectionViewCell {
    @IBOutlet weak var viewBack: UIView!
    @IBOutlet weak var imgView: UIImageView!
    @IBOutlet weak var lblColor: UILabel!
    @IBOutlet weak var lblQuantity: UILabel!
    @IBOutlet weak var viewDateBAck: UIView!
    @IBOutlet weak var viewDate: UILabel!
    @IBOutlet weak var lblType: UILabel!
    override func awakeFromNib() {
        super.awakeFromNib()
        viewBack.clipsToBounds = true
        viewBack.layer.cornerRadius = 12
        viewBack.dropShadows()
        viewDateBAck.roundLowerBothCorner(cornerRadius: 12)
        viewDateBAck.dropShadow()
    }
    
}
