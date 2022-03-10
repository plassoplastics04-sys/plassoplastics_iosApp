//
//  Profilevc.swift
//  Plasso_Plastics
//
//  Created by Pawan Kumar on 13/09/21.
//

import UIKit
import IBAnimatable

class Profilevc: UIViewController {
 
    
    
    var Details : profiledetail?
    var number = 0
    
    @IBOutlet weak var viewTopBAck: UIView!
    @IBOutlet weak var ViewAccountBAck: UIView!
    @IBOutlet weak var viewBtnBack: UIView!
    @IBOutlet weak var logOutBtn: AnimatableButton!
    @IBOutlet weak var lblNumber: UILabel!
    @IBOutlet weak var lblName: UILabel!
    @IBOutlet weak var lblCompanyName: UILabel!
    @IBOutlet weak var lblPan: UILabel!
    @IBOutlet weak var lblGstNumber: UILabel!
    @IBOutlet weak var imgView: UIImageView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
          hitApi()
          initSetup()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(true)
        hitApi()
    }
  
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
    
    
    
    @IBAction func btnLogOut(_ sender: Any) {
       
            clearUserDefaluts()
            let story = UIStoryboard(name: "Main", bundle:nil)
            let vc = story.instantiateViewController(withIdentifier: "OnboardingVc") as! OnboardingVc
            navigationController?.setViewControllers([vc], animated: false)


            
        }
    }

extension Profilevc{
    func initSetup(){
        viewTopBAck.dropShadow()
        ViewAccountBAck.dropShadow()
        logOutBtn.dropShadow()

        viewTopBAck.layer.cornerRadius = 12
        ViewAccountBAck.layer.cornerRadius = 12
    }
}
extension Profilevc{
    func hitApi(){
        ProfileViewModel.shared.profile(){ [unowned self]
            data  in
            print(data)
            switch data{
            case .success(let order , let code):
                print(order?.id)
                self.Details = order
                number = Details?.mobile_no ?? 0
                dataSet()
                break
            case .failure(_):
                break
            }

            
    }
       
    }
    
    func clearUserDefaluts() {
        MyUserDefaults.instance.set(value: "", key: .access_token)
        MyUserDefaults.instance.set(value: "", key: .userType)
        MyUserDefaults.instance.set(value: "", key: .name)
    }
    
    func dataSet(){
        lblName.text = Details?.name
        lblNumber.text = "+91" + "  " + String(number)
        lblPan.text = Details?.pan_no
        lblGstNumber.text = Details?.gst_no
        lblCompanyName.text = Details?.company_name
        imgView.kf.setImage(with: URL(string: "\(Details?.image ?? "")"), placeholder: nil, options: nil)
    }
}
