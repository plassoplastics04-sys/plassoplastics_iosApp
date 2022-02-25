//
//  ChatTableCell.swift
//  Plasso_Plastics
//
//  Created by Admin on 12/01/22.
//

import UIKit

class ChatTableCell: UITableViewCell {

    @IBOutlet weak var viewBack: UIView!
    @IBOutlet weak var imgView: UIImageView!
    @IBOutlet weak var lblName: UILabel!
    @IBOutlet weak var lblOrderId: UILabel!
    @IBOutlet weak var lblMsg: UILabel!
    @IBOutlet weak var lblDay: UILabel!
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
        viewBack.layer.cornerRadius = 12
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
