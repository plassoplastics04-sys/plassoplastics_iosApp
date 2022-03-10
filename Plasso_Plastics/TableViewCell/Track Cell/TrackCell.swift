//
//  TrackCell.swift
//  Plasso_Plastics
//
//  Created by Admin on 19/01/22.
//

import UIKit

class TrackCell: UITableViewCell {

    @IBOutlet weak var lblid: UILabel!
    @IBOutlet weak var viewBottom: UIView!
    @IBOutlet weak var viewTop: UIView!
    @IBOutlet weak var biewBack: UIView!
    @IBOutlet weak var mainView: UIView!
    @IBOutlet weak var imgTick1: UIImageView!
    @IBOutlet weak var imgTick2: UIImageView!
    @IBOutlet weak var imgTick3: UIImageView!
    @IBOutlet weak var imgTick4: UIImageView!
    @IBOutlet weak var imgTick5: UIImageView!
    @IBOutlet weak var imgLine1: UIImageView!
    @IBOutlet weak var imgLine2: UIImageView!
    @IBOutlet weak var imgLine3: UIImageView!
    @IBOutlet weak var imgLine4: UIImageView!
    @IBOutlet weak var imgLine5: UIImageView!
    @IBOutlet weak var lblDate1: UILabel!
    @IBOutlet weak var lblDate2: UILabel!
    @IBOutlet weak var lblDate3: UILabel!
    @IBOutlet weak var lblDate4: UILabel!
    @IBOutlet weak var lblDate5: UILabel!
    @IBOutlet weak var lblDate6: UILabel!
    @IBOutlet weak var lblDate7: UILabel!
    @IBOutlet weak var lblDate8: UILabel!
    
    
    
    
    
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
