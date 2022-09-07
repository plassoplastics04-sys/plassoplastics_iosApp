
import UIKit
import  SOTabBar

class Tabbarvc: UITabBarController {
    
    var viewControllerToSelect: UIViewController?
    let button = UIButton.init(type: .custom)

    
  

     
    override func viewDidLoad() {
        super.viewDidLoad()
        self.setupMiddleButton()
        // Do any additional setup after loading the view, typically from a nib.
        delegate = self
        button.setTitleColor(.black, for: .normal)
        button.setTitleColor(#colorLiteral(red: 0.9999960065, green: 1, blue: 1, alpha: 1), for: .highlighted)
        button.setImage(UIImage(named: "requestunselected"), for: .normal)
        // shadow
        button.layer.shadowColor = UIColor(red: 0, green: 0, blue: 0, alpha: 0.25).cgColor
        button.layer.shadowOffset = CGSize(width: 0.0, height: -1.0)
        button.layer.shadowOpacity = 2.0
        button.layer.shadowRadius = 2.0
        button.setImage(#imageLiteral(resourceName: "flagimg"), for: .selected)

        button.backgroundColor = #colorLiteral(red: 1.0, green: 1.0, blue: 1.0, alpha: 1.0)
        button.layer.cornerRadius = 32
        button.layer.borderWidth = 2
        button.layer.borderColor = #colorLiteral(red: 0.9803921569, green: 0.9803921569, blue: 0.9803921569, alpha: 0.4771375846)
        self.tabBar.isTranslucent = false
        self.tabBar.barTintColor = #colorLiteral(red: 0.8039215803, green: 0.8039215803, blue: 0.8039215803, alpha: 1)
        button.frame = CGRect.init(x: UIScreen.main.bounds.width - 100, y: self.view.bounds.height - 0, width: 64, height: 70)
        self.view.insertSubview(button, aboveSubview: self.tabBar)
    }

    func setupMiddleButton() {
        let menuButton = UIButton(frame: CGRect(x: 0, y: 0, width: 80, height: tabBar.frame.height + 62))
        var menuButtonFrame = menuButton.frame
        menuButtonFrame.origin.y = (self.view.bounds.height) - (menuButtonFrame.height - 5)
        menuButtonFrame.origin.x = self.view.bounds.width/1.1 - 40
        menuButton.frame = menuButtonFrame
        //menuButton.layer.cornerRadius = menuButtonFrame.height/2
        if UIDevice().userInterfaceIdiom == .phone
        {
            if (UIScreen.main.nativeBounds.height == 2436) || (UIScreen.main.nativeBounds.height == 2688) || (UIScreen.main.nativeBounds.height == 1792){
                var menuButtonFrame = menuButton.frame
                menuButtonFrame.origin.y = (self.view.bounds.height ) - (menuButtonFrame.height + 40 )
                menuButtonFrame.origin.x = self.view.frame.size.width/2 - 40//(self.view.bounds.width ) / 2 - (menuButtonFrame.size.width + 20 ) / 2
                menuButton.frame = menuButtonFrame
                // menuButton.layer.cornerRadius = menuButtonFrame.height/2
            }
        }
        self.view.addSubview(menuButton)
        menuButton.backgroundColor = .clear
       // menuButton.setImage(#imageLiteral(resourceName: "addIcon"), for: .normal)
        menuButton.addTarget(self, action: #selector(menuButtonAction), for: UIControl.Event.touchUpInside)
        self.view.layoutIfNeeded()
    }
    
    @objc func menuButtonAction(sender: UIButton) {
        //Crete Post Action.
        if selectedViewController is Requestvc {
        
        }
        else if selectedViewController is RequestViewController{
            
        }
        else{
            if MyUserDefaults.instance.get(key: .userType) == 1 {
                let storyboard: UIStoryboard = UIStoryboard(name: "Main", bundle: nil)
                let vc = storyboard.instantiateViewController(withIdentifier: "Tabbarvc") as! Tabbarvc
                vc.selectedIndex = 4
                navigationController?.pushViewController(vc, animated: true)
            }
            else if MyUserDefaults.instance.get(key: .userType) == 2 {
                let storyboard: UIStoryboard = UIStoryboard(name: "Buyer", bundle: nil)
                let vc = storyboard.instantiateViewController(withIdentifier: "Tabbarvc") as! Tabbarvc
                vc.selectedIndex = 4
                navigationController?.pushViewController(vc, animated: true)
            }
        }
        
    }
    func showLeavingAlert() {
        let leavingAlert = UIAlertController(title: "Plasso", message: "Do you want to Cancel the request?", preferredStyle: .alert)

        let saveAction = UIAlertAction(title: "Yes", style: .default) { (action) in
            }
        leavingAlert.addAction(saveAction)

        let cancelAction = UIAlertAction(title: "Cancel", style: .cancel) { (action) in
            // switch viewcontroller immediately
            self.performSwitch()
        }
        leavingAlert.addAction(cancelAction)

        present(leavingAlert, animated: true, completion: nil)
    }
    
func performSwitch() {
      if let viewControllerToSelect = viewControllerToSelect {
          // switch viewcontroller immediately
          selectedViewController = viewControllerToSelect
          // reset reference
        self.viewControllerToSelect = nil
      }
  }
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
       button.frame = CGRect.init(x: self.tabBar.center.x - 100, y: self.view.bounds.height - 0, width: 64, height: 64)
        
        button.frame = CGRect.init(x: UIScreen.main.bounds.width - 100, y: self.view.bounds.height - 0, width: 64, height: 70)
    }
    
    
    
    
    
    
    
    
    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }

}




        
extension Tabbarvc: UITabBarControllerDelegate {
    func tabBarController(_ tabBarController: UITabBarController, shouldSelect viewController: UIViewController) -> Bool {
         let navigationController = selectedViewController as? UINavigationController
        let _ = navigationController?.visibleViewController as? UIViewController
                    // save a reference to the viewcontroller the user wants to switch to
        if selectedViewController is Requestvc {
            let leavingAlert = UIAlertController(title: "Plasso", message: "Do you want to Cancel the request?", preferredStyle: .alert)
            let saveAction = UIAlertAction(title: "Yes", style: .default, handler: { (alert) in
                let index = self.viewControllers?.index(of: viewController)
                let storyboard: UIStoryboard = UIStoryboard(name: "Main", bundle: nil)
                let vc = storyboard.instantiateViewController(withIdentifier: "Tabbarvc") as! Tabbarvc
                vc.selectedIndex = index ?? 6
                self.navigationController?.pushViewController(vc, animated: false)
              //  self.navigationController.p
                //self.hidesBottomBarWhenPushed = false
                //self.navigationController?.pushViewController(viewController, animated: true)
            })
            leavingAlert.addAction(saveAction)
            let cancelAction = UIAlertAction(title: "Cancel", style: .cancel, handler: { (alert) in

             })
                self.performSwitch()
            leavingAlert.addAction(cancelAction)
            present(leavingAlert, animated: true, completion: nil)
   
            return false
            }
        
        else if selectedViewController is RequestViewController {
            let leavingAlert = UIAlertController(title: "Plasso", message: "Do you want to Cancel the request?", preferredStyle: .alert)
            let saveAction = UIAlertAction(title: "Yes", style: .default, handler: { (alert) in
                let index = self.viewControllers?.index(of: viewController)
                
                let storyboard: UIStoryboard = UIStoryboard(name: "Buyer", bundle: nil)
                let vc = storyboard.instantiateViewController(withIdentifier: "Tabbarvc") as! Tabbarvc
                vc.selectedIndex = index ?? 6
                self.navigationController?.pushViewController(vc, animated: false)
              //  self.navigationController.p
                //self.hidesBottomBarWhenPushed = false
                //self.navigationController?.pushViewController(viewController, animated: true)
            })
            leavingAlert.addAction(saveAction)
            let cancelAction = UIAlertAction(title: "Cancel", style: .cancel, handler: { (alert) in

             })
                self.performSwitch()
            leavingAlert.addAction(cancelAction)
            present(leavingAlert, animated: true, completion: nil)
   
            return false
            }
                 
        else{
                return true
            }
    }
}
