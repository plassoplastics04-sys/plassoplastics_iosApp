
import UIKit
import IBAnimatable
import Alamofire

class SignUpBussinessDetails: UIViewController {
    
    @IBOutlet weak var lblTop: UILabel!
    @IBOutlet weak var txtCompanyName: AnimatableTextField!
    @IBOutlet weak var nextbtn: AnimatableButton!
    @IBOutlet weak var txtLocation: AnimatableTextField!
    @IBOutlet weak var txtGst: AnimatableTextField!
    @IBOutlet weak var txtPan: AnimatableTextField!
    @IBOutlet weak var imfhoverPan: UIImageView!
    @IBOutlet weak var imghovergst: UIImageView!
    
    
    var Cname = String()
    var pan = String()
    var name = String()
    var email = String()
    var message = String()
    var error = Int()
    var iconClick = true
    var clickIcon = true
    
    override func viewDidLoad() {
        super.viewDidLoad()
      
        LocationManager.shared.startUpdating()
        initSetup()
        imghovergst.isHidden = true
        imfhoverPan.isHidden = true
    
        //self.setui()
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(true)
        
    }
    
    @IBAction func btnGstInfo(_ sender: Any) {
       createAlert(title: "Plasso", message: "This is not mandatory at the time of enrolment but with in one month you have to supplied this information otherwise you can not trade on this app.")
        
    }
    
    @IBAction func btnpaninfo(_ sender: Any) {
       createAlert(title: "Plaaso", message: "This is not mandatory at the time of enrolment but withing one month you have to supplied this information otherwise you can not trade on this app.")
    }
    
    
    @IBAction func back_tap(_ sender: Any)
    {
        
        self.navigationController?.popViewController(animated: true)
    }
    
    @IBAction func btnLocation(_ sender: Any) {
        let vc = AppStoryboard.Main.instance.instantiateViewController(withIdentifier: "MapgetVC") as! MapgetVC
        vc.delegate = self
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    @IBAction func next_tap(_ sender: Any) {
        if validation(){
            AuthenticationViewModel.shared.Signup(comapanyName: txtCompanyName.text, panNo: txtPan.text, gstNo: txtGst.text){ [unowned self] data  in
                switch data{
                case .success(let data, let code):
                    let vc = AppStoryboard.Main.instance.instantiateViewController(withIdentifier: "Welcomevc") as? Welcomevc
                    self.navigationController?.pushViewController(vc!, animated: true)
                    break
                case .failure(let error):
                    break
                }
            }
        }
    }
    
}


extension SignUpBussinessDetails: UITextFieldDelegate
{
    func validation() -> Bool{
        guard let company = txtCompanyName.text, !company.isBlank else{
            createAlert(title: "Plasso", message: "Enter Company Name")
            
            return false
        }
        guard let location = txtLocation.text, !location.isBlank else{
            createAlert(title: "Plasso", message: "Enter Location")
            return false
        }
        if(txtGst.text == ""){
            return true
        }
        else{
            if (txtPan.text != pan){
                createAlert(title: "Plasso", message: "Enter Valid Pan")
                return false
            }
            else if(txtCompanyName.text != Cname) {
                createAlert(title: "Plasso", message: "Enter Valid Comapany Name")
                return false

            }
            else{
                return true
            }
        }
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
            //createAlert(title: "Plasso", message: "Enter Correct GST Number")
            return false
        }
   return true
    }
}




extension SignUpBussinessDetails{
    func initSetup(){
        txtCompanyName.delegate = self
        txtGst.delegate = self
        txtPan.delegate = self
        txtLocation.delegate = self
    }
}

extension SignUpBussinessDetails: CallBack{
    func sendData(myData: String) {
        txtLocation.text = myData
    }
}



extension SignUpBussinessDetails {
    func get_data_from_url()
     {
         let urlString = "https://appyflow.in/api/verifyGST?gstNo=\(txtGst.text ?? "")&key_secret=Wyw3af2fKHUtbfFBziOyv4XZIVR2"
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
                         self.pan = contentInfo?["panNo"] as? String ?? ""
                     
                     if error as? Int == 1{
                         self.createAlert(title: "Plasso", message: message as! String)
                     }
                     
                 }
                 }
             }
        
}

