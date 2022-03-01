//
//  IndividualChatVC.swift
//  Plasso_Plastics
//
//  Created by Admin on 13/01/22.
//

import UIKit

class IndividualChatVC: UIViewController {

    
    var details = ["1", "2", "3", "4", "5"]
    var message : [String] = []
    
    @IBOutlet weak var lblid: UILabel!
    @IBOutlet weak var lblname: UILabel!
    @IBOutlet weak var txtViewmsg: UITextView!
    @IBOutlet weak var tblView: UITableView!
    @IBOutlet weak var viewBack: UIView!
    override func viewDidLoad() {
        super.viewDidLoad()
        initSetup()
        // Do any additional setup after loading the view.
    }
    
    @IBAction func btnsend(_ sender: Any) {
    }
    
    @IBAction func btnBack(_ sender: Any) {
        popup()
    }
}

extension IndividualChatVC{
    func initSetup(){
        tblView.delegate = self
        tblView.dataSource = self
        viewBack.roundUpperBothCorner(cornerRadius: 36)
        tblView.register(UINib(nibName: "senderCell", bundle: nil), forCellReuseIdentifier: "senderCell")
        tblView.register(UINib(nibName: "ReceiverCell", bundle: nil), forCellReuseIdentifier: "ReceiverCell")
    }
}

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
        
        if indexPath.row == 2{
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "ReceiverCell", for: indexPath) as? ReceiverCell else {
            fatalError("UserCell cell could not initialize")
        }
        return cell
        }
    else {
            guard let cell = tableView.dequeueReusableCell(withIdentifier: "senderCell", for: indexPath) as? senderCell else {
                fatalError("UserCell cell could not initialize")
            }
            return cell
            }
}
}
