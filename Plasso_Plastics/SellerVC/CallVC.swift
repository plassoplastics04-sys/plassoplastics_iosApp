//
//  CallVC.swift
//  Plasso_Plastics
//
//  Created by Admin on 24/01/22.
//

import UIKit

class CallVC: UIViewController {
//MARK: - Outlet's
    @IBOutlet weak var viewBack: UIView!
    
//MARK: - property's
    var number = Int()
    var orderId = Int()
    var callBAck:(()->())?

//MARK: - View Life Cycle
    override func viewDidLoad() {
        super.viewDidLoad()
        swipe()
        hitApi()
        viewBack.roundUpperBothCorner(cornerRadius: 30)
            
    }
//MARK: - Swipe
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
//MARK: - Action's
    @IBAction func btnCall(_ sender: Any) {
        let app = UIApplication.shared
        let number = URL(string: "tel://\(number)")
        if app.canOpenURL(number!){
            app.open(number! )
    }
    
    }
    
    
    @IBAction func btnMsg(_ sender: Any) {
        self.callBAck?()
        dismiss(animated: false)
//        let vc = self.storyboard?.instantiateViewController(withIdentifier: "IndividualChatVC") as! IndividualChatVC
//         vc.index = orderId
//        self.navigationController?.pushViewController(vc, animated: true)
}
}

//MARK: Extension Api
extension CallVC{
    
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
