//
//  SampleTabbar.swift
//  Plasso_Plastics
//
//  Created by Admin on 17/02/22.
//

import UIKit


class SampleTabbar: UIViewController {

    @IBOutlet weak var SampleTabbar: UITabBar!
    @IBOutlet weak var viewBottom: UIView!
    override func viewDidLoad() {
        super.viewDidLoad()
        viewBottom.addShadow(cornerRadius: 30, maskedCorners: .layerMaxXMaxYCorner, color: UIColor.black, offset: CGSize(width: 2.0, height: 2.0), opacity: 10, shadowRadius: 50)
        
        viewBottom.roundUpperBothCorner(cornerRadius: 30)
        // Do any additional setup after loading the view.
    }
   
    

}








extension UIView
{
    func addShadow(cornerRadius: CGFloat, maskedCorners: CACornerMask, color: UIColor, offset: CGSize, opacity: Float, shadowRadius: CGFloat) {
           // self.layer.cornerRadius = cornerRadius
            //self.layer.maskedCorners = maskedCorners
            self.layer.shadowColor = color.cgColor
            self.layer.shadowOffset = offset
            self.layer.shadowOpacity = opacity
            self.layer.shadowRadius = shadowRadius
        self.layer.cornerRadius = cornerRadius
       // self.clipsToBounds = true
        self.layer.maskedCorners = [.layerMaxXMinYCorner, .layerMinXMinYCorner]
        }
}
