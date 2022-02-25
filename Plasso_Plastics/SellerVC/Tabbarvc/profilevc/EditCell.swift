//
//  EditCell.swift
//  Plasso_Plastics
//
//  Created by Pawan Kumar on 14/10/21.
//

import UIKit

class EditCell: UITableViewCell {
    @IBOutlet weak var edittxt: UITextField!
    @IBOutlet weak var  mainView: UIView!
    @IBOutlet weak var  lbltitle: UILabel!
    
    

    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
