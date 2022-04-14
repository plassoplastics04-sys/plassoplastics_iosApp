//
//  HomeView.swift
//  Plasso_Plastics
//
//  Created by Admin on 20/01/22.
//

import UIKit

class HomeView: UIViewController {

//MARK: - View Life Cycle
    override func viewDidLoad() {
        super.viewDidLoad()
        LocationManager.shared.startUpdating()
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.05){
            self.initSetup()
    }
}
  
    
//MARK: - Setup
func initSetup(){
    
    print(MyUserDefaults.instance.get(key: .access_token) ?? "")
    
    if (MyUserDefaults.instance.get(key: .access_token) ?? "") == "" || (MyUserDefaults.instance.get(key: .access_token) ?? "") == nil
    {
        let vc = self.storyboard?.instantiateViewController(withIdentifier: "OnboardingVc") as! OnboardingVc
        navigationController?.pushViewController(vc, animated: true)
    }
    else
    {
        if MyUserDefaults.instance.get(key: .userType) == 1 {
            let storyboard: UIStoryboard = UIStoryboard(name: "Main", bundle: nil)
            let vc = storyboard.instantiateViewController(withIdentifier: "Tabbarvc") as! Tabbarvc
            navigationController?.pushViewController(vc, animated: true)
        }
        else if MyUserDefaults.instance.get(key: .userType) == 2 {
            let storyboard: UIStoryboard = UIStoryboard(name: "Buyer", bundle: nil)
            let vc = storyboard.instantiateViewController(withIdentifier: "Tabbarvc") as! Tabbarvc
            navigationController?.pushViewController(vc, animated: true)
        }
        
    }
}
}

