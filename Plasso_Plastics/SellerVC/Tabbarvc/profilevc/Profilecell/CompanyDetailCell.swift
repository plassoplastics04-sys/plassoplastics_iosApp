//
//  CompanyDetailCell.swift
//  Plasso_Plastics
//
//  Created by Pawan Kumar on 14/09/21.
//

import UIKit

class CompanyDetailCell: UITableViewCell {
    
    @IBOutlet weak var bottom_constraint: NSLayoutConstraint!
    @IBOutlet weak var viewComp: UIView!
    @IBOutlet weak var lbltitle: UILabel!
    @IBOutlet weak var sublbltitle: UILabel!
    @IBOutlet weak var imgComp: UIImageView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
       
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
