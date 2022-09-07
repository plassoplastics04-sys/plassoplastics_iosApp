//
//  RequestCell.swift
//  Plasso_Plastics
//
//  Created by Admin on 18/01/22.
//

import UIKit

class RequestCell: UITableViewCell {

    
    @IBOutlet weak var heightRequestType: NSLayoutConstraint!
    @IBOutlet weak var viewRequestType: UIView!
    @IBOutlet weak var img: UIImageView!
    @IBOutlet weak var lbltypeItem: UILabel!
    @IBOutlet weak var lblDate: UILabel!
    @IBOutlet weak var imgRequestType: UIImageView!
    @IBOutlet weak var lblRequestType: UILabel!
    @IBOutlet weak var lblWeight: UILabel!
    @IBOutlet weak var lbl_Amount: UILabel!
    @IBOutlet weak var Viewback: UIView!
    @IBOutlet weak var mainView: UIView!
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
        mainView.backgroundColor = UIColor.init(red: 0/255, green: 0/255, blue: 0/255, alpha: 0.06)
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
