//
//  ItemDetailViewController.swift
//  Plasso_Plastics
//
//  Created by Admin on 27/01/22.
//

import UIKit
import DBAttachmentPickerController
import BSImagePicker
import SKPhotoBrowser

class ItemDetailViewController: UIViewController {
    
//MARK: - Property's
    var request: ItemDetailBuyer?
    var index : Int?
    var Address : String?
    var details:[UIImage] = []
    var SelectedAssets = [PHAsset]()
    var washType = 2
    var WashType : String?
    var Quantity : String?
    var price: String?
    var showImage = [SKPhoto]()
    var callMain:(()->())?
    
//MARK: - Outlet's
    @IBOutlet weak var viewTopBack: UIView!
    @IBOutlet weak var tbleView: UITableView!
    
    
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        initSetup()
        hitApi()
        LocationManager.shared.startUpdating()
        
        // Do any additional setup after loading the view.
    }
    
//MARK: - Action's
    @IBAction func btnBack(_ sender: Any) {
        popup()
    }
    
    @IBAction func btnRequestNow(_ sender: Any) {
        self.callMain?()
  
    }
    
}

//MARK: - Extension Setup
extension ItemDetailViewController{
    func initSetup(){
        viewTopBack.dropShadow()
        
        tbleView.delegate = self
        tbleView.dataSource = self
        tbleView.backgroundColor = UIColor.init(red: 0/255, green: 0/255, blue: 0/255, alpha: 0.06)
        tbleView.register(UINib(nibName: "itemdetailCell", bundle: nil),forCellReuseIdentifier: "itemdetailCell")
        tbleView.register(UINib(nibName: "ScrapImagesCell", bundle: nil),forCellReuseIdentifier: "ScrapImagesCell")
        tbleView.register(UINib(nibName: "QuantityCell", bundle: nil),forCellReuseIdentifier: "QuantityCell")
    }
}
//MARK: - Extension TableViewDelegate
extension ItemDetailViewController : UITableViewDelegate{
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
}
//MARK: - Extension TableViewDataSource
extension ItemDetailViewController : UITableViewDataSource{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 3
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        if indexPath.row == 0
        {
            guard let cell = tableView.dequeueReusableCell(withIdentifier: "itemdetailCell", for: indexPath) as? itemdetailCell else {
                fatalError("wrong")
            }
            cell.StackFinalPrice.isHidden = true
            cell.StackYourPrice.isHidden = true
            cell.lblType.text = request?.details?.scrap_type?.scrap_type_name
            cell.lblColor.text = request?.details?.scrap_color
            cell.lblApplication.text = request?.details?.application
            cell.lblScrapForm.text = request?.details?.scrap_form?.scrap_form_name
            cell.lblQuantity.text = "\(request?.quantity ?? "") \(request?.quantity_unit?.unit_name ?? "")"
            
            if request?.validity == nil  {
                cell.StatckValidity.isHidden = true
            }else{
                cell.StatckValidity.isHidden = false
                cell.lblVality.text = request?.validity
            }
           
            cell.lblSupply.text = request?.details?.supply_type
            cell.lblWash.text = WashType
            if washType == 1{
                cell.lblShort.text = "Moisture"
                cell.lblShortage.text = "\(request?.details?.moisture ?? "") \("₹")"
            }
            else if washType == 0{

                cell.lblShortage.text = request?.details?.shortage
            }
            else{
                print("")
            }
            cell.lblExp.text = "Our Price"
            cell.lblExpectedPrice.text = "\("₹") \(request?.final_price_buyer ?? "")"
            cell.StackFinalPrice.isHidden = true
            cell.StackYourPrice.isHidden = true
            return cell
        }
        else if indexPath.row == 1
        {
            guard let cell = tableView.dequeueReusableCell(withIdentifier: "ScrapImagesCell", for: indexPath) as? ScrapImagesCell else {
                fatalError("wrong")
               
            }
            cell.details = request?.request_images
            cell.delegate = self
            cell.imageCollectionCell.reloadData()
            return cell
        }
        else{
            guard let cell = tableView.dequeueReusableCell(withIdentifier: "QuantityCell", for: indexPath) as? QuantityCell else {
                fatalError("wrong")
            }
            self.callMain = {
//                print("checking")
                if self.validation(price: cell.lblPrice.text , Quantity: cell.lblQuantity.text, locationText: cell.tfLocation.text){
                    self.ApiHit()
                }
                
            }
            cell.quantiyLbl.text = request?.quantity_unit?.unit_name
           cell.locationBtn.addTarget(self, action: #selector(AddLocation), for: .touchUpInside)
            cell.tfLocation.text = Address
            return cell
        }
    }
    
    @objc func AddLocation(){
        if CLLocationManager.locationServicesEnabled() {
        
        switch CLLocationManager.authorizationStatus() {
            
        case .notDetermined, .restricted, .denied:
            createAlert(title: "Plasso", message: "Please Provide Location Permisson")
            break
        case .authorizedAlways, .authorizedWhenInUse:
        let vc = self.storyboard?.instantiateViewController(withIdentifier: "MapVC") as! MapVC
        vc.delegate = self
        self.navigationController?.pushViewController(vc, animated: true)
            break
        }
    } else {
        createAlert(title: "Plasso", message: "Please enable your Location")
    }
        }
}

//MARK: - Extension Api
extension ItemDetailViewController{
    func hitApi(){
        HomeViewModel.shared.BuyerItemDetail(orderDetail: index){ [unowned self]
            data  in
        print(data)
        switch data{
        case .success(let data , let code):
           request = data
            washType = request?.details?.wash_type ?? 0
            if washType == 1{
                WashType = "Washed"
            }
            else
            {
                WashType = "UnWashed"
            }
            tbleView.reloadData()
            break
        case .failure(_):
            break
        }
        
    }
    }
    func ApiHit(){
    HomeViewModel.shared.RequestnowBuyer(orderid: String(index ?? 0)){
        [unowned self] data in
        
        
        switch data{
            
            case .success(let data , let code):
        if code == 200{
        let alertView = UIAlertController(title: "Plasso", message:"Request Sent Successfully", preferredStyle: .alert)
        let action = UIAlertAction(title: "OK", style: .cancel, handler: { (alert) in
            self.popup()
      
        })
        alertView.addAction(action)
        self.present(alertView, animated: true, completion: nil)
        }
        else if code == 400 {
            let alertView = UIAlertController(title: "Plasso", message: "We have received youyr Request for this item. You may make another.", preferredStyle: .alert)
            let action = UIAlertAction(title: "OK", style: .cancel, handler: { (alert) in
                self.popup()
          
            })
            alertView.addAction(action)
            self.present(alertView, animated: true, completion: nil)
        }
            break
        case .failure(_):
            break
    }
}
}
    func validation(price:String?,Quantity:String?,locationText:String?) -> Bool{
        guard let priceText = price, !priceText.isBlank else{
            createAlert(title: "Plasso", message: "Please Enter price")
            return false
        }
        guard let QuantityText = Quantity, !QuantityText.isBlank else{
            createAlert(title: "Plasso", message: "Please Enter Quantity")
            return false
        }
        guard let location = locationText, !location.isBlank else{
            createAlert(title: "Plasso", message: "Please Enter Location")
            return false
        }
        let Quant = Double(request?.quantity ?? "0") ?? 0.0
        if Double(QuantityText) ?? 0.0 > Quant{
            createAlert(title: "Plasso", message: "Quantity is less than Given Quantity")
            return false
        }
        return true
    }
}
extension ItemDetailViewController: DataSet{
    func sendData(myData: String) {
        Address = myData
        tbleView.reloadData()
        
    }
}


extension ItemDetailViewController : ImageShow{
    func tapOnImage(index:Int?){
        showImage.removeAll()
        if let counts = request?.request_images?.count{
                for i in 0...counts - 1{
                    let photo = SKPhoto.photoWithImageURL(request?.request_images?[index ?? 0].image ?? "")
                    photo.shouldCachePhotoURLImage = false // you can use image cache by true(NSCache)
                    showImage.append(photo)
                }
            }
            let browser = SKPhotoBrowser(photos: showImage)
            browser.initializePageIndex(index ?? 0)
            present(browser, animated: true, completion: {})
    }
}
