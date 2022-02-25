//
//  AdCell.swift
//  Plasso_Plastics
//
//  Created by Admin on 19/01/22.
//

import UIKit

class AdCell: UICollectionViewCell {

    @IBOutlet weak var playBtn: UIButton!
    @IBOutlet weak var viewBack: UIView!
    @IBOutlet weak var imgView: UIImageView!
    override func awakeFromNib() {
        super.awakeFromNib()
        imgView.layer.cornerRadius = 12
        // Initialization code
    }
    @IBAction func btnPlay(_ sender: Any) {
    }
    
}
