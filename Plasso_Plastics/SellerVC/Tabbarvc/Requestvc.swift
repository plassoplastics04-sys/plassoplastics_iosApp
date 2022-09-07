//
//  Requestvc.swift
//  Plasso_Plastics
//
//  Created by Pawan Kumar on 13/09/21.
//

import UIKit
import IBAnimatable
import DropDown
import AVFoundation
import AVKit
import Photos
import DBAttachmentPickerController
import BSImagePicker
import CoreLocation

class Requestvc: UIViewController , UIImagePickerControllerDelegate, UINavigationControllerDelegate{
    
    //MARK: - Outlet's

    @IBOutlet weak var scrlVie: UIScrollView!
    @IBOutlet weak var heightTf: NSLayoutConstraint!
    @IBOutlet weak var heightviewWashStatus: NSLayoutConstraint!
    @IBOutlet weak var ViewDashed: UIView!
    @IBOutlet weak var imgCollectionview: UICollectionView!
    @IBOutlet weak var btnAddImage: UIButton!
    @IBOutlet weak var tfLocation: AnimatableTextField!
    @IBOutlet weak var tvInfo: AnimatableTextView!
    @IBOutlet weak var tfPrice: AnimatableTextField!
    @IBOutlet weak var tfSupply: AnimatableTextField!
    @IBOutlet weak var tfUnit: AnimatableTextField!
    @IBOutlet weak var tfQuantity: AnimatableTextField!
    @IBOutlet weak var tfScrapForm: AnimatableTextField!
    @IBOutlet weak var tfApplication: AnimatableTextField!
    @IBOutlet weak var tfTypeOfScrap: AnimatableTextField!
    @IBOutlet weak var tfWashStatus: AnimatableTextField!
    @IBOutlet weak var TFSelectWash: AnimatableTextField!
    @IBOutlet weak var viewTopBack: UIView!
    @IBOutlet weak var txtColorOfScrap: AnimatableTextField!
    
    
    
    //MARK: - Property's
    var washStatusArray = ["Washed","Unwashed"]
    var supplyArray = ["Ongoing","One Time"]
    var ScrapTypeArray = [String]()
    var ScrapId = [Int]()
    var applicationArray = [String]()
    var formScrapArray = [String]()
    var ScrapFormId = [Int]()
    var Application = [Int]()
    var unitId = [Int]()
    var unitArray = [String]()
    var details:[UIImage] = []
    var gallery:[UIImage] = []
    var unique:[UIImage] = []
    var ScrapTypeId = Int()
    var ScrapformId = Int()
    var applicationId = Int()
    var unitTypeID = Int()
    var SelectedAssets = [PHAsset]()
    var washStatus = Int()
    var supplyType = Int()
    var count = 5
    var imagPickUp = UIImagePickerController()
    
    
    //MARK: - DropDown functions
    let dropScrapType = DropDown()
    let dropDownApplication = DropDown()
    let dropScrapForm = DropDown()
    let dropUnit = DropDown()
    let dropSupply = DropDown()
    let dropWash = DropDown()
    // private lazy var imagePicker = ImagePicker(presentationController: self, delegate: self)
    
    
    //MARK: - View Life Cycle
    override func viewDidLoad() {
        super.viewDidLoad()
        LocationManager.shared.startUpdating()
        dropDown()
        viewTopBack.dropFieldShadow()
        //scrlVie.backgroundColor = UIColor.init(red: 0/255, green: 0/255, blue: 0/255, alpha: 0.06)
      //  viewScrl.backgroundColor = UIColor.init(red: 0/255, green: 0/255, blue: 0/255, alpha: 0.06)
        tvInfo.delegate = self
        imagPickUp.delegate = self
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(true)
        //self.tabBarController?.tabBar.isHidden = false
//        scrlVie.backgroundColor = UIColor.init(red: 0/255, green: 0/255, blue: 0/255, alpha: 0.06)
//        viewScrl.backgroundColor = UIColor.init(red: 0/255, green: 0/255, blue: 0/255, alpha: 0.06)
        typeOfScrap()
        initSetup()
        heightTf.constant = 0
        heightviewWashStatus.constant = 58
        TFSelectWash.isHidden = true
    }
    override func viewDidDisappear(_ animated: Bool) {
        super.viewWillDisappear(false)
        LocationManager.shared.stopUpdatingLocation()
    }
    //MARK: - Action's
    @IBAction func AddImageBtn(_ sender: Any) {
        let status = PHPhotoLibrary.authorizationStatus()
        switch status {
        case .notDetermined:
            createAlert(title: "Permission Denied", message: "Please Provide Permission")
        case .denied, .restricted:
            createAlert(title: "Permission Denied", message: "Please Provide Permission")
        case .authorized:
            addImageButton()
        @unknown default:
            fatalError("PHPhotoLibrary::execute - \"Unknown case\"")
        }
    }
    @IBAction func btnTypeOfScrap(_ sender: Any) {
        dropScrapType.dataSource = ScrapTypeArray
        dropScrapType.show()
    }
    @IBAction func btnApplication(_ sender: Any) {
        dropDownApplication.dataSource = applicationArray
        dropDownApplication.show()
    }
    @IBAction func btnScrapForm(_ sender: Any) {
        dropScrapForm.dataSource = formScrapArray
        dropScrapForm.show()
    }
    @IBAction func btnWashStatus(_ sender: Any) {
        dropWash.dataSource = washStatusArray
        dropWash.show()
    }
    @IBAction func btnUnit(_ sender: Any) {
        dropUnit.dataSource = unitArray
        dropUnit.show()
    }
    
    @IBAction func btnRequest(_ sender: Any) {
        if validation(){
            RequestApi()
        }
    }
    
    @IBAction func btnSupply(_ sender: Any) {
        dropSupply.dataSource = supplyArray
        dropSupply.show()
    }
    
    @IBAction func btnLocation(_ sender: Any) {
        if CLLocationManager.locationServicesEnabled() {
            switch CLLocationManager.authorizationStatus() {
                
            case .notDetermined, .restricted, .denied:
                createAlert(title: "Plasso", message: "Please Provide Location Permisson")
                break
            case .authorizedAlways, .authorizedWhenInUse:
                
                let vc = AppStoryboard.Main.instance.instantiateViewController(withIdentifier: "MapgetVC") as! MapgetVC
                vc.delegate = self
                vc.push = 1
                vc.modalPresentationStyle = .overFullScreen
                present(vc, animated: true, completion: nil)
            }
        }
        else
        {
            createAlert(title: "Plasso", message: "Please enable your Location")
        }
    }
}



//MARK: - Extension Setup
extension Requestvc {
    func initSetup(){
        imgCollectionview.delegate = self
        imgCollectionview.dataSource = self
        TFSelectWash.delegate = self
        ViewDashed.addDashedBorder(remove: false)
        
    }
    
    func dropDown(){
        //MARK: - DropDown Scrap Type
        dropScrapType.anchorView = tfTypeOfScrap
        dropScrapType.bottomOffset = CGPoint(x: 0, y:(dropScrapType.anchorView?.plainView.bounds.height)!)
        dropScrapType.topOffset = CGPoint(x: 0, y:-(dropScrapType.anchorView?.plainView.bounds.height)!)
        dropScrapType.direction = .bottom
        tfTypeOfScrap.text =  dropScrapType.selectedItem
        dropScrapType.selectionAction = { [unowned self] (index: Int, item: String) in
            tfTypeOfScrap.text = ScrapTypeArray[index]
            ScrapTypeId = ScrapId[index]
            Request.shared.scrapId = ScrapTypeId
        }
        //MARK: - DropDown Application
        dropDownApplication.anchorView = tfApplication
        dropDownApplication.bottomOffset = CGPoint(x: 0, y:(dropDownApplication.anchorView?.plainView.bounds.height)!)
        dropDownApplication.topOffset = CGPoint(x: 0, y:-(dropDownApplication.anchorView?.plainView.bounds.height)!)
        dropDownApplication.direction = .bottom
        tfApplication.text =  dropDownApplication.selectedItem
        dropDownApplication.selectionAction = { [unowned self] (index: Int, item: String) in
            tfApplication.text = applicationArray[index]
            applicationId = Application[index]
            Request.shared.applicationId = tfApplication.text
        }
        //MARK: - DropDown Scrap Form
        dropScrapForm.anchorView = tfScrapForm
        dropScrapForm.bottomOffset = CGPoint(x: 0, y:(dropScrapForm.anchorView?.plainView.bounds.height)!)
        dropScrapForm.topOffset = CGPoint(x: 0, y:-(dropScrapForm.anchorView?.plainView.bounds.height)!)
        dropScrapForm.direction = .bottom
        tfScrapForm.text =  dropScrapForm.selectedItem
        dropScrapForm.selectionAction = { [unowned self] (index: Int, item: String) in
            tfScrapForm.text = formScrapArray[index]
            ScrapformId = ScrapFormId[index]
            Request.shared.scrapForm = ScrapformId
        }
        //MARK: - DropDown Unit
        dropUnit.anchorView = tfUnit
        dropUnit.bottomOffset = CGPoint(x: 0, y:(dropUnit.anchorView?.plainView.bounds.height)!)
        dropUnit.topOffset = CGPoint(x: 0, y:-(dropUnit.anchorView?.plainView.bounds.height)!)
        dropUnit.direction = .bottom
        tfUnit.text =  dropUnit.selectedItem
        dropUnit.selectionAction = { [unowned self] (index: Int, item: String) in
            tfUnit.text = unitArray[index]
            unitTypeID = unitId[index]
            Request.shared.unitid = unitTypeID
        }
        //MARK: - DropDown Wash Status
        dropWash.anchorView = tfWashStatus
        dropWash.bottomOffset = CGPoint(x: 0, y:(dropWash.anchorView?.plainView.bounds.height)!)
        dropWash.topOffset = CGPoint(x: 0, y:-(dropWash.anchorView?.plainView.bounds.height)!)
        dropWash.direction = .bottom
        tfWashStatus.text =  dropWash.selectedItem
        dropWash.selectionAction = { [unowned self] (index: Int, item: String) in
            tfWashStatus.text = washStatusArray[index]
            if tfWashStatus.text == "Washed"{
                heightTf.constant = 50
                heightviewWashStatus.constant = 110
                TFSelectWash.isHidden = false
                washStatus = 0
                TFSelectWash.placeholder = "Enter Moisture percentage*"
            }
            else if tfWashStatus.text == "Unwashed"
            {
                TFSelectWash.isHidden = false
                heightTf.constant = 50
                heightviewWashStatus.constant = 110
                washStatus = 1
                TFSelectWash.placeholder = "Enter Shortage percentage*"
            }
        }
        //MARK: - DropDown Supply Type
        dropSupply.anchorView = tfSupply
        dropSupply.bottomOffset = CGPoint(x: 0, y:(dropSupply.anchorView?.plainView.bounds.height)!)
        dropSupply.topOffset = CGPoint(x: 0, y:-(dropSupply.anchorView?.plainView.bounds.height)!)
        dropSupply.direction = .bottom
        tfSupply.text =  dropSupply.selectedItem
        dropSupply.selectionAction = { [unowned self] (index: Int, item: String) in
            tfSupply.text = supplyArray[index]
        }
    }
}

//MARK: - Extension CollectionViewDelegate
extension Requestvc: UICollectionViewDelegate{
}

//MARK: - Extension CollectionViewDataSource
extension Requestvc: UICollectionViewDataSource{
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return details.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "ImageCollectionCell", for: indexPath as IndexPath) as? ImageCollectionCell else {
            fatalError("not found")
        }
        cell.delegate = self
        cell.imgView.image = (details[indexPath.row])
        cell.removeBtn.tag = indexPath.row
        return cell
    }
    
}

//MARK: - Extension CollectionViewDelegateFlowLayout
extension Requestvc: UICollectionViewDelegateFlowLayout{
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        
        let widths = collectionView.bounds.width
        let heights = collectionView.bounds.height
        return CGSize(width: widths, height: heights)
    }
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumLineSpacingForSectionAt section: Int) -> CGFloat {
        return 10
    }
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumInteritemSpacingForSectionAt section: Int) -> CGFloat {
        return 0
    }
}



//MARK: - Extension Api's
extension Requestvc{
    func typeOfScrap(){
        //MARK: - Api Type of Scrap
        RequestViewModel.shared.typeOfScrap(){ [unowned self]
            data  in
            
            switch data{
            case .success(let data , _):
                if let count = data?.count , count > 0{
                    for i in 0...count - 1{
                        self.ScrapTypeArray.append((data?[i].scrap_type_name)!)
                        self.ScrapId.append((data?[i].id)!)
                    }
                }
                break
            case .failure(_):
                break
            }
        }
        //MARK: - Api Application
        RequestViewModel.shared.application(){ [unowned self]
            data  in
            
            switch data{
            case .success(let data , _):
                if let count = data?.count , count > 0{
                    for i in 0...count - 1{
                        self.applicationArray.append((data?[i].application_name)!)
                        self.Application.append((data?[i].id)!)
                    }
                }
                break
            case .failure(_):
                break
            }
        }
        //MARK: - Api Scrap Form
        RequestViewModel.shared.ScrapForm(){ [unowned self]
            data in
            switch(data){
                
            case .success(let data, _):
                if let count = data?.count , count > 0{
                    for i in 0...count - 1{
                        self.formScrapArray.append((data?[i].scrap_form_name)!)
                        self.ScrapFormId.append((data?[i].id)!)
                    }
                }
                break
            case .failure(_):
                break
            }
        }
        //MARK: - Api Quantity Unit
        RequestViewModel.shared.quantityUnit(){ [unowned self]
            data in
            switch(data){
            case .success(let data, _):
                if let count = data?.count , count > 0{
                    for i in 0...count - 1{
                        self.unitArray.append((data?[i].unit_name)!)
                        self.unitId.append((data?[i].id)!)
                    }
                }
                break
            case .failure(_):
                break
            }
        }
    }
    
    //MARK: - Request Api
    func RequestApi(){
        RequestViewModel.shared.postrequest(scrapColor: txtColorOfScrap.text, Quantity: tfQuantity.text, washtype: washStatus, supplyType: tfSupply.text, Shortage: TFSelectWash.text, moisture: TFSelectWash.text, price: tfPrice.text, Additional: tvInfo.text, image: details)
        {
            [unowned self]
            data in
            switch(data){
            case .success(let data, _):
                let alertView = UIAlertController(title: "Custom Seller Request", message: "Thank you We have received your Request", preferredStyle: .alert)
                let action = UIAlertAction(title: "OK", style: .cancel, handler: { (alert) in
                    let story = UIStoryboard(name: "Main", bundle:nil)
                    let vc = story.instantiateViewController(withIdentifier: "Tabbarvc") as! Tabbarvc
                    navigationController?.setViewControllers([vc], animated: false)
                    
                })
                alertView.addAction(action)
                self.present(alertView, animated: true, completion: nil)
                break
            case .failure(_):
                break
            }
        }
    }
}
//MARK: - Extension Protocol
extension Requestvc: CallBack{
    func sendData(myData: String) {
        tfLocation.text = myData
    }
}





//MARK: - Add Image
extension Requestvc {
    func addImageButton(){
        
        let ActionSheet = UIAlertController(title: nil, message: "Select Images", preferredStyle: .actionSheet)
        
        let cameraPhoto = UIAlertAction(title: "Camera", style: .default, handler: {
            (alert: UIAlertAction) -> Void in
            self.openphotoscamera()
        })
        
        let PhotoLibrary = UIAlertAction(title: "Photo Library", style: .default, handler: {
            (alert: UIAlertAction) -> Void in
            self.addImage()
            
        })
        let cancelAction = UIAlertAction(title: "Cancel", style: .cancel, handler: {
            (alert: UIAlertAction) -> Void in
        })
        ActionSheet.addAction(cameraPhoto)
        ActionSheet.addAction(PhotoLibrary)
        ActionSheet.addAction(cancelAction)
        
        if UIDevice.current.userInterfaceIdiom == .pad{
            let presentC : UIPopoverPresentationController  = ActionSheet.popoverPresentationController!
            presentC.sourceView = self.view
            presentC.sourceRect = self.view.bounds
            self.present(ActionSheet, animated: true, completion: nil)
        }
        else{
            self.present(ActionSheet, animated: true, completion: nil)
        }
        
    }
    //MARK: - open Camera
    func openphotoscamera()
    {
        // checkCameraAccess()
        if(UIImagePickerController .isSourceTypeAvailable(UIImagePickerController.SourceType.camera)){
            imagPickUp.sourceType = UIImagePickerController.SourceType.camera
            imagPickUp.mediaTypes = ["public.image"]
            imagPickUp.cameraCaptureMode = .photo
            imagPickUp.videoQuality = .typeHigh
            imagPickUp.delegate = self
            imagPickUp.allowsEditing = true
            self .present(imagPickUp, animated: true, completion: nil)
        }
        else
        {
        }
    }
    //MARK: - Gallery selected Image
    func addImage()  {
        let allAssets = PHAsset.fetchAssets(with: PHAssetMediaType.image, options: nil)
        var evenAssets = [PHAsset]()
        let imagePicker = ImagePickerController(selectedAssets: SelectedAssets)
        imagePicker.settings.fetch.assets.supportedMediaTypes = [.image]
        imagePicker.settings.selection.max = count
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
            self.gallery.removeAll()
            print("Finished with selections: \(assets)")
            for i in 0..<assets.count
            {
                self.SelectedAssets.append(assets[i])
            }
            self.convertAssetToImages()
        })
    }
}
extension Requestvc:ImagePickerDelegate{
    func convertAssetToImages() -> Void {
        
        if SelectedAssets.count != 0 {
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
                self.gallery.append(newImage! as UIImage)
            }
            
        }
        var check = false
        for i in 0...gallery.count - 1{
            if details.count == 0 {
                details.append(gallery[i])
            }else{
                for j in 0...details.count - 1{
                    if gallery[i].pngData() == details[j].pngData(){
                        check = true
                        break
                    }else{
                        check = false
                    }
                }
                if check == true{
                    print("yes")
                 //   details.remove(at: i)
                }else{
                    details.append(gallery[i])
                }
            }
        }
        // details.append(contentsOf: gallery)
        if self.SelectedAssets.count > 0{
            self.imgCollectionview.reloadData()
        }
    }
    
    
   
    
    
    func didSelect(image: UIImage?) {
        if let images = image {
            details.append(images)
            imgCollectionview.reloadData()
        }
    }
    
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        
        if details.count >= 5{
            createAlert(title: "Plasse", message: "You Cannot Select more than 5")
        }
        else{
            if let pickedImage = info[.originalImage] as? UIImage {
                details.append(pickedImage)
                imgCollectionview.reloadData()
                count = count + 1
            }
            picker.dismiss(animated: true, completion: nil)
        }
    }
}
//MARK: - Validation
extension Requestvc: UITextFieldDelegate
{
    func validation() -> Bool{
        
        guard let scrapType = tfTypeOfScrap.text, !scrapType.isBlank else{
            createAlert(title: "Custom Seller Request", message: "Please select Scrap Type")
            
            return false
        }
        guard let color = txtColorOfScrap.text, !color.isBlank else{
            createAlert(title: "Custom Seller Request", message: "Please enter Scrap Colour")
            return false
        }
        guard let application = tfApplication.text, !application.isBlank else{
            createAlert(title: "Custom Seller Request", message: "Please choose the Application")
            
            return false
        }
        guard let scrapForm = tfScrapForm.text, !scrapForm.isBlank else{
            createAlert(title: "Custom Seller Request", message: "Please choose Scrap Form")
            return false
        }
        guard let washS = tfWashStatus.text, !washS.isBlank else{
            createAlert(title: "Custom Seller Request", message: "Please select Wash Status")
            return false
        }
        if tfWashStatus.text == "Washed"{
            guard let washS = TFSelectWash.text, !washS.isBlank else{
                createAlert(title: "Custom Seller Request", message: "Please enter Moisture Percentage")
                return false
            }
        }
        if tfWashStatus.text == "Unwashed"{
            guard let washS = TFSelectWash.text, !washS.isBlank else{
                createAlert(title: "Custom Seller Request", message: "Please enter Shortage Percentage")
                return false
            }
        }
        guard let supply = tfSupply.text, !supply.isBlank else{
            createAlert(title: "Custom Seller Request", message: "Select Supply")
            return false
        }
        
        guard let quantity = tfQuantity.text, !quantity.isBlank else{
            createAlert(title: "Custom Seller Request", message: "Please enter Quantity")
            return false
        }
        
        guard let unit = tfUnit.text, !unit.isBlank else{
            createAlert(title: "Custom Seller Request", message: "Please select a Unit")
            return false
        }
        
//        guard let additional = tvInfo.text, !additional.isBlank else{
//            createAlert(title: "Custom Seller Request", message: "Enter Information")
//            return false
//        }
        
        guard let price = tfPrice.text, !price.isBlank else{
            createAlert(title: "Custom Seller Request", message: "Please enter your Price / Unit")
            
            return false
        }
        let pric = Int(tfPrice.text ?? "") ?? 0
        if pric <= 0{
            createAlert(title: "Custom Seller Request", message: "Price Cannot Be Zero")
            return false
        }
        guard let location = tfLocation.text, !location.isBlank else{
            createAlert(title: "Custom Seller Request", message: "Please select Scrap Location")
            return false
        }
        if details.count == 0{
            createAlert(title: "Custom Seller Request", message: "Please add Scrap Images")
            return false
        }
        
        return true
    }
}

//MARK: - UIText Field Delegate's
extension Requestvc: UITextViewDelegate
{
    
    func textView(_ textView: UITextView, shouldChangeTextIn range: NSRange, replacementText text: String) -> Bool {
        let maxLength = 300
        let currentString: NSString = (textView.text ?? "") as NSString
        let newString: NSString = currentString.replacingCharacters(in: range, with: text) as NSString
        return newString.length <= maxLength
        
    }
    
    func textFieldDidEndEditing(_ textField: UITextField) {
        let data = TFSelectWash.text ?? ""
        if Double(data) ?? 0 > 50.000000 {
            let alertView = UIAlertController(title: "Custom Seller Request", message: "Cannot Enter More Than 50", preferredStyle: .alert)
            let action = UIAlertAction(title: "OK", style: .cancel, handler: { (alert) in
                self.TFSelectWash.becomeFirstResponder()
                
            })
            alertView.addAction(action)
            self.present(alertView, animated: true, completion: nil)
            
        }
    }
}

//MARK: - Extension Protocol
extension Requestvc : MyProtocol{
    func delete(type: Int) {
        details.remove(at: type)
        //        if SelectedAssets.count > 0{
        //            SelectedAssets.remove(at: type)
        //        }
        if details.count == 0 {
            //  self.SelectedAssets.remove(at: type)
            self.SelectedAssets.removeAll()
        }
        self.imgCollectionview.reloadData()
    }
}









//MARK: - Collection view cell
class ImageCollectionCell: UICollectionViewCell{
    var delegate : MyProtocol?
    
    
    @IBOutlet weak var removeBtn: UIButton!
    @IBOutlet weak var imgView: UIImageView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        imgView.layer.cornerRadius = 12
        // Initialization code
    }
    
    @IBAction func btnRemove(_ sender: UIButton) {
        delegate?.delete(type: sender.tag)
        
    }
    
    
}
protocol MyProtocol {
    func delete(type: Int)
}



extension UIView{
    func dropFieldShadow(){
            //Basic texfield Setup
            self.backgroundColor = UIColor.white
            //To apply Shadow
            self.layer.shadowOpacity = 5
            self.layer.shadowRadius = 5.0
            self.layer.shadowOffset = CGSize(width: 0.0, height: 3.0) // Use any CGSize
        self.layer.shadowColor = UIColor(hexString: "#000000", alpha: 0.09).cgColor
        }
}
