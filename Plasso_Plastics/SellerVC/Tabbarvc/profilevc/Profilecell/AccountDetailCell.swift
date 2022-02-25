//
//  AccountDetailCell.swift
//  Plasso_Plastics
//
//  Created by Pawan Kumar on 14/09/21.
//

import UIKit

class AccountDetailCell: UITableViewCell {

    @IBOutlet weak var imgAcc: UIImageView!
    @IBOutlet weak var viewAccount: UIView!
    @IBOutlet weak var btntext: UIButton!
    @IBOutlet weak var lbltext: UILabel!
    @IBOutlet weak var topcons: NSLayoutConstraint!
    @IBOutlet weak var bottomcons: NSLayoutConstraint!
    override func awakeFromNib() {
        super.awakeFromNib()
        
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
//        self.lbltext.setAppFontColor(#colorLiteral(red: 1.0, green: 1.0, blue: 1.0, alpha: 1.0), font: .axiforma(..size:.oneZero)
        
        
       
    }
    @IBAction func btnAction(_ sender: UIButton) {
        
    }
    
}
