//
//  Buyercell.swift
//  Plasso_Plastics
//
//  Created by Pawan Kumar on 08/09/21.
//

import UIKit

class Buyercell: UITableViewCell {
    @IBOutlet weak var buyerview: UIView!
   
    @IBOutlet weak var buyerImg: UIImageView!
    @IBOutlet weak var buyerlbl: UILabel!
    @IBOutlet weak var btnSelected: UIButton!
    
    var btnCallBack: (()->())?

  
    
    override func awakeFromNib() {
        super.awakeFromNib()
        self.buyerview.layer.cornerRadius = 10
        self.buyerImg.image = UIImage(named:"buyer_unselected" )
        
      
    }
   

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
    }
    
    @IBAction func selected_tap (_sender:UIButton)
    {
      self.btnCallBack!()
       
    }

}
