
import UIKit
import Photos
import Alamofire
import IBAnimatable

class EditProfileVc: UIViewController {
    

    var Details : profiledetail?
    @IBOutlet weak var ViewTop: UIView!
    @IBOutlet weak var txtFldname: UITextField!
    @IBOutlet weak var txtFldPhone: AnimatableTextField!
    @IBOutlet weak var txtFldCompanyName: UITextField!
    @IBOutlet weak var txtFldEmail: UITextField!
  //  @IBOutlet weak var txtFldCompanyPAn: UITextField!
    @IBOutlet weak var txtFldGST: UITextField!
    @IBOutlet weak var lblName: UILabel!
    @IBOutlet weak var lblPhone: UILabel!
    @IBOutlet weak var lblCompanyNAme: UILabel!
    @IBOutlet weak var lblEmail: UILabel!
    @IBOutlet weak var lblGstNumber: UILabel!
    @IBOutlet weak var imgView: UIImageView!
    
    private lazy var imagePicker = ImagePicker(presentationController: self, delegate: self)
    
    var GstCheck = false
    var Cname = String()
    var pan = String()
    var FCompany = String()
    var Getimage : UIImage?

    override func viewDidLoad() {
        super.viewDidLoad()
        initSetup()
        txtFldGST.delegate = self
        txtFldPhone.isUserInteractionEnabled = false
        imgView.layer.cornerRadius = 65
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(false)
        if valid(){
        get_data_from_url()
        }
    }
    
    
    @IBAction func btnImage(_ sender: Any) {
        imagePicker.present(from:view)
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

extension EditProfileVc{
    func initSetup(){
        txtFldname.text = Details?.name
        txtFldPhone.text = String(Details?.mobile_no ?? 0)
        txtFldEmail.text = Details?.email
        txtFldCompanyName.text = Details?.company_name
      //  txtFldCompanyPAn.text = Details?.pan_no
        txtFldGST.text = Details?.gst_no
        imgView.kf.setImage(with: URL(string: "\(Details?.image ?? "")"), placeholder: nil, options: nil)
    }
}


extension EditProfileVc: ImagePickerDelegate{
    func didSelect(image: UIImage?) {
        self.imgView.image = image
        Getimage = image
        
    }

}
extension EditProfileVc{
    func editApi(){
        ProfileViewModel.shared.editProfileS(name: txtFldname.text, email: txtFldEmail.text, number: txtFldPhone.text, gstno: txtFldGST.text, companyName: txtFldCompanyName.text, profile: Getimage){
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
extension EditProfileVc{
func validation() -> Bool{
   
    guard let name = txtFldname.text, !name.isBlank else{
        createAlert(title: "Plasso", message: "Enter Name")
        
        return false
    }
    guard let email = txtFldEmail.text, !email.isBlank else{
        createAlert(title: "Plasso", message: "Enter Email")
        return false
    }
    
    if !txtFldEmail.text!.isValidEmail{
       createAlert(title: "Plasso", message: "Please Enter valid Email")
        return false
    }
    guard let companyName = txtFldCompanyName.text, !companyName.isBlank else{
        createAlert(title: "Plasso", message: "Enter Company Name")
        
        return false
    }
    
    guard let Gst = txtFldGST.text, !Gst.isBlank else{
        createAlert(title: "Plasso", message: "Please Enter GST Number")
        return false
    }
    if txtFldGST.text?.count ?? 0 < 15 {
        createAlert(title: "Plasso", message: "Please Enter valid GST Number")
        return false
    }
    if GstCheck == false{
        createAlert(title: "Plasso", message: "Please Enter valid GST Number")
        return false
    }
    let Cname = txtFldCompanyName.text
    let cname = Cname?.uppercased()
    if FCompany != cname{
        createAlert(title: "Plasso", message: "Please Enter valid Comapany Name")
        return false
    }
    

    return true
}
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
            let maxLength = 15
            let currentString: NSString = (txtFldGST.text ?? "") as NSString
            let newString: NSString =
                currentString.replacingCharacters(in: range, with: string) as NSString
        
        if txtFldGST.text?.count ?? 0 == 15 {
            get_data_from_url()
        }
            return newString.length <= maxLength
        }
  
}

extension EditProfileVc {
    func get_data_from_url()
     {
         let urlString = "https://appyflow.in/api/verifyGST?gstNo=\(txtFldGST.text ?? "")&key_secret=Wyw3af2fKHUtbfFBziOyv4XZIVR2"
             Alamofire.request(urlString, method: .get, parameters: [:], encoding: URLEncoding.httpBody, headers: nil).responseJSON { (resposeData) in

                 print(resposeData.result.value as Any)

                 if let responseDict : NSDictionary = resposeData.result.value as? NSDictionary{

                     let error = responseDict.value(forKey: "error") ?? 0
                     let message = responseDict.value(forKey: "message") ?? ""
                        let contentInfo = responseDict.value(forKey: "taxpayerInfo") as? NSDictionary
                         print("contentInfo:---->",contentInfo)
                         let contentDict = contentInfo
                        // print(contentInfo?["lgnm"])
                         self.Cname = contentInfo?["lgnm"] as? String ?? ""
                     self.FCompany = self.Cname.uppercased()
                         self.pan = contentInfo?["panNo"] as? String ?? ""
                         self.GstCheck = true
                     
                     if error as? Int == 1{
                         self.createAlert(title: "Plasso", message: message as! String)
                         self.GstCheck = false
                     }

                 }
                 }
             }

}

extension EditProfileVc: UITextFieldDelegate
{
func textFieldDidEndEditing(_ textField: UITextField) {
    if (textField == txtFldGST){
        if valid(){
        get_data_from_url()
        }
}
    
}
}
extension EditProfileVc{
    func valid() -> Bool{
            guard let Gst = txtFldGST.text, !Gst.isBlank else{
                //createAlert(title: "Plasso", message: "Enter Correct GST Number")
                return false
            }
            if txtFldGST.text?.count ?? 0 < 15 {
               // createAlert(title: "Plasso", message: "Please Enter valid GST Number")
                return false
            }
       return true
        }

    }



