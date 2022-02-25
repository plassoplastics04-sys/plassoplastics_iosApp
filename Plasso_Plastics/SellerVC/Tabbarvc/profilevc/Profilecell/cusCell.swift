//
//  cusCell.swift
//  Plasso_Plastics
//
//  Created by Pawan Kumar on 14/09/21.
//

import UIKit

class cusCell: UITableViewCell {
    @IBOutlet weak var lblTile: UILabel!
    @IBOutlet weak var viewCus: UIView!
    

    override func awakeFromNib() {
        super.awakeFromNib()
        viewCus.layer.cornerRadius = 12
        viewCus.layer.maskedCorners = [.layerMaxXMinYCorner, .layerMinXMinYCorner]
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

    }

}
