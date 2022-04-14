//
//  IndividualViewController.swift
//  Plasso_Plastics
//
//  Created by Admin on 27/01/22.
//

import UIKit
import IBAnimatable
import IQKeyboardManagerSwift

class IndividualViewController: UIViewController {
    
    
    @IBOutlet weak var bottomView: NSLayoutConstraint!
    @IBOutlet weak var txtViewMsg: AnimatableTextView!
    @IBOutlet weak var tblView: UITableView!
    @IBOutlet weak var viewBack: UIView!
    @IBOutlet weak var lblname: UILabel!
    @IBOutlet weak var lblid: UILabel!
    @IBOutlet weak var txtViewmsg: AnimatableTextView!
    
    
    
    var details = [ChatDetails]()
    var message : [String] = []
    var name : String?
    var index : Int?
    var timer = Timer()
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        IQKeyboardManager.shared.enable = false
        initSetup()
        hitApi()
        lblname.text = name
        lblid.text = "Order Id :" + "  " + String(index ?? 0)
        // Do any additional setup after loading the view.
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(true)
        timer = Timer.scheduledTimer(timeInterval: 5.0, target: self, selector: #selector(FireTimer), userInfo: nil, repeats: true)
    }
    
    override func viewWillDisappear(_ animated: Bool) {
           timer.invalidate()
        IQKeyboardManager.shared.enable = true
        }
    
    @IBAction func btnBack(_ sender: Any) {
        popup()
     
    }
    
    @IBAction func btnSendMessage(_ sender: Any) {
        SendMessage()
    }
    
    
    func scrollToBottom()
        {
            DispatchQueue.main.async
            {
                if self.details.count == 0
                {
                    return
                }
                else
                {
                    let indexPath = IndexPath(row: self.details.count-1, section: 0)
                    self.tblView.scrollToRow(at: indexPath, at: .bottom, animated: false)
                }
            }
        }
    @objc func FireTimer() {
       // details.removeAll()
            self.hitApi()
            print("Timer fired!")
        }
    
}
extension IndividualViewController{
    func initSetup(){
        viewBack.roundUpperBothCorner(cornerRadius: 30)
            tblView.delegate = self
        tblView.dataSource = self
        tblView.scrollsToTop = true
        tblView.register(UINib(nibName: "senderCell", bundle: nil), forCellReuseIdentifier: "senderCell")
    tblView.register(UINib(nibName: "ReceiverCell", bundle: nil), forCellReuseIdentifier: "ReceiverCell")
        NotificationCenter.default.addObserver(self, selector: #selector(keyboardwillShow(notification:)), name: UIResponder.keyboardWillShowNotification, object: nil)
                NotificationCenter.default.addObserver(self, selector: #selector(keyboardwillHide), name: UIResponder.keyboardWillHideNotification, object: nil)

            }
            @objc private func keyboardwillShow(notification:NSNotification){
                if let keyboardFrame:NSValue = notification.userInfo?[UIResponder.keyboardFrameEndUserInfoKey] as? NSValue {
                    let keyboardHeight = keyboardFrame.cgRectValue.height
                    bottomView.constant = keyboardHeight - 15
                }
                
            }
            @objc private func keyboardwillHide(){
                bottomView.constant = 0
    }
    
}

extension IndividualViewController: UITableViewDelegate{
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
        
    }
}

//MARK: - Extension Table View Data Source

extension IndividualViewController : UITableViewDataSource{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return details.count
    }
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        if details[indexPath.row].isSender == 1{
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "ReceiverCell", for: indexPath) as? ReceiverCell else {
            fatalError("UserCell cell could not initialize")
        }
            cell.lblMessage.text = details[indexPath.row].message
            cell.lblTime.text = details[indexPath.row].time
            
        return cell
        }
    else {
            guard let cell = tableView.dequeueReusableCell(withIdentifier: "senderCell", for: indexPath) as? senderCell else {
                fatalError("UserCell cell could not initialize")
            }
           cell.lblMessage.text = details[indexPath.row].message
           cell.lblTime.text = details[indexPath.row].time
            return cell
            }
}
    
}


extension IndividualViewController{
    func hitApi(){
        ChatViewModel.shared.BuyerChatDetails(ProductId: index){
            [unowned self] data in
            switch data{
            case .success(let data , let code):
                details.removeAll()
                if let count = data?.count , count > 0{
                    for i in 0...count - 1{
                        self.details.append((data?[i])!)
                    }
                }
                
                
                tblView.reloadData()
                scrollToBottom()
                break
            case .failure(_):
                break
            }
        }
    }
    
    func SendMessage(){
        ChatViewModel.shared.BuyerSendMessage(ProductId: index, Message: txtViewmsg.text){
            [unowned self] data in
            switch data{
            case .success(let data , let code):
                txtViewmsg.text = ""
                hitApi()
                tblView.reloadData()
                scrollToBottom()
                break
            case .failure(_):
                break
            }
        }
    }
    
}
