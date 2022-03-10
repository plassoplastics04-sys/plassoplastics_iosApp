//
//  AboutUsVC.swift
//  Plasso_Plastics
//
//  Created by Admin on 17/01/22.
//

import UIKit
import WebKit

class AboutUsVC: UIViewController {

    var SetValue = Int()
    var SetData : CMS?
    
    @IBOutlet weak var topImg: NSLayoutConstraint!
    @IBOutlet weak var heightImg: NSLayoutConstraint!
    @IBOutlet weak var imgView: UIImageView!
    @IBOutlet weak var LblName: UILabel!
    @IBOutlet weak var webView: WKWebView!
    @IBOutlet weak var lblDate: UILabel!
    @IBOutlet weak var topWeb: NSLayoutConstraint!
    override func viewDidLoad() {
        super.viewDidLoad()
        hitApi()
        // Do any additional setup after loading the view.
    }
    
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(true)
        if SetValue == 1{
            LblName.text = "About us"
        } else if SetValue == 2{
            heightImg.constant = 0.1
            topImg.constant = 1
            LblName.text = "Privacy Policy"
        } else if SetValue == 3{
            heightImg.constant = 0.1
            topImg.constant = 1
            LblName.text = "Terms & Conditions"
        }
    }
    
    @IBAction func btnBack(_ sender: Any) {
        popup()
    }
    
    

}


extension AboutUsVC{
    func hitApi(){
        AuthenticationViewModel.shared.AboutUs(Type: 1, Content_type: SetValue){
            [unowned self] data in
            switch data{
            case .success(let data , let code):
                SetData = data
                
                
                DataSet()
                break
            case .failure(_):
                break
            }
        }
    }
    
    func DataSet(){
        webView.loadHTMLString(SetData?.content ?? "", baseURL: nil)
        lblDate.text  = "\("Last update on") \(SetData?.updated_on ?? "")" ?? ""
    }
}
