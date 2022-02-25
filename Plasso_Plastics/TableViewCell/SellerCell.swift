//
//  SellerCell.swift
//  Plasso_Plastics
//
//  Created by Pawan Kumar on 08/09/21.
//

import UIKit

class SellerCell: UITableViewCell {
    @IBOutlet weak var sellerview: UIView!
    @IBOutlet weak var sellerlbl: UILabel!
    @IBOutlet weak var btnSellerSelected: UIButton!
    var btnCallBack: (()->())?


    @IBOutlet weak var sellerImg: UIImageView!
    override func awakeFromNib() {
        super.awakeFromNib()
        self.sellerview.layer.cornerRadius = 16
        self.sellerImg.image = UIImage(named: "sellertImgUnselected")
        
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

    }
    
    
    @IBAction func selected_tap (_sender:UIButton)
    {
    self.btnCallBack!()
    }

}
