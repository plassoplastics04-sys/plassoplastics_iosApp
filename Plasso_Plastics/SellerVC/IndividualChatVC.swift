//
//  IndividualChatVC.swift
//  Plasso_Plastics
//
//  Created by Admin on 13/01/22.
//

import UIKit
import IQKeyboardManagerSwift

class IndividualChatVC: UIViewController {

    
 
    
    
    
// MARK: - Outlet's
    @IBOutlet weak var bottomView: NSLayoutConstraint!
    @IBOutlet weak var btnBottom: NSLayoutConstraint!
    @IBOutlet weak var lblid: UILabel!
    @IBOutlet weak var lblname: UILabel!
    @IBOutlet weak var txtViewmsg: UITextView!
    @IBOutlet weak var tblView: UITableView!
    @IBOutlet weak var viewBack: UIView!

//MARK: - Property's
    var details = [ChatDetails]()
    var message : [String] = []
    var name : String?
    var index : Int?
    var timer = Timer()
    
    
//MARK: - View Life Cycle
    override func viewDidLoad() {
        super.viewDidLoad()
        IQKeyboardManager.shared.enable = false
        initSetup()
        hitApi()
        lblname.text = name
        lblid.text = "Request Id :" + "  " + String(index ?? 0)
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(true)
        timer = Timer.scheduledTimer(timeInterval: 5.0, target: self, selector: #selector(FireTimer), userInfo: nil, repeats: true)
    }
    override func viewWillDisappear(_ animated: Bool) {
           timer.invalidate()
        }
    
//MARK: - Action's
    @IBAction func btnsend(_ sender: Any) {
        SendMessage()
     }
    
    @IBAction func btnBack(_ sender: Any) {
        popup()
       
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
            self.hitApi()
            print("Timer fired!")
        }
}

//MARK: - Initial Setup
extension IndividualChatVC{
    func initSetup(){
        tblView.delegate = self
        tblView.dataSource = self
        tblView.scrollsToTop = true
        viewBack.roundUpperBothCorner(cornerRadius: 36)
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

//MARK: - Extension UI Table View Delegate
extension IndividualChatVC: UITableViewDelegate{
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
    
}

//MARK: - Extension Table View Data Source
extension IndividualChatVC : UITableViewDataSource{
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
//MARK: - Extension api
extension IndividualChatVC{
    func hitApi(){
        ChatViewModel.shared.SellerChatDetail(ProductId: index){
            [unowned self] data in
            switch data{
            case .success(let data , _):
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
//MARK: - Send Api
    func SendMessage(){
        ChatViewModel.shared.SellerMessage(ProductId: index, Message: txtViewmsg.text){
            [unowned self] data in
            switch data{
            case .success(_ , _):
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



