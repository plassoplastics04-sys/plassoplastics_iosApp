//
//  JXPageControlEllipse.swift
//  JXPageControl_Example
//
//  Created by 谭家祥 on 2019/6/9.
//  Copyright © 2019 CocoaPods. All rights reserved.
//

import UIKit


//private let kMinContentSize = CGSize(width: 2, height: 2)

@IBDesignable open class JXPageControlEllipse: JXPageControlJump {
    
    override open func setBase() {
        super.setBase()
        inactiveSize = CGSize(width: 10, height: 10)
        activeSize = CGSize(width: 15, height: 10)
        columnSpacing = 0
        isAnimation = false
    }
}
