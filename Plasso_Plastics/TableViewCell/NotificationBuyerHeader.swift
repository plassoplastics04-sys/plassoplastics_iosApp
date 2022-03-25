//
//  NotificationBuyerHeader.swift
//  Plasso_Plastics
//
//  Created by Admin on 24/03/22.
//

import UIKit

class NotificationBuyerHeader: UITableViewCell {

    
    
    @IBOutlet weak var view: UIView!
    @IBOutlet weak var lblRecent: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        view.backgroundColor = UIColor.init(red: 0/255, green: 0/255, blue: 0/255, alpha: 0.06)

        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
