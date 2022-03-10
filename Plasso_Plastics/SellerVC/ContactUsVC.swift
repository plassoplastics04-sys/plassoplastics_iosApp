//
//  ContactUsVC.swift
//  Plasso_Plastics
//
//  Created by Admin on 17/01/22.
//

import UIKit
import IBAnimatable

class ContactUsVC: UIViewController {
    
    
    @IBOutlet weak var tfQuery: AnimatableTextView!
    @IBOutlet weak var tfEmail: AnimatableTextField!
    @IBOutlet weak var tfNumber: AnimatableTextField!
    @IBOutlet weak var tfNAme: AnimatableTextField!
    
    var num = Int()
    var Details : profiledetail?
    override func viewDidLoad() {
        super.viewDidLoad()
        initSetup()
        hitApi()
    }
    
    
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
        Api()

    }
}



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
                createAlert(title: "Plasso", message: "Your query submitted successfully !")
                tfQuery.resignFirstResponder()
                tfQuery.text = ""
                break
            case .failure(_):
                break
            }
        }
    }
    
    
    func initSetup(){
        tfNAme.text = Details?.name
        tfEmail.text = Details?.email
        tfNumber.text = String(Details?.mobile_no ?? 0)
        tfEmail.isUserInteractionEnabled = false
        tfNAme.isUserInteractionEnabled = false
        tfNumber.isUserInteractionEnabled = false
    }
}
