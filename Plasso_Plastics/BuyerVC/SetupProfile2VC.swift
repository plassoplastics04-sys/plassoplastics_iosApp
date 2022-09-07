//
//  SetupProfile2VC.swift
//  Plasso_Plastics
//
//  Created by Admin on 27/01/22.
//

import UIKit
import Alamofire
import IBAnimatable
import CoreLocation

class SetupProfile2VC: UIViewController {
    
    
    
 
    @IBOutlet weak var nextBtn: AnimatableButton!
    @IBOutlet weak var tfComapanyName: AnimatableTextField!
    @IBOutlet weak var locBtn: UIButton!
    @IBOutlet weak var tfPanNo: AnimatableTextField!
    @IBOutlet weak var tfGstNo: AnimatableTextField!
    @IBOutlet weak var tfLocation: AnimatableTextField!
    @IBOutlet weak var ContinueBtn: AnimatableButton!
    @IBOutlet weak var lblTerms: UILabel!
    @IBOutlet weak var checkBoxBtn: UIButton!
    // @IBOutlet weak var imgGst: UIImageView!
  //  @IBOutlet weak var imgPan: UIImageView!
    
    var iconClick = true
    var clickIcon = true
    var GstCheck = false
    var companyName = String()
    var Cname = String()
    var pan = String()
    var checkBox = false
    
    override func viewDidLoad() {
        super.viewDidLoad()
        initSetup()
        locBtn.isUserInteractionEnabled = true
        lblTerms.isUserInteractionEnabled = true
        let tap = UITapGestureRecognizer(target: self, action: #selector(handleTermTapped))
        tap.numberOfTapsRequired = 1
        lblTerms.addGestureRecognizer(tap)
//        imgGst.isHidden = true
//        imgPan.isHidden = true
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(true)
        self.locBtn.isUserInteractionEnabled = true
        
    }

    override func viewWillLayoutSubviews() {
       check()
    }
    
    @objc func handleTermTapped(gesture: UITapGestureRecognizer) {
            
            let termString = lblTerms.text as! NSString
            let termRange = termString.range(of: "Privacy Policy")
            let valSignIn = termString.range(of: "Terms & Condition")
            if gesture.didTapAttributedTextInLabel(label: self.lblTerms, inRange: termRange){
                print("Privacy")
                let vc = AppStoryboard.Main.instance.instantiateViewController(withIdentifier: "AboutUsVC") as! AboutUsVC
               vc.SetValue = 2
               self.navigationController?.pushViewController(vc, animated: true)
            }
            else if gesture.didTapAttributedTextInLabel(label: self.lblTerms, inRange: valSignIn){
                print("Terms")
                let vc = AppStoryboard.Main.instance.instantiateViewController(withIdentifier: "AboutUsVC") as! AboutUsVC
               vc.SetValue = 3
               self.navigationController?.pushViewController(vc, animated: true)
            }
            
        }
    
    @IBAction func btnLocation(_ sender: Any) {
        if CLLocationManager.locationServicesEnabled() {
            switch CLLocationManager.authorizationStatus() {
            case .notDetermined, .restricted, .denied:
                createAlert(title: "Plasso", message: "Please Provide Location Permisson")
                break
            case .authorizedAlways, .authorizedWhenInUse:
            let vc = storyboard?.instantiateViewController(withIdentifier: "MapVC") as! MapVC
                vc.delegate = self
        vc.callback = {
            self.locBtn.isUserInteractionEnabled = true
        }
        navigationController?.pushViewController(vc, animated: true)
                break
            }
        } else {
            createAlert(title: "Plasso", message: "Please enable your Location")
        }
    }
    
    @IBAction func btnContinue(_ sender: Any) {
        get_data_from_url()
        if validation(){
            AuthenticationViewModel.shared.Signup(comapanyName: tfComapanyName.text, panNo: tfPanNo.text, gstNo: tfGstNo.text){ [unowned self] data  in
                switch data{
                case .success(let data, let code):
                    let vc = self.storyboard?.instantiateViewController(withIdentifier: "StartedVC") as? StartedVC
                    self.navigationController?.pushViewController(vc!, animated: true)
                    break
                case .failure(let error):
                    break
                }
            }
        }
    }
    
    @IBAction func btnCheckBox(_ sender: UIButton) {
        if checkBox == false{
            checkBoxBtn.setImage(UIImage(named: "checkBoxSelected"), for: .normal)
            checkBox = true
            check()
        }else{
            checkBoxBtn.setImage(UIImage(named: "checkBoxUnSelected"), for: .normal)
            checkBox = false
            check()
        }
    
        
    }
    @IBAction func btnBack(_ sender: Any) {
        popup()
    }
    
    
    
}

extension SetupProfile2VC: UITextFieldDelegate
{
    
    func validation() -> Bool{
        guard let company = tfComapanyName.text, !company.isBlank else{
            createAlert(title: "plasso", message: "Please Enter Company Name")
            return false
        }
        guard let location = tfLocation.text, !location.isBlank else{
            createAlert(title: "plasso", message: "Please Enter Location")
            return false
        }
        guard let Gst = tfGstNo.text, !Gst.isBlank else{
            createAlert(title: "Plasso", message: "Please Enter GST Number")
            return false
        }
        if tfGstNo.text?.count ?? 0 < 15 {
            createAlert(title: "Plasso", message: "Please Enter valid GST Number")
            return false
        }
        if GstCheck == false{
            createAlert(title: "Plasso", message: "Please Enter valid GST Number")
            return false
        }
        let name = tfComapanyName.text
        let cname = name?.uppercased()
        if companyName != cname{
            createAlert(title: "Plasso", message: "Please Enter valid Comapany Name")
            return false
        }
        
           return true
    }
    
    func validate() -> Bool{
        guard let company = tfComapanyName.text, !company.isBlank else{
            //createAlert(title: "plasso", message: "Please Enter Company Name")
            return false
        }
        guard let location = tfLocation.text, !location.isBlank else{
            //createAlert(title: "plasso", message: "Please Enter Location")
            return false
        }
        guard let Gst = tfGstNo.text, !Gst.isBlank else{
           // createAlert(title: "Plasso", message: "Please Enter GST Number")
            return false
        }
        if tfGstNo.text?.count ?? 0 < 15 {
           // createAlert(title: "Plasso", message: "Please Enter valid GST Number")
            return false
        }
        
        if checkBox == false{
            return false
        }
//        if GstCheck == false{
//            //createAlert(title: "Plasso", message: "Please Enter valid GST Number")
//            return false
//        }
//        let name = tfComapanyName.text
//        let cname = name?.uppercased()
//        if companyName != cname{
//            createAlert(title: "Plasso", message: "Please Enter valid Comapany Name")
//            return false
//        }
        
           return true
    }
    
    
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
            let maxLength = 15
            let currentString: NSString = (tfGstNo.text ?? "") as NSString
            let newString: NSString =
                currentString.replacingCharacters(in: range, with: string) as NSString
        if tfGstNo.text?.count ?? 0 == 15 {
            get_data_from_url()
        }
        if tfComapanyName.text?.count == 0{
            nextBtn.backgroundColor = #colorLiteral(red: 0.4196078431, green: 0.7176470588, blue: 0.3098039216, alpha: 1)
              }
              else
             {
              self.nextBtn.backgroundColor = #colorLiteral(red: 0.4392156863, green: 0.4392156863, blue: 0.4392156863, alpha: 1)
              }
            return newString.length <= maxLength
        }
        //return true
    func textFieldDidEndEditing(_ textField: UITextField) {
        if (textField == tfGstNo){
            if valid(){
                get_data_from_url()
            }
        }
    }
    func valid() -> Bool{
        guard let Gst = tfGstNo.text, !Gst.isBlank else{
            //createAlert(title: "Plasso", message: "Enter GST Number")
            return false
        }
        if tfGstNo.text?.count ?? 0 < 15 {
            //createAlert(title: "Plasso", message: "Please Enter valid GST Number")
            return false
        }
        return true
    }
    
}


extension SetupProfile2VC{
    func initSetup(){
       // tfComapanyName.delegate = self
        tfGstNo.delegate = self
//        tfPanNo.delegate = self
//        tfLocation.delegate = self
        
        
        
        
    }
}




extension SetupProfile2VC {
    func get_data_from_url()
    {
        let urlString = "https://appyflow.in/api/verifyGST?gstNo=\(tfGstNo.text ?? "")&key_secret=Wyw3af2fKHUtbfFBziOyv4XZIVR2"
        Alamofire.request(urlString, method: .get, parameters: [:], encoding: URLEncoding.httpBody, headers: nil).responseJSON { (resposeData) in
            print(resposeData.result.value as Any)
            if let responseDict : NSDictionary = resposeData.result.value as? NSDictionary{
                let error = responseDict.value(forKey: "error") ?? 0
                let message = responseDict.value(forKey: "message") ?? ""
                let contentInfo = responseDict.value(forKey: "taxpayerInfo") as? NSDictionary
                print("contentInfo:---->",contentInfo)
                let contentDict = contentInfo
                self.Cname = contentInfo?["tradeNam"] as? String ?? ""
                self.tfComapanyName.text = self.Cname
                self.companyName = self.Cname.uppercased()
                self.pan = contentInfo?["panNo"] as? String ?? ""
                self.GstCheck = true
                
                if error as? Int == 1{
                   // self.createAlert(title: "Plasso", message: "Enter Valid Gst Number" as! String)
                    self.GstCheck = false
                    
                }
                
            }
        }
    }
}


extension SetupProfile2VC {
    func check(){
    if validate(){
      nextBtn.backgroundColor = #colorLiteral(red: 0.4196078431, green: 0.7176470588, blue: 0.3098039216, alpha: 1)
        }
        else
       {
        self.nextBtn.backgroundColor = #colorLiteral(red: 0.4392156863, green: 0.4392156863, blue: 0.4392156863, alpha: 1)
        }
    }
}
extension SetupProfile2VC: DataSet{
    func sendData(myData: String) {
        tfLocation.text = myData
    }
}
