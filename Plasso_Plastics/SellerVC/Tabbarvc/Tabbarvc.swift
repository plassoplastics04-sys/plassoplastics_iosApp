
import UIKit
import  SOTabBar

class Tabbarvc: UITabBarController {
    
    let button = UIButton.init(type: .custom)

    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view, typically from a nib.
        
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


        
