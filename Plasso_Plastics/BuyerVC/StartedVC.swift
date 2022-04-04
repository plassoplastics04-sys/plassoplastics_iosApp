//
//  StartedVC.swift
//  Plasso_Plastics
//
//  Created by Admin on 27/01/22.
//

import UIKit

class StartedVC: UIViewController {

    @IBOutlet weak var mainView: UIView!
    @IBOutlet weak var StartBtn: UIButton!
    @IBOutlet weak var viewHeader: UIView!
    @IBOutlet weak var lbl1: UILabel!
    @IBOutlet weak var lbl2: UILabel!
    override func viewDidLoad() {
        super.viewDidLoad()
        Setui()
        LocationManager.shared.startUpdating()
        // Do any additional setup after loading the view.
    }
    

    @IBAction func btnStart(_ sender: Any) {
        let vc = self.storyboard?.instantiateViewController(withIdentifier: "Tabbarvc") as! Tabbarvc
          self.navigationController?.pushViewController(vc, animated: true)
        
    }
    

}
extension StartedVC{
    func Setui(){
        mainView.layer.cornerRadius = 16
        mainView.dropShadows()
        viewHeader.layer.cornerRadius = 16
        StartBtn.layer.cornerRadius = 12
//        lbl1.setLineHeight(lineHeight: 2)
//        lbl2.setLineHeight(lineHeight: 2)
        StartBtn.setTitleColor(#colorLiteral(red: 0.9999960065, green: 1, blue: 1, alpha: 1), for: .normal)
    }
}
