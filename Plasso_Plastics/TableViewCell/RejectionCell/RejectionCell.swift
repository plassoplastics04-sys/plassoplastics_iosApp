//
//  RejectionCell.swift
//  Plasso_Plastics
//
//  Created by Admin on 24/03/22.
//

import UIKit

class RejectionCell: UITableViewCell {

    @IBOutlet weak var view: UIView!
    @IBOutlet weak var viewMain: UIView!
    @IBOutlet weak var viewBottom: UIView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        view.layer.cornerRadius = 9
        viewMain.backgroundColor = UIColor.init(red: 0/255, green: 0/255, blue: 0/255, alpha: 0.06)
        viewBottom.layer.cornerRadius = 12
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
