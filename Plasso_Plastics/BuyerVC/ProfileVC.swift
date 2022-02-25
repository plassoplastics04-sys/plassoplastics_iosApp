//
//  ProfileVC.swift
//  Plasso_Plastics
//
//  Created by Admin on 25/01/22.
//

import UIKit
import IBAnimatable

class ProfileVC: UIViewController {

    @IBOutlet weak var viewAccountBack: UIView!
    @IBOutlet weak var ViewCompanyBack: UIView!
    @IBOutlet weak var btnLogout: AnimatableButton!
    override func viewDidLoad() {
        super.viewDidLoad()
        initSetup()
        // Do any additional setup after loading the view.
    }
    
    @IBAction func btnEditProfile(_ sender: Any) {
        let vc = self.storyboard?.instantiateViewController(withIdentifier: "EditProfileViewController") as! EditProfileViewController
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
                navigationController?.pushViewController(vc, animated: true)
            break
        case 2:
            let vc = storyboard?.instantiateViewController(withIdentifier: "FAQViewController") as! FAQViewController
                navigationController?.pushViewController(vc, animated: true)
        break
        case 3:
            let vc = storyboard?.instantiateViewController(withIdentifier: "AboutUsViewController") as! AboutUsViewController
                navigationController?.pushViewController(vc, animated: true)
            break
        default:
            break
        }
        
    }
    
    @IBAction func btnLogout(_ sender: Any) {
        clearUserDefaluts()
        let story = UIStoryboard(name: "Main", bundle:nil)
        let vc = story.instantiateViewController(withIdentifier: "OnboardingVc") as! OnboardingVc
        navigationController?.setViewControllers([vc], animated: false)
    }
}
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
        
    }
}
