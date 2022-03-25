//
//  NotificationCell.swift
//  Plasso_Plastics
//
//  Created by Admin on 13/01/22.
//

import UIKit

class NotificationCell: UITableViewCell {

    @IBOutlet weak var BootomView: UIView!
    @IBOutlet weak var viewBack: UIView! //card view
    @IBOutlet weak var lblSybmessage: UILabel!
    @IBOutlet weak var lblTime: UILabel!
    @IBOutlet weak var lblMessage: UILabel!
    @IBOutlet weak var viewMain: UIView! // container view
    override func awakeFromNib() {
        super.awakeFromNib()
        viewMain.backgroundColor = UIColor.init(red: 0/255, green: 0/255, blue: 0/255, alpha: 0.06)
        //viewBack.layer.cornerRadius = 12
        // Initialization code
    }

    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
