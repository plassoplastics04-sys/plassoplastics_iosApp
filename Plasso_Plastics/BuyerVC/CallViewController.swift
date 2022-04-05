//
//  CallViewController.swift
//  Plasso_Plastics
//
//  Created by Admin on 27/01/22.
//

import UIKit

class CallViewController: UIViewController {

    var number = Int()
    var orderId = Int()
    var callBAck:(()->())?
    
    @IBOutlet weak var viewBack: UIView!
    override func viewDidLoad() {
        super.viewDidLoad()
        hitApi()
        swipe()
        viewBack.roundUpperBothCorner(cornerRadius: 30)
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

    @IBAction func btnCall(_ sender: Any) {
        let app = UIApplication.shared
        let number = URL(string: "tel://\(number)")
        if app.canOpenURL(number!){
            app.open(number! )
    }
    }
    
    @IBAction func btnMSg(_ sender: Any) {
        self.callBAck?()
        dismiss(animated: false)
    }
}



extension CallViewController{
    
    func hitApi(){
        AuthenticationViewModel.shared.Call(){ [unowned self]
            data  in
            print(data)
            switch data{
            case .success(let order , let code):
                number = order?.mobile_no ?? 0
                break
            case .failure(_):
                break
            }
    }
}
}
