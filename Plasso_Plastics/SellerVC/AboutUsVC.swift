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
    
    @IBOutlet weak var LblName: UILabel!
    @IBOutlet weak var webView: WKWebView!
    @IBOutlet weak var lblDate: UILabel!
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
            LblName.text = "Privacy Policy"
        } else if SetValue == 3{
            LblName.text = "Terms & Conditions"
        }
    }
    
    @IBAction func btnBack(_ sender: Any) {
        popup()
    }
    
    

}


extension AboutUsVC{
    func hitApi(){
        AuthenticationViewModel.shared.AboutUs(Type: SetValue){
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
