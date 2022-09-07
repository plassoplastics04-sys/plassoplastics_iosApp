//
//  Profilevc.swift
//  Plasso_Plastics
//
//  Created by Pawan Kumar on 13/09/21.
//

import UIKit
import IBAnimatable

class Profilevc: UIViewController {
    
    
    
    
    //MARK: - Outlet's
    @IBOutlet weak var viewTopBAck: UIView!
    @IBOutlet weak var ViewAccountBAck: UIView!
    @IBOutlet weak var viewBtnBack: UIView!
    @IBOutlet weak var logOutBtn: AnimatableButton!
    @IBOutlet weak var lblNumber: UILabel!
    @IBOutlet weak var lblName: UILabel!
    @IBOutlet weak var lblCompanyName: UILabel!
    // @IBOutlet weak var lblPan: UILabel!
    @IBOutlet weak var lblGstNumber: UILabel!
    @IBOutlet weak var imgView: UIImageView!
    
    
    
    //MARK: property's
    var Details : profiledetail?
    var number = 0
    //MARK: - View Life Cycle
    override func viewDidLoad() {
        super.viewDidLoad()
        hitApi()
        initSetup()
        imgView.layer.cornerRadius = 65
        imgView.layer.borderWidth = 4
        imgView.layer.borderColor = UIColor.white.cgColor
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(true)
        hitApi()
    }
    
    
    //MARK: - Action's
    @IBAction func edit_tap(_ sender: UIButton) {
        let vc = AppStoryboard.Main.instance.instantiateViewController(withIdentifier: "EditProfileVc") as! EditProfileVc
        vc.Details = Details
        self.navigationController?.pushViewController(vc, animated: false)
    }
    
    @IBAction func BtnChat(_ sender: Any) {
        let vc = AppStoryboard.Main.instance.instantiateViewController(withIdentifier: "ChatVC") as! ChatVC
        
        self.navigationController?.pushViewController(vc, animated: false)
    }
    @IBAction func btnContactUs(_ sender: Any) {
        let vc = AppStoryboard.Main.instance.instantiateViewController(withIdentifier: "ContactUsVC") as! ContactUsVC
        vc.Details = Details
        self.navigationController?.pushViewController(vc, animated: false)
        
    }
    
    @IBAction func btnFaq(_ sender: Any) {
        let vc = AppStoryboard.Main.instance.instantiateViewController(withIdentifier: "CourseDetailVC") as! CourseDetailVC
        
        self.navigationController?.pushViewController(vc, animated: true)
    }
    @IBAction func btnAboutUS(_ sender: Any) {
        let vc = AppStoryboard.Main.instance.instantiateViewController(withIdentifier: "AboutUsVC") as! AboutUsVC
        vc.SetValue = 1
        self.navigationController?.pushViewController(vc, animated: true)
    }
    @IBAction func privacyPolicy(_ sender: Any) {
        let vc = AppStoryboard.Main.instance.instantiateViewController(withIdentifier: "AboutUsVC") as! AboutUsVC
        vc.SetValue = 2
        self.navigationController?.pushViewController(vc, animated: true)
    }
    @IBAction func btnTerm(_ sender: Any) {
        let vc = AppStoryboard.Main.instance.instantiateViewController(withIdentifier: "AboutUsVC") as! AboutUsVC
        vc.SetValue = 3
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
//    @IBAction func btnDelete(_ sender: Any) {
//        let leavingAlert = UIAlertController(title: "Plasso", message: "Are you sure want to Delete?", preferredStyle: .alert)
//        let saveAction = UIAlertAction(title: "Yes", style: .default, handler: { (alert) in
//            
//            self.clearUserDefaluts()
//            let story = UIStoryboard(name: "Main", bundle:nil)
//            let vc = story.instantiateViewController(withIdentifier: "SelectUserVc") as! SelectUserVc
//            self.navigationController?.setViewControllers([vc], animated: false)
//        })
//        leavingAlert.addAction(saveAction)
//        let cancelAction = UIAlertAction(title: "Cancel", style: .cancel, handler: { (alert) in
//            
//        })
//        leavingAlert.addAction(cancelAction)
//        present(leavingAlert, animated: true, completion: nil)
//    }
    
    
    @IBAction func btnLogOut(_ sender: Any) {
        let leavingAlert = UIAlertController(title: "Plasso", message: "Are you sure want to Logout?", preferredStyle: .alert)
        let saveAction = UIAlertAction(title: "Yes", style: .default, handler: { (alert) in
            
            self.clearUserDefaluts()
            let story = UIStoryboard(name: "Main", bundle:nil)
            let vc = story.instantiateViewController(withIdentifier: "SelectUserVc") as! SelectUserVc
            self.navigationController?.setViewControllers([vc], animated: false)
        })
        leavingAlert.addAction(saveAction)
        let cancelAction = UIAlertAction(title: "Cancel", style: .cancel, handler: { (alert) in
            
        })
        leavingAlert.addAction(cancelAction)
        present(leavingAlert, animated: true, completion: nil)
    }
}


//MARK: - Extension Init Setup
extension Profilevc{
    func initSetup(){
        viewTopBAck.dropShadow()
        ViewAccountBAck.dropShadow()
        logOutBtn.dropShadow()
        
        viewTopBAck.layer.cornerRadius = 12
        ViewAccountBAck.layer.cornerRadius = 12
    }
}
//MARK: - Extension Api
extension Profilevc{
    func hitApi(){
        ProfileViewModel.shared.profile(){ [unowned self]
            data  in
            print(data)
            switch data{
            case .success(let order , _):
                print(order?.id ?? 0)
                self.Details = order
                number = Details?.mobile_no ?? 0
                dataSet()
                break
            case .failure(_):
                break
            }
        }
    }
//MARK: - Extension Clear Defaults
    func clearUserDefaluts() {
        MyUserDefaults.instance.set(value: "", key: .access_token)
        MyUserDefaults.instance.set(value: "", key: .userType)
        MyUserDefaults.instance.set(value: "", key: .name)
        MyUserDefaults.instance.set(value: "", key: .address)
    }
//MARK: - Data Set
    func dataSet(){
        lblName.text = Details?.name
        lblNumber.text = "+91" + " " + String(number)
        //  lblPan.text = Details?.pan_no
        lblGstNumber.text = Details?.gst_no
        lblCompanyName.text = Details?.company_name
        imgView.kf.setImage(with: URL(string: "\(Details?.image ?? "")"), placeholder: nil, options: nil)
    }
}
