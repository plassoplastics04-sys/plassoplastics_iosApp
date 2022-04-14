//
//  RequiredMaterialVc.swift
//  Plasso_Plastics
//
//  Created by Admin on 08/02/22.
//

import UIKit

class RequiredMaterialVc: UIViewController {

//MARK: - Outlet's
    @IBOutlet weak var materialCollectionView: UICollectionView!
    
//MARK: - Property's
    var DataArray = [BuyerRequestData]()
    var pageCount = 1
    var isLoadingList : Bool = false
    var testData : ViewAll?
    
 //MARK: - View LIfe Cycle
    override func viewDidLoad() {
        super.viewDidLoad()
        initSetup()
        hitApi()
        materialCollectionView.backgroundColor =  UIColor.init(red: 0/255, green: 0/255, blue: 0/255, alpha: 0.06)
        // Do any additional setup after loading the view.
    }
    
//MARK: - Action's
    @IBAction func btnBack(_ sender: Any) {
        popup()
    }
    
}

//MARK: - Extension Setup
extension RequiredMaterialVc{
    func initSetup(){
        materialCollectionView.delegate = self
        materialCollectionView.dataSource = self
    }
}

//MARK: - Extension  Collection View
extension RequiredMaterialVc : UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout{
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return DataArray.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "RequiredMaterialCell", for: indexPath) as? RequiredMaterialCell else{
            fatalError("wrong")
            }
        cell.lblColor.text = DataArray[indexPath.row].details?.scrap_color
        cell.lblQuantity.text = String(DataArray[indexPath.row].quantity ?? "")
        cell.lbltype.text = DataArray[indexPath.row].details?.scrap_type?.scrap_type_name
        if (DataArray[indexPath.row].request_images?.count) != 0{
        cell.imgMain.kf.setImage(with: URL(string: "\(DataArray[indexPath.row].request_images?[0].image ?? "")"), placeholder: nil, options: nil)
        }
        else{
            cell.imgMain.image = UIImage(named: "Mask Group 20")
        }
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
       let vc = (AppStoryboard.Main.instance.instantiateViewController(withIdentifier: "ItemDetailVc") as? ItemDetailVc)!
       vc.index = DataArray[indexPath.row].id
       vc.hidesBottomBarWhenPushed = true
       UIApplication.topViewController()?.navigationController?.pushViewController(vc, animated: true)

   }
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        let offset = scrollView.contentOffset.y
        let contenHeight = scrollView.contentSize.height
        if offset > contenHeight - scrollView.frame.height && testData?.total ?? 0 > DataArray.count{
            if !self.isLoadingList{
            self.isLoadingList = true
                self.pageCount = self.pageCount + 1
                self.hitApi()
        }
}

}
}

//MARK: - Extension APi
extension RequiredMaterialVc{
    func hitApi(){
        HomeViewModel.shared.ViellAllSeller(Page: pageCount){
             [unowned self] data in
            print(data)
            switch data{
            case .success(let data , let code):
                testData = data
                
                if let count = data?.data?.count , count > 0{
                    for i in 0...count - 1{
                    self.DataArray.append((data?.data?[i])!)
                    }
                }
                isLoadingList = false
                materialCollectionView.reloadData()
                break
            case .failure(_):
                break
            }
        }
        }
    }
    
    
    
    
    
    













//MARK: Collection View Cell
class RequiredMaterialCell: UICollectionViewCell {
    
    @IBOutlet weak var viewBack: UIView!
    @IBOutlet weak var lblColor: UILabel!
    @IBOutlet weak var lbltype: UILabel!
    @IBOutlet weak var imgMain: UIImageView!
    @IBOutlet weak var lblQuantity: UILabel!
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
        viewBack.clipsToBounds = true
        viewBack.layer.cornerRadius = 12
        viewBack.dropShadows()
     
        // Initialization code
    }

}
