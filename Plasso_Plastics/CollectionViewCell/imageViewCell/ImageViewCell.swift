//
//  ImageViewCell.swift
//  Plasso_Plastics
//
//  Created by Admin on 21/02/22.
//

import UIKit

class ImageViewCell: UICollectionViewCell {

    @IBOutlet weak var imgView: UIImageView!
    override func awakeFromNib() {
        super.awakeFromNib()
        imgView.layer.cornerRadius = 12
        // Initialization code
    }

}
