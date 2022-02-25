//
//  ContactUsViewController.swift
//  Plasso_Plastics
//
//  Created by Admin on 27/01/22.
//

import UIKit
import IBAnimatable


class ContactUsViewController: UIViewController {

    @IBOutlet weak var tfName: AnimatableTextField!
    @IBOutlet weak var tfNumber: AnimatableTextField!
    
    @IBOutlet weak var txtViewQuery: AnimatableTextView!
    @IBOutlet weak var tfMail: AnimatableTextField!
    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }
    

    @IBAction func btnSubmit(_ sender: Any) {
    }
    

}
