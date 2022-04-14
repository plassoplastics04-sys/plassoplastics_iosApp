//
//  ContactUsVC.swift
//  Plasso_Plastics
//
//  Created by Admin on 17/01/22.
//

import UIKit
import IBAnimatable

class ContactUsVC: UIViewController {
    
//MARK: - Outlet's
    @IBOutlet weak var tfQuery: AnimatableTextView!
    @IBOutlet weak var tfEmail: AnimatableTextField!
    @IBOutlet weak var tfNumber: AnimatableTextField!
    @IBOutlet weak var tfNAme: AnimatableTextField!

//MARK: - Property's
    var num = Int()
    var Details : profiledetail?
    
//MARK: - View Life Cycle
    override func viewDidLoad() {
        super.viewDidLoad()
        initSetup()
        hitApi()
    }
    
 //MARK: - Action's
    @IBAction func btnBack(_ sender: Any) {
        popup()
    }
    @IBAction func btnCall(_ sender: Any) {
        let app = UIApplication.shared
        let number = URL(string: "tel://\(num)")
        if app.canOpenURL(number!){
            app.open(number! )
        }
    }
    
    @IBAction func btnSubmit(_ sender: Any) {
        if validation(){
        Api()
        }
    }
}


//MARK: - Extension Api
extension ContactUsVC{
    func hitApi(){
        AuthenticationViewModel.shared.Call(){ [unowned self]
            data  in
            print(data)
            switch data{
            case .success(let order , let code):
                num = order?.mobile_no ?? 0
                break
            case .failure(_):
                break
            }
        }
    }
    
    func Api(){
        AuthenticationViewModel.shared.ContactUs(Query: tfQuery.text){
            [unowned self] data in
            switch data{
            case .success(let order , let code):
                let alertView = UIAlertController(title: "Plasso", message: "Your query submitted successfully !", preferredStyle: .alert)
                let action = UIAlertAction(title: "OK", style: .cancel, handler: { (alert) in
                    self.popup()
                })
                alertView.addAction(action)
                self.present(alertView, animated: true, completion: nil)
                break
            case .failure(_):
                break
            }
        }
    }
    
    
    func initSetup(){
        tfNAme.text = Details?.name
        tfEmail.text = Details?.email
        tfQuery.delegate = self
        tfNumber.text = String(Details?.mobile_no ?? 0)
        tfEmail.isUserInteractionEnabled = false
        tfNAme.isUserInteractionEnabled = false
        tfNumber.isUserInteractionEnabled = false
    }
}
//MARK: - Extension Text View Delegate
extension ContactUsVC: UITextViewDelegate
{
    func textView(_ textView: UITextView, shouldChangeTextIn range: NSRange, replacementText text: String) -> Bool {
        let maxLength = 300
        let currentString: NSString = (textView.text ?? "") as NSString
        let newString: NSString = currentString.replacingCharacters(in: range, with: text) as NSString
        
       //currentString.replacingCharacters(in: range, with: string) as NSString
        return newString.length <= maxLength
}
    
    func validation ()-> Bool
    {
        if(tfQuery.text?.count == 0){
            createAlert(title: "plasso", message: "Please Enter query")
            return false
        }
        return true
    }
}
