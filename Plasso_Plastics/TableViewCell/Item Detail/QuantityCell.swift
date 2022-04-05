//
//  QuantityCell.swift
//  Plasso_Plastics
//
//  Created by Admin on 17/01/22.
//

import UIKit
import IBAnimatable

class QuantityCell: UITableViewCell, UITextFieldDelegate {

    @IBOutlet weak var ViewBack: UIView!
    @IBOutlet weak var lblQuantity: AnimatableTextField!
    @IBOutlet weak var lblPrice: AnimatableTextField!
    @IBOutlet weak var tfLocation: AnimatableTextField!
    @IBOutlet weak var locationBtn: UIButton!
    @IBOutlet weak var quantiyLbl: UILabel!
    
    
    var Quantity = 0
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
        ViewBack.backgroundColor = UIColor.init(red: 0/255, green: 0/255, blue: 0/255, alpha: 0.06)
        lblPrice.delegate = self
        lblQuantity.delegate = self
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func textFieldDidEndEditing(_ textField: UITextField) {
        Request.shared.price = lblPrice.text
        Request.shared.quantity = lblQuantity.text
    }
    
    
    @IBAction func btnAddLocation(_ sender: Any) {
        
    }
}

