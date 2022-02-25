

import UIKit

class Welcomevc: UIViewController {
    @IBOutlet weak var mainview: UIView!
    @IBOutlet weak var headerview: UIView!
    @IBOutlet weak var lbltop: UILabel!
    @IBOutlet weak var lblbottom: UILabel!
    @IBOutlet weak var btnStart: UIButton!
 
    override func viewDidLoad() {
        super.viewDidLoad()
        LocationManager.shared.startUpdating()
       
        setui()
    }
    
    private func setui()
    {
        mainview.layer.cornerRadius = 16
        mainview.dropShadows()
        headerview.layer.cornerRadius = 16
        btnStart.layer.cornerRadius = 12
        lblbottom.setLineHeight(lineHeight: 2)
        lbltop.setLineHeight(lineHeight: 2)
        btnStart.setTitleColor(#colorLiteral(red: 0.9999960065, green: 1, blue: 1, alpha: 1), for: .normal)
    }
    
    @IBAction func btnStart_tap(_sender:UIButton)
    {
        let vc = AppStoryboard.Main.instance.instantiateViewController(withIdentifier: "Tabbarvc") as? Tabbarvc
        self.navigationController?.pushViewController(vc!, animated: true)
        
    }
    

    

}
