//
//  IteamcolleCell.swift
//  Plasso_Plastics
//
//  Created by Udit on 20/09/21.
//

import UIKit


class IteamcolleCell: UICollectionViewCell {
    
//MARK: - Outlet's
    @IBOutlet weak var viewColl: UIView!
    @IBOutlet weak var imgcollection: UIImageView!
    @IBOutlet weak var qualbl: UILabel!
    @IBOutlet weak var quntitiylbl: UILabel!
   // @IBOutlet weak var lblTupe: UILabel!
    
    @IBOutlet weak var heightView: NSLayoutConstraint!
    @IBOutlet weak var viewDate: UIView!
    @IBOutlet weak var lblDate: UILabel!
    @IBOutlet weak var typeLbl: UILabel!
    @IBOutlet weak var colorlbl: UILabel!
    @IBOutlet weak var colorshow: UILabel!
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
        imgcollection.layer.cornerRadius = 12
        

    }
}



