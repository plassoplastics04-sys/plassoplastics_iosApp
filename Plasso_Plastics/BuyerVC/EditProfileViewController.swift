//
//  EditProfileViewController.swift
//  Plasso_Plastics
//
//  Created by Admin on 27/01/22.
//

import UIKit
import Alamofire
import Photos
import IBAnimatable

class EditProfileViewController: UIViewController {

    
    
    
    @IBOutlet weak var tfName: UITextField!
    @IBOutlet weak var tfNumber: AnimatableTextField!
    @IBOutlet weak var tfComapnyName: UITextField!
    @IBOutlet weak var tfEmail: UITextField!
//    @IBOutlet weak var tfPan: UITextField!
    @IBOutlet weak var tfGst: UITextField!
    @IBOutlet weak var imgView: UIImageView!
    @IBOutlet weak var viewTopBack: UIView!
    
    var Details : profiledetail?
    private lazy var imagePicker = ImagePicker(presentationController: self, delegate: self)
    
    var GstCheck = false
    var Cname = String()
    var pan = String()
    var FCompany = String()
    var Getimage : UIImage?

    override func viewDidLoad() {
        super.viewDidLoad()
        tfName.delegate = self
        initSetup()
        setValue()
       tfGst.delegate = self
        tfNumber.isUserInteractionEnabled = false
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(false)
        if valid(){
        get_data_from_url()
        }
    }

    @IBAction func btnAddimage(_ sender: Any) {
        let status = PHPhotoLibrary.authorizationStatus()
        switch status {
        case .notDetermined:
            createAlert(title: "Permission Denied", message: "Please Provide Permission")
        case .denied, .restricted:
          createAlert(title: "Permission Denied", message: "Please Provide Permission")
        case .authorized:
            imagePicker.present(from:view)
        @unknown default:
           fatalError("PHPhotoLibrary::execute - \"Unknown case\"")
        }
        //imagePicker.present(from:view)
    }
    
    @IBAction func btnBack(_ sender: Any) {
        popup()
    }
    
    @IBAction func btnSaveChanges(_ sender: Any) {
        if validation(){
        editApi()
        
        }
    }
}

extension EditProfileViewController{
    func initSetup(){
       
        tfName.layer.cornerRadius = 12
        tfComapnyName.layer.cornerRadius = 12
        tfEmail.layer.cornerRadius = 12
        //tfPan.layer.cornerRadius = 12
        tfGst.layer.cornerRadius = 12
        imgView.layer.cornerRadius = 65
        
    }
    func setValue(){
        tfName.text = Details?.name
        tfNumber.text = String(Details?.mobile_no ?? 0)
        tfEmail.text = Details?.email
        tfComapnyName.text = Details?.company_name
        tfGst.text = Details?.gst_no
        imgView.kf.setImage(with: URL(string: "\(Details?.image ?? "")"), placeholder: nil, options: nil)
    }
    }
    



extension EditProfileViewController: ImagePickerDelegate{
    func didSelect(image: UIImage?) {
        self.imgView.image = image
        Request.shared.profilePhoto = image
        
    }

}
extension EditProfileViewController{
    func editApi(){
        ProfileViewModel.shared.editProfileBuyer(name: tfName.text, email: tfEmail.text, number: tfNumber.text, gstno: tfGst.text, companyName: tfComapnyName.text){
            [unowned self] data in
            switch data{
            case .success(let order , let code):
               popup()
                break
            case .failure(_):
                break
            }
            
        }
    }
}

extension EditProfileViewController{
func validation() -> Bool{
   
    guard let name = tfName.text, !name.isBlank else{
        createAlert(title: "Plasso", message: "Enter Name")
        
        return false
    }
    guard let email = tfEmail.text, !email.isBlank else{
        createAlert(title: "Plasso", message: "Enter Email")
        return false
    }
    guard isValidEmail(testStr: tfEmail.text!) else{
        createAlert(title: "Plasso", message: "Please Enter valid Email")
        return false
    }
    guard let companyName = tfComapnyName.text, !companyName.isBlank else{
        createAlert(title: "Plasso", message: "Enter Company Name")
        
        return false
    }
    guard let Gst = tfGst.text, !Gst.isBlank else{
        createAlert(title: "Plasso", message: "Please Enter GST Number")
        return false
    }
    if tfGst.text?.count ?? 0 < 15 {
        createAlert(title: "Plasso", message: "Please Enter valid GST Number")
        return false
    }
    if GstCheck == false{
        createAlert(title: "Plasso", message: "Please Enter valid GST Number")
        return false
    }
    let Cname = tfComapnyName.text
    let cname = Cname?.uppercased()
    if FCompany != cname{
        createAlert(title: "Plasso", message: "Please Enter valid Comapany Name")
        return false
    }

    return true
}
    
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        if textField == tfName {
                    let allowedCharacters = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz "
                    let allowedCharacterSet = CharacterSet(charactersIn: allowedCharacters)
                    let typedCharacterSet = CharacterSet(charactersIn: string)
                    let alphabet = allowedCharacterSet.isSuperset(of: typedCharacterSet)
                    if alphabet == false{
                        let abc =  tfName.text
                        tfName.text = abc
                       createAlert(title: "Plasso", message: "Name should not contain special characters & number")
                    }
                    return alphabet


          }
        
            let maxLength = 15
            let currentString: NSString = (tfGst.text ?? "") as NSString
            let newString: NSString =
                currentString.replacingCharacters(in: range, with: string) as NSString
        
        if tfGst.text?.count ?? 0 == 15 {
            get_data_from_url()
        }
            return newString.length <= maxLength
        }
}

extension EditProfileViewController {
    func get_data_from_url()
     {
         let urlString = "https://appyflow.in/api/verifyGST?gstNo=\(tfGst.text ?? "")&key_secret=Wyw3af2fKHUtbfFBziOyv4XZIVR2"
             Alamofire.request(urlString, method: .get, parameters: [:], encoding: URLEncoding.httpBody, headers: nil).responseJSON { (resposeData) in

                 print(resposeData.result.value as Any)
                 
                 if let responseDict : NSDictionary = resposeData.result.value as? NSDictionary{
                     
                     let error = responseDict.value(forKey: "error") ?? 0
                     let message = responseDict.value(forKey: "message") ?? ""
                        let contentInfo = responseDict.value(forKey: "taxpayerInfo") as? NSDictionary
                         print("contentInfo:---->",contentInfo)
                         let contentDict = contentInfo
                        // print(contentInfo?["lgnm"])
                         self.Cname = contentInfo?["tradeNam"] as? String ?? ""
                     self.FCompany = self.Cname.uppercased()
                         self.pan = contentInfo?["panNo"] as? String ?? ""
                     self.GstCheck = true
                     
                     if error as? Int == 1{
                       //  self.createAlert(title: "Plasso", message: message as! String)
                         self.GstCheck = false
                     }
                     
                 }
                 }
             }
        
}


extension EditProfileViewController: UITextFieldDelegate
{
func textFieldDidEndEditing(_ textField: UITextField) {
    if (textField == tfGst){
        if valid(){
        get_data_from_url()
        }
}
}
}

extension EditProfileViewController{
    func valid() -> Bool{
            guard let Gst = tfGst.text, !Gst.isBlank else{
                //createAlert(title: "Plasso", message: "Enter Correct GST Number")
                return false
            }
            if tfGst.text?.count ?? 0 < 15 {
               // createAlert(title: "Plasso", message: "Please Enter valid GST Number")
                return false
            }
       return true
        }

    }



