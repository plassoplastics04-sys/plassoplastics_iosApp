//
//  ItemDetailVc.swift
//  Plasso_Plastics
//
//  Created by Admin on 17/01/22.
//

import UIKit
import DBAttachmentPickerController
import BSImagePicker
import SKPhotoBrowser

class ItemDetailVc: UIViewController,  UIImagePickerControllerDelegate, UINavigationControllerDelegate {
    
//MARK: - Outlet's
    @IBOutlet weak var tblView: UITableView!
    @IBOutlet weak var viewTop: UIView!
    @IBOutlet weak var bottom: NSLayoutConstraint!

//MARK: - Property's
    var request: ItemDetailBuyer?
    var index : Int?
    var Address : String?
    var details:[UIImage] = []
    var SelectedAssets = [PHAsset]()
    var washType : Int?
    var WashType : String?
    var Quantity : String?
    var price: String?
    var showImage = [SKPhoto]()
    var callMain:(()->())?
  
//MARK: - View Life Cycle
    override func viewDidLoad() {
        super.viewDidLoad()
        LocationManager.shared.startUpdating()
          initSetup()
          hitApi()
          NotificationCenter.default.addObserver(self, selector: #selector(onReceiveData(_ :)),name: Notification.Name("CheckPermission"), object: nil)
 
    }
@objc func onReceiveData(_ notification: Notification){
     CheckPermission()
    }
    
//MARK: - Action's
    @IBAction func btnBack(_ sender: Any) {
   popup()
    }
    
    @IBAction func BtnRequest(_ sender: Any) {
        self.callMain?()
            //ApiHit()
    }
}
//MARK: extension Setup
extension ItemDetailVc{
    func initSetup(){
        tblView.delegate = self
        tblView.dataSource = self
        tblView.backgroundColor = UIColor.init(red: 0/255, green: 0/255, blue: 0/255, alpha: 0.06)
        tblView.register(UINib(nibName: "UploadImageCell", bundle: nil),forCellReuseIdentifier: "UploadImageCell")
        tblView.register(UINib(nibName: "ScrapImagesCell", bundle: nil),forCellReuseIdentifier: "ScrapImagesCell")
        tblView.register(UINib(nibName: "QuantityCell", bundle: nil),forCellReuseIdentifier: "QuantityCell")
        tblView.register(UINib(nibName: "itemdetailCell", bundle: nil),forCellReuseIdentifier: "itemdetailCell")
}
}
//MARK: - Extension UI Table View
extension ItemDetailVc : UITableViewDelegate{
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        if request?.request_images?.count == 0{
            if indexPath.row == 1{
                return 0
            }else{
                return UITableView.automaticDimension
            }
        }
        else{
        return UITableView.automaticDimension
        }
        
    }
}
extension ItemDetailVc : UITableViewDataSource{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 4
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        if indexPath.row == 0
        {
            guard let cell = tableView.dequeueReusableCell(withIdentifier: "itemdetailCell", for: indexPath) as? itemdetailCell else {
                fatalError("wrong")
            }
            cell.lblType.text = request?.details?.scrap_type?.scrap_type_name
            cell.lblColor.text = request?.details?.scrap_color
            cell.lblApplication.text = request?.details?.application
            cell.lblScrapForm.text = request?.details?.scrap_form?.scrap_form_name
            cell.lblQuantity.text = "\(request?.quantity ?? "") \(request?.quantity_unit?.unit_name ?? "")"
            cell.lblSupply.text = request?.details?.supply_type
            cell.lblWash.text = WashType
            if washType == 1{
                cell.lblShort.text = "Moisture"
                cell.lblShortage.text = request?.details?.moisture
            }
            else if washType == 0{
                cell.lblShortage.text = request?.details?.shortage
            }
            else{
                print("")
            }
            cell.lblExpectedPrice.text =  "\("₹") \(request?.price ?? "")"
            cell.StatckValidity.isHidden = true
            cell.StackFinalPrice.isHidden = true
            cell.StackYourPrice.isHidden = true
            return cell
        }
//MARK: - Scrap Image Cell
        else if indexPath.row == 1
        {
            guard let cell = tableView.dequeueReusableCell(withIdentifier: "ScrapImagesCell", for: indexPath) as? ScrapImagesCell else {
                fatalError("wrong")
            }
            cell.delegate = self
            cell.details = request?.request_images
            cell.imageCollectionCell.reloadData()

            return cell
        }
//MARK: - Quantity Cell
        else if indexPath.row == 2{
            guard let cell = tableView.dequeueReusableCell(withIdentifier: "QuantityCell", for: indexPath) as? QuantityCell else {
                fatalError("wrong")
            }
                self.callMain = {
                    print("checking")
                    if self.validation(price: cell.lblPrice.text , Quantity: cell.lblQuantity.text, locationText: cell.tfLocation.text){
                        self.ApiHit()
                    }
                }
            cell.quantiyLbl.text = request?.quantity_unit?.unit_name
            cell.locationBtn.addTarget(self, action: #selector(AddLocation), for: .touchUpInside)
            cell.tfLocation.text = Address
            return cell
        }
//MARK: - Upload Image Cell
        else{
            guard let cell = tableView.dequeueReusableCell(withIdentifier: "UploadImageCell", for: indexPath) as? UploadImageCell else {
                fatalError("wrong")
            }
            cell.imgArray = details
              return cell
        }
    }
//MARK: - Add Location
@objc func AddLocation(){
    
    if CLLocationManager.locationServicesEnabled() {
        switch CLLocationManager.authorizationStatus() {
            
        case .notDetermined, .restricted, .denied:
            createAlert(title: "Plasso", message: "Please Provide Location Permisson")
            break
        case .authorizedAlways, .authorizedWhenInUse:
         let vc = AppStoryboard.Main.instance.instantiateViewController(withIdentifier: "MapgetVC") as! MapgetVC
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
extension ItemDetailVc{
    func hitApi(){
        HomeViewModel.shared.ItemDetail(orderDetail: index){ [unowned self]
            data  in
            print(data)
            switch data{
            case .success(let data , let code):
               request = data
                washType = request?.details?.wash_type
                if washType == 1{
                    WashType = "Washed"
                }else {
                    WashType = "UnWashed"
                }
                tblView.reloadData()
                break
            case .failure(_):
                break
            }
            
        }
    }
    func ApiHit(){
        HomeViewModel.shared.Requestnow(orderid: String(index ?? 0), image: details ){
            [unowned self] data in
            switch data{
            case .success(let data , let code):
                if code == 200{
                let alertView = UIAlertController(title: "Plasso", message:"Request  Sent Successully", preferredStyle: .alert)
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
               // createAlert(title: "Plasso", message: "Request SuccessFully Sent")
                break
            case .failure(_):
                break
            }
            }
        }
 //MARK: - Validation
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
        if details.count == 0{
            createAlert(title: "Plasso", message: "Please Add Image")
            return false
        }
        let Quant = Double(request?.quantity ?? "0") ?? 0.0
        if Double(QuantityText) ?? 0.0 > Quant{
            createAlert(title: "Plasso", message: "Please Enter Quantity is less than the Given Quantity")
            return false
        }
        return true
    }
   
}

//MARK: - Extension Image Picker
extension ItemDetailVc {
    func addImage()  {
        let allAssets = PHAsset.fetchAssets(with: PHAssetMediaType.image, options: nil)
                var evenAssets = [PHAsset]()
                let imagePicker = ImagePickerController(selectedAssets: SelectedAssets)
                imagePicker.settings.fetch.assets.supportedMediaTypes = [.image]
                imagePicker.settings.selection.max = 5
        imagePicker.settings.theme.selectionStyle = .numbered
                imagePicker.settings.selection.unselectOnReachingMax = false

                self.presentImagePicker(imagePicker, select: { (asset) in
                    print("Selected: \(asset)")
                    evenAssets.append(asset)
                }, deselect: { (asset) in
                    //evenAssets.remove(at: asset)
                    print("Deselected: \(asset)")
                }, cancel: { (assets) in
                    print("Canceled with selections: \(assets)")
                }, finish: { (assets) in
                    self.SelectedAssets.removeAll()
                    self.details.removeAll()
                    print("Finished with selections: \(assets)")
                    for i in 0..<assets.count
                    {
                        self.SelectedAssets.append(assets[i])

                    }
    
                    self.convertAssetToImages()

                })
    }
}
//MARK: - Extension ImagePickerDelegate
extension ItemDetailVc:ImagePickerDelegate{
    func convertAssetToImages() -> Void {
        if SelectedAssets.count != 0{
            for i in 0..<SelectedAssets.count{
                let manager = PHImageManager.default()
                let option = PHImageRequestOptions()
                var thumbnail = UIImage()
                option.isSynchronous = true
                manager.requestImage(for: SelectedAssets[i], targetSize: CGSize(width: 200, height: 200), contentMode: .aspectFill, options: option, resultHandler: {(result, info)->Void in
                    thumbnail = result!

                })

                let data = thumbnail.jpegData(compressionQuality: 0.07)
                let newImage = UIImage(data: data!)
                self.details.append(newImage! as UIImage)
            }
        }
        if self.SelectedAssets.count > 0{
            tblView.reloadData()
        }
    }
    func didSelect(image: UIImage?) {
        if let images = image {
            details.append(images)
            tblView.reloadData()
        }
    }
}




//MARK: - Extension protocol 's
extension ItemDetailVc: CallBack{
    func sendData(myData: String) {
    Address = myData
        tblView.reloadData()
    }
}
//MARK: - Extension ImageShow
extension ItemDetailVc : ImageShow{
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
//MARK: - Extension permission
extension ItemDetailVc{
    func CheckPermission() {
        let status = PHPhotoLibrary.authorizationStatus()
        switch status {
        case .notDetermined:
            createAlert(title: "Permission Denied", message: "Please Provide Permission")
        case .denied, .restricted:
          createAlert(title: "Permission Denied", message: "Please Provide Permission")
        case .authorized:
            addImage()
        @unknown default:
           fatalError("PHPhotoLibrary::execute - \"Unknown case\"")
        }
    }
}
