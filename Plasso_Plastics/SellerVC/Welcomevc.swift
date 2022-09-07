

import UIKit

class Welcomevc: UIViewController {

//MARK: - outlet's
    @IBOutlet weak var mainview: UIView!
    @IBOutlet weak var headerview: UIView!
    @IBOutlet weak var lbltop: UILabel!
    @IBOutlet weak var lblbottom: UILabel!
    @IBOutlet weak var btnStart: UIButton!
 
    
//MARK: - View Life Cycle
    override func viewDidLoad() {
        super.viewDidLoad()
        setui()
        
    }
    
   
    
    
    private func setui()
    {
        mainview.layer.cornerRadius = 16
        mainview.dropShadows()
        headerview.layer.cornerRadius = 16
        btnStart.layer.cornerRadius = 12
        btnStart.setTitleColor(#colorLiteral(red: 0.9999960065, green: 1, blue: 1, alpha: 1), for: .normal)
    }

    
//MARK: - Action's
    @IBAction func btnStart_tap(_sender:UIButton)
    {
        let vc = AppStoryboard.Main.instance.instantiateViewController(withIdentifier: "Tabbarvc") as? Tabbarvc
        self.navigationController?.pushViewController(vc!, animated: true)
        
    }
    
    
  
    
    

}
