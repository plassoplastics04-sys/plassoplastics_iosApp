//
//  ProfileVC.swift
//  Plasso_Plastics
//
//  Created by Admin on 25/01/22.
//

import UIKit
import IBAnimatable

class ProfileVC: UIViewController {

    
    
    var Details : profiledetail?
    var number = 0
    
    //MARK: - Outlet's
    @IBOutlet weak var viewAccountBack: UIView!
    @IBOutlet weak var ViewCompanyBack: UIView!
    @IBOutlet weak var btnLogout: AnimatableButton!
    @IBOutlet weak var lblName: UILabel!
    @IBOutlet weak var lblNumber: UILabel!
    @IBOutlet weak var lblBuyer: AnimatableLabel!
    @IBOutlet weak var lblCompanyName: UILabel!
    @IBOutlet weak var lblPanNumber: UILabel!
    @IBOutlet weak var lblGst: UILabel!
    
    @IBOutlet weak var imgView: UIImageView!
    //MARK: - View cycle
    override func viewDidLoad() {
        super.viewDidLoad()
        initSetup()
        
        imgView.layer.cornerRadius = 65
        imgView.layer.borderWidth = 4
        imgView.layer.borderColor = UIColor.white.cgColor
        // Do any additional setup after loading the view.
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(true)
        hitApi()
    }
    
    
    //MARK: - Action's
    @IBAction func btnEditProfile(_ sender: Any) {
        let vc = self.storyboard?.instantiateViewController(withIdentifier: "EditProfileViewController") as! EditProfileViewController
        vc.Details = Details
          self.navigationController?.pushViewController(vc, animated: true)
    }
    
    @IBAction func btnChat(_ sender: UIButton) {
        switch sender.tag {
            
        case 0:
        let vc = storyboard?.instantiateViewController(withIdentifier: "ChatViewController") as! ChatViewController
            navigationController?.pushViewController(vc, animated: true)
            break
        case 1:
            let vc = storyboard?.instantiateViewController(withIdentifier: "ContactUsViewController") as! ContactUsViewController
                vc.Details = Details
                navigationController?.pushViewController(vc, animated: true)
            break
        case 2:
            let vc = storyboard?.instantiateViewController(withIdentifier: "FAQViewController") as! FAQViewController
                navigationController?.pushViewController(vc, animated: true)
        break
        case 3:
            let vc = storyboard?.instantiateViewController(withIdentifier: "AboutUsViewController") as! AboutUsViewController
            vc.setValue = 1
                navigationController?.pushViewController(vc, animated: true)
            break
        case 4:
            let vc = storyboard?.instantiateViewController(withIdentifier: "AboutUsViewController") as! AboutUsViewController
            vc.setValue = 3
                navigationController?.pushViewController(vc, animated: true)
            break
        case 5:
            let vc = storyboard?.instantiateViewController(withIdentifier: "AboutUsViewController") as! AboutUsViewController
            vc.setValue = 3
                navigationController?.pushViewController(vc, animated: true)
            break
            
        default:
            break
        }
        
    }
    
    @IBAction func btnLogout(_ sender: Any) {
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

//MARK: - Extension
extension ProfileVC{
func initSetup(){
    ViewCompanyBack.dropShadow()
    viewAccountBack.dropShadow()
    btnLogout.dropShadow()
    ViewCompanyBack.layer.cornerRadius = 12
    viewAccountBack.layer.cornerRadius = 12
}
    func clearUserDefaluts() {
        MyUserDefaults.instance.set(value: "", key: .access_token)
        MyUserDefaults.instance.set(value: "", key: .userType)
        MyUserDefaults.instance.set(value: "", key: .name)
        MyUserDefaults.instance.set(value: "", key: .address)
        
    }
}

//MARK: - Extension Api
extension ProfileVC{
    func hitApi(){
            ProfileViewModel.shared.BuyerProfile(){ [unowned self]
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
    func dataSet(){
        lblName.text = Details?.name
        lblNumber.text = "+91" + " " + String(number)
       // lblPanNumber.text = Details?.pan_no
        lblGst.text = Details?.gst_no
        lblCompanyName.text = Details?.company_name
    }
}

