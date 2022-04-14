//
//  itemdetailCell.swift
//  Plasso_Plastics
//
//  Created by Admin on 17/01/22.
//

import UIKit

class itemdetailCell: UITableViewCell {

    @IBOutlet weak var StackExpectedPricce: UIStackView!
    @IBOutlet weak var mainView: UIView!
    @IBOutlet weak var viewBAck: UIView!
    @IBOutlet weak var StackYourPrice: UIStackView!
    @IBOutlet weak var StackFinalPrice: UIStackView!
    
    @IBOutlet weak var lblQuant: UILabel!
    @IBOutlet weak var lblExp: UILabel!
    @IBOutlet weak var lblType: UILabel!
    @IBOutlet weak var lblColor: UILabel!
    @IBOutlet weak var lblApplication: UILabel!
    @IBOutlet weak var lblScrapForm: UILabel!
    @IBOutlet weak var lblWash: UILabel!
    @IBOutlet weak var lblShortage: UILabel!
    @IBOutlet weak var lblSupply: UILabel!
    @IBOutlet weak var lblQuantity: UILabel!
    @IBOutlet weak var lblExpectedPrice: UILabel!
    @IBOutlet weak var lblYourPrice: UILabel!
    @IBOutlet weak var lblFinalPrice: UILabel!
    @IBOutlet weak var lblShort: UILabel!
    @IBOutlet weak var StatckValidity: UIStackView!
    @IBOutlet weak var lblVality: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        viewBAck.dropShadow()
        viewBAck.layer.cornerRadius = 16
        mainView.backgroundColor = UIColor.init(red: 0/255, green: 0/255, blue: 0/255, alpha: 0.06)

        
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
