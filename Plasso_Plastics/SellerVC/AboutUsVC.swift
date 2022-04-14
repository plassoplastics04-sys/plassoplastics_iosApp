//
//  AboutUsVC.swift
//  Plasso_Plastics
//
//  Created by Admin on 17/01/22.
//

import UIKit
import WebKit

class AboutUsVC: UIViewController {

//MARK: - Outlet's
    @IBOutlet weak var topImg: NSLayoutConstraint!
    @IBOutlet weak var heightImg: NSLayoutConstraint!
    @IBOutlet weak var imgView: UIImageView!
    @IBOutlet weak var LblName: UILabel!
    @IBOutlet weak var webView: WKWebView!
    @IBOutlet weak var lblDate: UILabel!
    @IBOutlet weak var topWeb: NSLayoutConstraint!
    
//MARK: - Property
        var SetValue = Int()
        var SetData : CMS?
//MARK: - View Life Cycle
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
   //MARK: - Action's
    @IBAction func btnBack(_ sender: Any) {
        popup()
    }
    
    

}

//MARK: - Extension Api
extension AboutUsVC{
    func hitApi(){
        AuthenticationViewModel.shared.AboutUs(Type: 1, Content_type: SetValue){
            [unowned self] data in
            switch data{
            case .success(let data , _):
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
        lblDate.text  = "\("Last update on") \(SetData?.updated_on ?? "")"
    }
}
