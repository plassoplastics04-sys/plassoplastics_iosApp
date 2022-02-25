//
//  SendRatingCell.swift
//  Plasso_Plastics
//
//  Created by Admin on 19/01/22.
//

import UIKit

class SendRatingCell: UITableViewCell {

    @IBOutlet weak var mainView: UIView!
    
    @IBOutlet weak var viewTop: UIView!
    @IBOutlet weak var viewBack: UIView!
    @IBOutlet weak var viewBottom: UIView!
    override func awakeFromNib() {
        super.awakeFromNib()
        
        
        mainView.backgroundColor = UIColor.init(red: 0/255, green: 0/255, blue: 0/255, alpha: 0.06)
        viewBack.layer.cornerRadius = 12

        viewTop.roundUpperBothCorner(cornerRadius: 12)
        viewBottom.roundLowerBothCorner(cornerRadius: 12)
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
