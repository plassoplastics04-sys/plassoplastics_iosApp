//
//  ContactUsViewController.swift
//  Plasso_Plastics
//
//  Created by Admin on 27/01/22.
//

import UIKit
import IBAnimatable


class ContactUsViewController: UIViewController {

    var Details : profiledetail?
    
    
    @IBOutlet weak var tfName: AnimatableTextField!
    @IBOutlet weak var tfNumber: AnimatableTextField!
    
    @IBOutlet weak var txtViewQuery: AnimatableTextView!
    @IBOutlet weak var tfMail: AnimatableTextField!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        initSetup()
        // Do any additional setup after loading the view.
    }
    

    @IBAction func btnSubmit(_ sender: Any) {
        
    }
    

}



extension ContactUsViewController{
    func initSetup(){
        tfName.text = Details?.name
        tfMail.text = Details?.email
        txtViewQuery.delegate = self
        tfNumber.text = String(Details?.mobile_no ?? 0)
        tfMail.isUserInteractionEnabled = false
        tfName.isUserInteractionEnabled = false
        tfNumber.isUserInteractionEnabled = false
    }
}


extension ContactUsViewController: UITextViewDelegate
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
        if(txtViewQuery.text?.count == 0){
            createAlert(title: "plasso", message: "Please Enter query")
            return false
        }
        return true
    }
}
