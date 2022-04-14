//
//  ViewAllVC.swift
//  Plasso_Plastics
//
//  Created by Admin on 25/02/22.
//

import UIKit

class ViewAllVC: UIViewController {
    
  

    @IBOutlet weak var AllCollectionView: UICollectionView!
    @IBOutlet weak var viewBack: UIView!
    
    var DataArray = [BuyerRequestData]()
    var testData : ViewAll?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        hitapi()
        AllCollectionView.delegate = self
        AllCollectionView.dataSource = self
        AllCollectionView.backgroundColor =  UIColor.init(red: 0/255, green: 0/255, blue: 0/255, alpha: 0.06)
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
        cell.lblColor.text = DataArray[indexPath.row].details?.scrap_color
        cell.lblQuantity.text = String(DataArray[indexPath.row].quantity ?? "")
        cell.lblType.text = DataArray[indexPath.row].details? .scrap_type?.scrap_type_name
        cell.viewDate.text = "\("valid till") \(DataArray[indexPath.row].validity ?? "")"
        if (DataArray[indexPath.row].request_images?.count) != 0{
        cell.imgView.kf.setImage(with: URL(string: "\(DataArray[indexPath.row].request_images?[0].image ?? "")"), placeholder: nil, options: nil)
        }
        else{
       
        }
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
       let size = (collectionView.frame.size.width - 20) / 2
       let height = (collectionView.frame.size.height)
       return CGSize(width: size, height: 250)
   }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumInteritemSpacingForSectionAt section: Int) -> CGFloat {
        return 20
    }
    
    
    
   func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {

       let vc = self.storyboard?.instantiateViewController(withIdentifier: "ItemDetailViewController") as! ItemDetailViewController
       vc.index = DataArray[indexPath.row].id
       UIApplication.topViewController()?.navigationController?.pushViewController(vc, animated: true)

   }
}


extension ViewAllVC{
    
    func hitapi(){
        HomeViewModel.shared.ViewAllBuyer(page: 1){
            [unowned self] data in
            switch data{
            case .success(let data , _):
                testData = data
                
                if let count = data?.data?.count , count > 0{
                    for i in 0...count - 1{
                    self.DataArray.append((data?.data?[i])!)
                    }
                }
              //  isLoadingList = false
                AllCollectionView.reloadData()
                break
            case .failure(_):
                break
            }
        }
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
