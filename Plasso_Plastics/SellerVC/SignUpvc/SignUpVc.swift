//
//  SignUpVc.swift
//  Plasso_Plastics
//
//  Created by Pawan Kumar on 11/09/21.
//

import UIKit
import IQKeyboardManagerSwift

class SignUpVc: UIViewController {
    
//MARK: - Outlet's
    @IBOutlet weak var nameView: UIView!
    @IBOutlet weak var emailView: UIView!
    @IBOutlet weak var nametxt: UITextField!
    @IBOutlet weak var emailtxt: UITextField!
    @IBOutlet weak var nextBtn: UIButton!
    
    
//MARK: - View life Cycle
override func viewDidLoad() {
        super.viewDidLoad()
        self.setui()
        nametxt.delegate = self
        Border()

    }
    override func viewWillAppear(_ animated: Bool) {
        self.nametxt.text = ""
        self.emailtxt.text = ""
    }
    
    override func viewDidLayoutSubviews() {
        if valid(){
      nextBtn.backgroundColor = #colorLiteral(red: 0.4196078431, green: 0.7176470588, blue: 0.3098039216, alpha: 1)
        }
        else
       {
        self.nextBtn.backgroundColor = #colorLiteral(red: 0.4392156863, green: 0.4392156863, blue: 0.4392156863, alpha: 1)
        }
    }
//MARK: - Action's
    @IBAction func nextStep_tap (_sender:UIButton)
    {
        if validation()
        {
            Request.shared.name = nametxt.text
            Request.shared.email = emailtxt.text
            let vc = AppStoryboard.Main.instance.instantiateViewController(withIdentifier: "SignUpBussinessDetails") as! SignUpBussinessDetails
           // vc.name = nametxt.text ?? ""
           //vc.email = emailtxt.text ?? ""
            self.navigationController?.pushViewController(vc, animated: true)
        }
    }
    
    @IBAction func back_tap (_sender:UIButton)
    {
        popup()
//        let story = UIStoryboard(name: "Main", bundle:nil)
//        let vc = story.instantiateViewController(withIdentifier: "Getstartedvc") as! Getstartedvc
//        navigationController?.setViewControllers([vc], animated: false)
    }
    
//MARK: - Initial Setup
private func  setui()
    {
        self.emailView.layer.cornerRadius = 12
        self.nameView.layer.cornerRadius = 12
        self.nametxt.textColor = #colorLiteral(red: 0, green: 0, blue: 0, alpha: 1)
        self.emailtxt.textColor = #colorLiteral(red: 0, green: 0, blue: 0, alpha: 1)
        self.nametxt.delegate = self
        self.emailtxt.delegate = self
    }
}
//MARK: - Extension Validation
extension SignUpVc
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
        guard let name = nametxt.text, !name.isBlank else{
            createAlert(title: "Plasso", message: "Please Enter name")
            return false
        }
        guard let email = emailtxt.text, !email.isBlank else{
            createAlert(title: "Plasso", message: "Please Enter Email")
            return false
        }
        guard isValidEmail(testStr: emailtxt.text!) else{
            createAlert(title: "Plasso", message: "Please Enter valid Email")
            return false
        }
//        if !emailtxt.text!.isValidEmail{
//           createAlert(title: "Plasso", message: "Please Enter valid Email")
//            return false
//        }
        return true
    }
    
    
    func valid() -> Bool{
        guard let name = nametxt.text, !name.isBlank else{
          //  createAlert(title: "Plasso", message: "Please Enter name")
            return false
        }
        guard let email = emailtxt.text, !email.isBlank else{
            //createAlert(title: "Plasso", message: "Please Enter Email")
            return false
        }
        if !emailtxt.text!.isValidEmail{
          // createAlert(title: "Plasso", message: "Please Enter valid Email")
            return false
        }
        if nametxt.text?.count == 0{
            return false
        }

      
        return true
    }
    
  
}


extension SignUpVc{
    func Border(){
    

        emailView.layer.borderWidth = 0.6
        emailView.layer.borderColor = UIColor.black.cgColor

        nameView.layer.borderWidth = 0.6
        nameView.layer.borderColor = UIColor.black.cgColor

      
        
    }
}

//MARK: - Extension TextField Delegate
extension SignUpVc: UITextFieldDelegate{
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
          if textField == nametxt {
                      let allowedCharacters = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz "
                      let allowedCharacterSet = CharacterSet(charactersIn: allowedCharacters)
                      let typedCharacterSet = CharacterSet(charactersIn: string)
                      let alphabet = allowedCharacterSet.isSuperset(of: typedCharacterSet)
                      if alphabet == false{
                          let abc =  nametxt.text
                          nametxt.text = abc
                         createAlert(title: "Plasso", message: "Name should not contain special characters & number")
                      }
              if nametxt.text?.count == 0{
                  nextBtn.backgroundColor = #colorLiteral(red: 0.4196078431, green: 0.7176470588, blue: 0.3098039216, alpha: 1)
                    }
                    else
                   {
                    self.nextBtn.backgroundColor = #colorLiteral(red: 0.4392156863, green: 0.4392156863, blue: 0.4392156863, alpha: 1)
                    }
                      return alphabet


            }
          return true
        }
}
