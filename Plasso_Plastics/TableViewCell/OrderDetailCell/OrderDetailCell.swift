//
//  OrderDetailCell.swift
//  Plasso_Plastics
//
//  Created by Admin on 27/01/22.
//

import UIKit

class OrderDetailCell: UITableViewCell {

    @IBOutlet weak var heightRequestType: NSLayoutConstraint!
    @IBOutlet weak var lblRequestType: UILabel!
    @IBOutlet weak var imgRequestType: UIImageView!
    @IBOutlet weak var viewRequestType: UIView!
    @IBOutlet weak var mainView: UIView!
    @IBOutlet weak var viewBack: UIView!
    @IBOutlet weak var img: UIImageView!
    @IBOutlet weak var lblType: UILabel!
    @IBOutlet weak var lblAmount: UILabel!
    @IBOutlet weak var lblDate: UILabel!
    @IBOutlet weak var lblweight: UILabel!
    @IBOutlet weak var lblValidDate: UILabel!
    @IBOutlet weak var viewbottom: UIView!
    @IBOutlet weak var viewBackValid: UIView!
    @IBOutlet weak var heightViewBottom: NSLayoutConstraint!
    
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
        mainView.backgroundColor = UIColor.init(red: 0/255, green: 0/255, blue: 0/255, alpha: 0.06)
        img.layer.cornerRadius = 8
        viewBackValid.roundLowerBothCorner(cornerRadius: 12)
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
