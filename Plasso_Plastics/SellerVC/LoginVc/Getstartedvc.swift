
import UIKit
import  IQKeyboardManagerSwift
import Alamofire

class Getstartedvc: UIViewController {
    
    //MARK: - Outlet's
    @IBOutlet weak var mainview: UIView!
    @IBOutlet weak var txtmobile: UITextField!
    @IBOutlet weak var btnsendcode: UIButton!
    
    
    //MARK: - Property's
    var mobtxt = ""
    
    //MARK: - View Life Cycle
    override func viewDidLoad() {
        super.viewDidLoad()
        self.txtmobile.delegate = self
    }
    
    
    override func viewWillLayoutSubviews() {
        self.btnsendcode.layer.cornerRadius = 16
        self.mainview.layer.borderWidth = 0.6
        mainview.layer.borderColor = UIColor.init(red: 112/255, green: 112/255, blue: 112/255, alpha: 0.44).cgColor
        self.txtmobile.keyboardType = .numberPad
        if txtmobile.text?.count == 10
        {
            self.btnsendcode.backgroundColor = #colorLiteral(red: 0.3411764801, green: 0.6235294342, blue: 0.1686274558, alpha: 1)
        }
        else
        {
            self.btnsendcode.backgroundColor = #colorLiteral(red: 0.8039215803, green: 0.8039215803, blue: 0.8039215803, alpha: 1)
        }
    }
    
    //MARK: - Action's
    @IBAction func back_tap(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
    
    @IBAction func send_code (_ sender: UIButton) {
        if validation(){
            
            
        AuthenticationViewModel.shared.Verify(mobile_no: Int(txtmobile.text ?? "")){ [unowned self] data  in
            switch data{
            case .success(let data, let code):
                    

                Request.shared.number = Int(txtmobile.text ?? "")
                let vc = AppStoryboard.Main.instance.instantiateViewController(withIdentifier:"OtpVC") as? OtpVC
                vc?.mobtxt = txtmobile.text!
                self.navigationController?.pushViewController(vc!, animated: true)
                break
            case .failure(let error):
                break
            }
        }
            
        }
    }
}



//MARK: - Extension Text Field Delegate
extension Getstartedvc: UITextFieldDelegate
{
   func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        
        let maxLength = 10
        let currentString: NSString = (textField.text ?? "") as NSString
        let newString: NSString =
        currentString.replacingCharacters(in: range, with: string) as NSString
        return newString.length <= maxLength
    }
    func validation ()-> Bool
    {
        if(txtmobile.text?.count == 0){
            createAlert(title: "plasso", message: "Please Enter Number")
            return false
        }
        guard let number = txtmobile.text , Int(number) ?? 0 / 2 != 0 else
        {
            createAlert(title: "plasso", message: "Enter Valid Number")
            return false
        }
        guard let number = txtmobile.text, Int(number.count) >= 10 else
        {
            createAlert(title: "plasso", message: "Enter Valid Number")
            return false
        }
        return true
    }
}

