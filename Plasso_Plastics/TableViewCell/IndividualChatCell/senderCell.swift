//
//  senderCell.swift
//  Plasso_Plastics
//
//  Created by Admin on 13/01/22.
//

import UIKit

class senderCell: UITableViewCell {

    @IBOutlet weak var lblTime: UILabel!
    @IBOutlet weak var uiviewback: UIView!
    @IBOutlet weak var lblMessage: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        uiviewback.roundsenderChatCorner(cornerRadius: 12)
        

    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
    }
    
}
