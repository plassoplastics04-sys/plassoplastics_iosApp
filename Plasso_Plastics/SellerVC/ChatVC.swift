//
//  ChatVC.swift
//  Plasso_Plastics
//
//  Created by Admin on 13/01/22.
//

import UIKit

class ChatVC: UIViewController {

    
    @IBOutlet weak var viewBack: UIView!
    @IBOutlet weak var viewTop: UIView!
    @IBOutlet weak var tblView: UITableView!
    
    var details = ["1", "2", "3", "4", "5", "6"]
    var detail:[String] = []
    override func viewDidLoad() {
        super.viewDidLoad()
        if details.count == 0{
            tblView.isHidden = true
        }
        else{
            initSetup()
        }
        // Do any additional setup after loading the view.
    }

    @IBAction func btnBack(_ sender: Any) {
        popup()
    }
    @IBAction func btnSearch(_ sender: Any) {
    }
}


extension ChatVC {
    func initSetup(){
        tblView.delegate = self
        tblView.dataSource = self
        tblView.isUserInteractionEnabled = true
        tblView.register(UINib(nibName: "ChatTableCell", bundle: nil),forCellReuseIdentifier: "ChatTableCell")

    }
}
//MARK: - Extension Table view Delegate
extension ChatVC : UITableViewDelegate{
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
}
//MARK: - Extension Table view Data Source
extension ChatVC : UITableViewDataSource{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return details.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "ChatTableCell", for: indexPath) as? ChatTableCell else {
            fatalError("wrong")
        }
        cell.selectionStyle = .none
        //cell.btnClick.setImage(#imageLiteral(resourceName: "ic_Chat"), for: .normal)
        //cell.btnClick.isHidden = true
     //  cell.ViewBack.backgroundColor = UIColor.white
        return cell
    }
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let vc = self.storyboard?.instantiateViewController(withIdentifier: "IndividualChatVC") as! IndividualChatVC
          self.navigationController?.pushViewController(vc, animated: true)
    }
}


