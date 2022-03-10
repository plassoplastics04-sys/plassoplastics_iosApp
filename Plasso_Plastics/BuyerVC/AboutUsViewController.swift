//
//  AboutUsViewController.swift
//  Plasso_Plastics
//
//  Created by Admin on 27/01/22.
//

import UIKit
import WebKit

class AboutUsViewController: UIViewController {

    
//MARK: - 
    @IBOutlet weak var lblName: UILabel!
    @IBOutlet weak var webView: WKWebView!
    @IBOutlet weak var topWebView: NSLayoutConstraint!
    @IBOutlet weak var heightImg: NSLayoutConstraint!
    @IBOutlet weak var imgTop: NSLayoutConstraint!
    @IBOutlet weak var lblDate: UILabel!
    @IBOutlet weak var imgView: UIImageView!
    
    
    var setValue = Int()
    var SetData : CMS?
    
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        hitApi()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(true)
        if setValue == 1{
            lblName.text = "About us"
        } else if setValue == 2{
            
            heightImg.constant = 0.1
            imgTop.constant = 1
            lblName.text = "Privacy Policy"
        } else if setValue == 3{
            heightImg.constant = 0.1
            imgTop.constant = 1
            lblName.text = "Terms & Conditions"
        }
    }
    

    @IBAction func btnBack(_ sender: Any) {
        popup()
    }
    
}
//MARK: - extension
extension AboutUsViewController{
    func hitApi(){
        AuthenticationViewModel.shared.AboutUs(Type: 2, Content_type: setValue){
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
