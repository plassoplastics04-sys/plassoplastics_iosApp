//
//  EditProfileViewController.swift
//  Plasso_Plastics
//
//  Created by Admin on 27/01/22.
//

import UIKit
import IBAnimatable

class EditProfileViewController: UIViewController {

    
    
    
    @IBOutlet weak var tfName: UITextField!
    @IBOutlet weak var tfNumber: AnimatableTextField!
    @IBOutlet weak var tfComapnyName: UITextField!
    @IBOutlet weak var tfEmail: UITextField!
    @IBOutlet weak var tfPan: UITextField!
    @IBOutlet weak var tfGst: UITextField!
    @IBOutlet weak var imgView: UIImageView!
    @IBOutlet weak var viewTopBack: UIView!
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        initSetup()
        // Do any additional setup after loading the view.
    }
    

    @IBAction func btnAddimage(_ sender: Any) {
    }
    
    @IBAction func btnBack(_ sender: Any) {
        popup()
    }
    
    @IBAction func btnSaveChanges(_ sender: Any) {
    }
}

extension EditProfileViewController{
    func initSetup(){
        tfName.layer.borderWidth = 1
        tfComapnyName.layer.borderWidth = 1
        tfEmail.layer.borderWidth = 1
        tfPan.layer.borderWidth = 1
        tfGst.layer.borderWidth = 1
        tfName.layer.cornerRadius = 12
        tfComapnyName.layer.cornerRadius = 12
        tfEmail.layer.cornerRadius = 12
        tfPan.layer.cornerRadius = 12
        tfGst.layer.cornerRadius = 12
        
        tfName.layer.borderColor = UIColor.init(red: 112/255, green: 112/255, blue: 112/255, alpha: 0.44).cgColor
        tfComapnyName.layer.borderColor = UIColor.init(red: 112/255, green: 112/255, blue: 112/255, alpha: 0.44).cgColor
        tfPan.layer.borderColor = UIColor.init(red: 112/255, green: 112/255, blue: 112/255, alpha: 0.44).cgColor
        tfEmail.layer.borderColor = UIColor.init(red: 112/255, green: 112/255, blue: 112/255, alpha: 0.44).cgColor
        tfGst.layer.borderColor = UIColor.init(red: 112/255, green: 112/255, blue: 112/255, alpha: 0.44).cgColor
        
        
    }
}
