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
    
    var num = "9876787678"
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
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
         //   app.openURL(number)
    }
    
    @IBAction func btnSubmit(_ sender: Any) {
    }
}
