
import UIKit
import IBAnimatable
import Alamofire
import CoreLocation
import IQKeyboardManagerSwift


class SignUpBussinessDetails: UIViewController {

//MARK: - Outlet's
    @IBOutlet weak var lblTop: UILabel!
    @IBOutlet weak var txtCompanyName: AnimatableTextField!
    @IBOutlet weak var nextbtn: AnimatableButton!
    @IBOutlet weak var txtLocation: AnimatableTextField!
    @IBOutlet weak var txtGst: AnimatableTextField!
    @IBOutlet weak var txtPan: AnimatableTextField!
    @IBOutlet weak var btnLoc: UIButton!
    @IBOutlet weak var nextBtn: AnimatableButton!
    @IBOutlet weak var checkBoxBtn: UIButton!
    @IBOutlet weak var lblTerms: UILabel!
    
    
//MARK: - Property's
    var Cname = String()
    var pan = String()
    var name = String()
    var email = String()
    var message = String()
    var error = Int()
    var iconClick = true
    var clickIcon = true
    var GstCheck = false
    var  companyName = String()
    var checkBox = false

//MARK: - View Life Cycle
    override func viewDidLoad() {
        super.viewDidLoad()
        //IQKeyboardManager.shared.enable = false
        btnLoc.isUserInteractionEnabled = true
        LocationManager.shared.startUpdating()
        initSetup()
        lblTerms.isUserInteractionEnabled = true
        let tap = UITapGestureRecognizer(target: self, action: #selector(handleTermTapped))
        tap.numberOfTapsRequired = 1
        lblTerms.addGestureRecognizer(tap)
        //self.setui()
    }
    
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(true)
        self.btnLoc.isUserInteractionEnabled = true
        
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
    
//MARK: - Action's
    @IBAction func back_tap(_ sender: Any)
    {
        
        self.navigationController?.popViewController(animated: true)
    }
    
    @IBAction func btnLocation(_ sender: Any) {
        
        if CLLocationManager.locationServicesEnabled() {
            
            switch CLLocationManager.authorizationStatus() {
                
            case .notDetermined, .restricted, .denied:
                createAlert(title: "Plasso", message: "Please Provide Location Permisson")
                break
            case .authorizedAlways, .authorizedWhenInUse:
                
                btnLoc.isUserInteractionEnabled = false
                let vc = AppStoryboard.Main.instance.instantiateViewController(withIdentifier: "MapgetVC") as! MapgetVC
                vc.delegate = self
                vc.callback = {
                    self.btnLoc.isUserInteractionEnabled = true
                }
                self.navigationController?.pushViewController(vc, animated: true)
                print("Access")
                break
            }
        } else {
            createAlert(title: "Plasso", message: "Please enable your Location")
        }
        
       
    }
    
    @IBAction func next_tap(_ sender: Any) {
        get_data_from_url()
        if validation(){
            AuthenticationViewModel.shared.Signup(comapanyName: txtCompanyName.text, panNo: txtPan.text, gstNo: txtGst.text){ [unowned self] data  in
                switch data{
                case .success(_, _):
                    let vc = AppStoryboard.Main.instance.instantiateViewController(withIdentifier: "Welcomevc") as? Welcomevc
                    self.navigationController?.pushViewController(vc!, animated: true)
                    break
                case .failure(_):
                    break
                }
            }
        }
    }
    
    @IBAction func btnCheckBox(_ sender: UIButton)
    {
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
    
    
}


//MARK: - Extension UITextFieldDelegate
extension SignUpBussinessDetails: UITextFieldDelegate
{
    func validation() -> Bool{
        guard let company = txtCompanyName.text, !company.isBlank else{
            createAlert(title: "Plasso", message: "Please Enter Company Name")
            
            return false
        }
        guard let location = txtLocation.text, !location.isBlank else{
            createAlert(title: "Plasso", message: "Please Enter Location")
            return false
        }
        
        guard let Gst = txtGst.text, !Gst.isBlank else{
            createAlert(title: "Plasso", message: "Please Enter GST Number")
            return false
        }
        if txtGst.text?.count ?? 0 < 15 {
            createAlert(title: "Plasso", message: "Please Enter valid GST Number")
            return false
        }
        if GstCheck == false{
            createAlert(title: "Plasso", message: "Please Enter valid GST Number")
            return false
        }
        let name = txtCompanyName.text
        let cname = name?.uppercased()
        if companyName != cname{
            createAlert(title: "Plasso", message: "Please Enter valid Comapany Name")
            return false
        }
        
    return true
        }
    
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
            let maxLength = 15
            let currentString: NSString = (txtGst.text ?? "") as NSString
            let newString: NSString =
                currentString.replacingCharacters(in: range, with: string) as NSString
        if txtGst.text?.count ?? 0 == 15 {
            get_data_from_url()
        }
        if txtCompanyName.text?.count == 0{
                nextBtn.backgroundColor = #colorLiteral(red: 0.4196078431, green: 0.7176470588, blue: 0.3098039216, alpha: 1)
              }
              else
             {
              self.nextBtn.backgroundColor = #colorLiteral(red: 0.4392156863, green: 0.4392156863, blue: 0.4392156863, alpha: 1)
              }
            return newString.length <= maxLength
        }

    
    func textFieldDidEndEditing(_ textField: UITextField) {
        if (textField == txtGst){
            if valid(){
            get_data_from_url()
            }
    }
    }
    func valid() -> Bool{
        guard let Gst = txtGst.text, !Gst.isBlank else{
            //createAlert(title: "Plasso", message: "Please Enter GST Number")
            return false
        }
        if txtGst.text?.count ?? 0 < 15 {
            //createAlert(title: "Plasso", message: "Please Enter valid GST Number")
            return false
        }
   return true
    }
    
    
    func validate() -> Bool{
        guard let company = txtCompanyName.text, !company.isBlank else{
            //createAlert(title: "Plasso", message: "Please Enter Company Name")
            
            return false
        }
        guard let location = txtLocation.text, !location.isBlank else{
            //createAlert(title: "Plasso", message: "Please Enter Location")
            return false
        }
        
        guard let Gst = txtGst.text, !Gst.isBlank else{
            //createAlert(title: "Plasso", message: "Please Enter GST Number")
            return false
        }
        if txtGst.text?.count ?? 0 < 15 {
            //createAlert(title: "Plasso", message: "Please Enter valid GST Number")
            return false
        }
        if txtCompanyName.text?.count == 0{
            return false
        }
//        if GstCheck == false{
//            //createAlert(title: "Plasso", message: "Please Enter valid GST Number")
//            return false
//        }
//        let name = txtCompanyName.text
//        let cname = name?.uppercased()
//        if companyName != cname{
//           // createAlert(title: "Plasso", message: "Please Enter valid Comapany Name")
//            return false
//        }
        if checkBox == false{
            return false
        }
        
    return true
        }
}



//MARK: - Extension
extension SignUpBussinessDetails{
    func initSetup(){
        //txtCompanyName.delegate = self
        txtGst.delegate = self
        //txtLocation.delegate = self
    }
}
//MARK: - Extension Protocol
extension SignUpBussinessDetails: CallBack{
    func sendData(myData: String) {
        txtLocation.text = myData
    }
}


//MARK: - GST Api
extension SignUpBussinessDetails {
    func get_data_from_url()
     {
         let urlString = "https://appyflow.in/api/verifyGST?gstNo=\(txtGst.text ?? "")&key_secret=Wyw3af2fKHUtbfFBziOyv4XZIVR2"
             Alamofire.request(urlString, method: .get , parameters: [:], encoding: URLEncoding.httpBody, headers: nil).responseJSON { (resposeData) in

                 print(resposeData.result.value as Any)
                 
                 if let responseDict : NSDictionary = resposeData.result.value as? NSDictionary{
                     
                     let error = responseDict.value(forKey: "error") ?? 0
                     let message = responseDict.value(forKey: "message") ?? ""
                        let contentInfo = responseDict.value(forKey: "taxpayerInfo") as? NSDictionary
                     print("contentInfo:---->",contentInfo ?? "")
                         let contentDict = contentInfo
                     
                         self.Cname = contentInfo?["tradeNam"] as? String ?? ""
                     self.txtCompanyName.text = self.Cname
                     self.companyName = self.Cname.uppercased()
                         self.pan = contentInfo?["panNo"] as? String ?? ""
                     self.GstCheck = true
                     
                     if error as? Int == 1{
                       //  self.createAlert(title: "Plasso", message: "Enter Valid Gst Number" as! String)
                         self.GstCheck = false
                     }
                 }
                 }
             }
        
}


extension SignUpBussinessDetails{
    func check(){
        if validate(){
              nextBtn.backgroundColor = #colorLiteral(red: 0.4196078431, green: 0.7176470588, blue: 0.3098039216, alpha: 1)
        }
        else
        {
            nextBtn.backgroundColor = #colorLiteral(red: 0.4392156863, green: 0.4392156863, blue: 0.4392156863, alpha: 1)
        }
    }
}
