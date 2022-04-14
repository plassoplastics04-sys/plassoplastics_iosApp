//
//  ImageCell.swift
//  Plasso_Plastics
//
//  Created by Admin on 17/02/22.
//

import UIKit
import Photos
import DBAttachmentPickerController
import BSImagePicker
import AVFoundation
import AVKit





class ImageCell: UICollectionViewCell {
    
    var SelectedAssets = [PHAsset]()
    
    @IBOutlet weak var UiView: UIView!
    

    

    override func awakeFromNib() {
        super.awakeFromNib()
        UiView.addDashedBorder(remove: false)
      
    }
    
    
    @IBAction func btnAddImage(_ sender: Any) {
        
        NotificationCenter.default.post(name: Notification.Name("CheckPermission"),object: nil,userInfo: nil)
    }
    
}





