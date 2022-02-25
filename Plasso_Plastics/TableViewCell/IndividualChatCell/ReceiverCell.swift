//
//  ReceiverCell.swift
//  Plasso_Plastics
//
//  Created by Admin on 13/01/22.
//

import UIKit

class ReceiverCell: UITableViewCell {

    @IBOutlet weak var viewback: UIView!
    @IBOutlet weak var lblTime: UILabel!
    @IBOutlet weak var lblMessage: UILabel!
    override func awakeFromNib() {
        super.awakeFromNib()
        viewback.roundReceiverChatCorner(cornerRadius: 12)
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
