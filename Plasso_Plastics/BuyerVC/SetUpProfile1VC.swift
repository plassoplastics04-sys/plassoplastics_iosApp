//
//  SetUpProfile1VC.swift
//  Plasso_Plastics
//
//  Created by Admin on 27/01/22.
//

import UIKit

class SetUpProfile1VC: UIViewController {

    @IBOutlet weak var EmailView: UIView!
    @IBOutlet weak var nameView: UIView!
    @IBOutlet weak var tfEmail: UITextField!
    @IBOutlet weak var tfName: UITextField!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        tfName.delegate = self
        Border()
        setui()
}
    
    @IBAction func btnNext(_ sender: Any) {
        Request.shared.name = tfName.text
        Request.shared.email = tfEmail.text
        let vc = self.storyboard?.instantiateViewController(withIdentifier: "SetupProfile2VC") as! SetupProfile2VC
          self.navigationController?.pushViewController(vc, animated: true)
    }
    
    @IBAction func btnBack(_ sender: Any) {
        let vc = self.storyboard?.instantiateViewController(withIdentifier: "LoginVc") as! LoginVc
        navigationController?.popToViewController(vc, animated: true)
    }
    

}

extension SetUpProfile1VC {
    func Border(){
        EmailView.layer.borderWidth = 0.6
        EmailView.layer.borderColor = UIColor.black.cgColor
        nameView.layer.borderWidth = 0.6
        nameView.layer.borderColor = UIColor.black.cgColor
    }
    func  setui()
    {
        self.EmailView.layer.cornerRadius = 12
        self.nameView.layer.cornerRadius = 12
        self.tfName.textColor = #colorLiteral(red: 0, green: 0, blue: 0, alpha: 1)
        self.tfEmail.textColor = #colorLiteral(red: 0, green: 0, blue: 0, alpha: 1)
        self.tfName.delegate = self
        self.tfEmail.delegate = self

        
    }
    
}


extension SetUpProfile1VC: UISearchTextFieldDelegate
{
    func textFieldShouldClear(_ textField: UITextField) -> Bool {
        print("text cleared")
        //do few custom activities here
        return true
      }
    
    internal func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        textField.resignFirstResponder()
        return true
    }
    
    func validation() -> Bool{
        guard let name = tfName.text, !name.isBlank else{
            createAlert(title: "Plasso", message: "Please Enter Name")
            return false
        }
        guard let email = tfEmail.text, !email.isBlank else{
            createAlert(title: "Plasso", message:"Please Enter Email")
            return false
        }
        if !tfEmail.text!.isValidEmail{
            createAlert(title: "Plasso", message: "Please Enter Valid Email")
            return false
        }
      
        return true
    }
    
  
}

extension SetUpProfile1VC: UITextFieldDelegate{
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
          if textField == tfName {
                      let allowedCharacters = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz "
                      let allowedCharacterSet = CharacterSet(charactersIn: allowedCharacters)
                      let typedCharacterSet = CharacterSet(charactersIn: string)
                      let alphabet = allowedCharacterSet.isSuperset(of: typedCharacterSet)
                      if alphabet == false{
                         createAlert(title: "Plasso", message: "Name should not contain special characters & number")
                          
                      }
                      return alphabet


            }
          return true
        }
}
