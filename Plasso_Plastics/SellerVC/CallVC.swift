//
//  CallVC.swift
//  Plasso_Plastics
//
//  Created by Admin on 24/01/22.
//

import UIKit

class CallVC: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        swipe()
        // Do any additional setup after loading the view.
    }
    
    func swipe()
       {
       let gesture = UISwipeGestureRecognizer(target: self, action: #selector(dismissVC))
               gesture.direction = .down
               view.isUserInteractionEnabled = true // For UIImageView
               view.addGestureRecognizer(gesture)
           }
    @objc
    private func dismissVC() {
        dismiss(animated: true)
    }


}
