//
//  ChatViewController.swift
//  Plasso_Plastics
//
//  Created by Admin on 27/01/22.
//

import UIKit

class ChatViewController: UIViewController {

    @IBOutlet weak var viewBack: UIView!
    @IBOutlet weak var tblView: UITableView!
    override func viewDidLoad() {
        super.viewDidLoad()
        initSetup()
       
    }
    

    @IBAction func btnBack(_ sender: Any) {
        popup()
    }
    
    @IBAction func btnSearch(_ sender: Any) {
    }
}
extension ChatViewController{
    func initSetup(){
        viewBack.dropShadow()
        tblView.delegate = self
        tblView.dataSource = self
        tblView.backgroundColor =  UIColor.init(red: 0/255, green: 0/255, blue: 0/255, alpha: 0.06)
        tblView.isUserInteractionEnabled = true
        tblView.register(UINib(nibName: "ChatTableCell", bundle: nil),forCellReuseIdentifier: "ChatTableCell")
    }
}


extension ChatViewController : UITableViewDelegate,UITableViewDataSource{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        10
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "ChatTableCell", for: indexPath) as? ChatTableCell else{
            fatalError("Wrong")
        }
        cell.selectionStyle = .none
        return cell
    }
    
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let vc = self.storyboard?.instantiateViewController(withIdentifier: "IndividualViewController") as! IndividualViewController
          self.navigationController?.pushViewController(vc, animated: true)
    }
}
