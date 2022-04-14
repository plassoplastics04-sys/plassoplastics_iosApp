//
//  RatingCell.swift
//  Plasso_Plastics
//
//  Created by Admin on 18/01/22.
//

import UIKit
import Cosmos

class RatingTableCell: UITableViewCell {

    @IBOutlet weak var lblImage: UIImageView!
    @IBOutlet weak var ViewStar: CosmosView!
    @IBOutlet weak var lblComment: UILabel!
    @IBOutlet weak var lblName: UILabel!
    @IBOutlet weak var viewMain: UIView!
    @IBOutlet weak var ViewTopBack: UIView!
    @IBOutlet weak var ViewBack: UIView!
    @IBOutlet weak var ViewbottomBack: UIView!
    @IBOutlet weak var heightViewTop: NSLayoutConstraint!
    
    

    override func awakeFromNib() {
        super.awakeFromNib()
        viewMain.backgroundColor = UIColor.init(red: 0/255, green: 0/255, blue: 0/255, alpha: 0.06)
        lblImage.layer.cornerRadius = 16
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
