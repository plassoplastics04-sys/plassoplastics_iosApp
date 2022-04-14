//
//  LoginVc.swift
//  Plasso_Plastics
//
//  Created by Admin on 11/01/22.
//

import UIKit
import IQKeyboardManagerSwift

class LoginVc: UIViewController {

    @IBOutlet weak var viewBack: UIView!
    @IBOutlet weak var tfNumber: UITextField!
    @IBOutlet weak var sendCode: UIButton!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        tfNumber.delegate = self
        // Do any additional setup after loading the view.
    }
    
    override func viewWillLayoutSubviews() {
        self.sendCode.layer.cornerRadius = 16
        self.viewBack.layer.borderWidth = 0.6
        viewBack.layer.borderColor = UIColor.init(red: 112/255, green: 112/255, blue: 112/255, alpha: 0.44).cgColor
        self.tfNumber.keyboardType = .numberPad
        if tfNumber.text?.count == 10
        {
        self.sendCode.backgroundColor = #colorLiteral(red: 0.3411764801, green: 0.6235294342, blue: 0.1686274558, alpha: 1)
        }
        else
        {
        self.sendCode.backgroundColor = #colorLiteral(red: 0.4392156863, green: 0.4392156863, blue: 0.4392156863, alpha: 1)
        }
    }
    
    
    @IBAction func btnSndCode(_ sender: Any) {
        if validation(){
        AuthenticationViewModel.shared.Verify( mobile_no: Int(tfNumber.text ?? "")){ [unowned self] data  in
            switch data{
            case .success(let data, let code):
                Request.shared.number = Int(tfNumber.text ?? "") 
                let vc = self.storyboard?.instantiateViewController(withIdentifier: "OTPVc") as! OTPVc
                vc.MobileNumber = tfNumber.text!
                self.navigationController?.pushViewController(vc, animated: true)
                break
            case .failure(let error):
                break
            }
        }
            
        }
    }
    
    @IBAction func btnBack(_ sender: Any) {
        popup()
    }
}


extension LoginVc: UITextFieldDelegate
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
        if(tfNumber.text?.count == 0){
        createAlert(title: "plasso", message: "Please Enter Number")
        return false
    }
    guard let number = tfNumber.text , Int(number) ?? 0 / 2 != 0 else
    {
        createAlert(title: "plasso", message: "Please Enter Number")
        return false
        }
        guard let number = tfNumber.text, Int(number.count) >= 10 else
        {
            createAlert(title: "plasso", message: "Enter Valid Number")
            return false
        }
        
  return true
}
}



