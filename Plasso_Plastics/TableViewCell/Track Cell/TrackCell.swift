//
//  TrackCell.swift
//  Plasso_Plastics
//
//  Created by Admin on 19/01/22.
//

import UIKit

class TrackCell: UITableViewCell {

    @IBOutlet weak var viewBottom: UIView!
    @IBOutlet weak var viewTop: UIView!
    @IBOutlet weak var biewBack: UIView!
    @IBOutlet weak var mainView: UIView!
    override func awakeFromNib() {
        super.awakeFromNib()
        mainView.backgroundColor = UIColor.init(red: 0/255, green: 0/255, blue: 0/255, alpha: 0.06)
        biewBack.layer.cornerRadius = 12

        viewTop.roundUpperBothCorner(cornerRadius: 12)
        viewBottom.roundLowerBothCorner(cornerRadius: 12)
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
