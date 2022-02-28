//
//  FilterViewController.swift
//  Plasso_Plastics
//
//  Created by Admin on 27/01/22.
//

import UIKit
import IBAnimatable

class FilterViewController: UIViewController {

    
    
    @IBOutlet weak var tfScrapType: AnimatableTextField!
    @IBOutlet weak var fromDate: AnimatableTextField!
    @IBOutlet weak var tfToDate: AnimatableTextField!
    
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        swipe()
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

    @IBAction func btnScrapType(_ sender: Any) {
    }
    @IBAction func btnFromDate(_ sender: Any) {
    }
    
    @IBAction func btnToDate(_ sender: Any) {
    }
    
    @IBAction func btnSaveChnages(_ sender: Any) {
    }
    
}
