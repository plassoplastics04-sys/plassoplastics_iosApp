//
//  NotificationViewController.swift
//  Plasso_Plastics
//
//  Created by Admin on 27/01/22.
//

import UIKit

class NotificationViewController: UIViewController {

    
    var details = ["1", "2", "3", "4", "5", "6", "7"]
    var Details : NotificationData?
    var notificatioArray = [Notifications]()
    
    @IBOutlet weak var tblView: UITableView!
    @IBOutlet weak var UiView: UIView!
    override func viewDidLoad() {
        super.viewDidLoad()
       hitApi()
        initSetup()
        UiView.backgroundColor =  UIColor.init(red: 0/255, green: 0/255, blue: 0/255, alpha: 0.06)
        // Do any additional setup after loading the view.
    }
    

    @IBAction func btnBack(_ sender: Any) {
        popup()
    }
    

}

extension NotificationViewController{
    func initSetup(){
        tblView.delegate = self
        tblView.dataSource = self
        tblView.backgroundColor =  UIColor.init(red: 0/255, green: 0/255, blue: 0/255, alpha: 0.06)
        tblView.register(UINib(nibName: "NotificationCell", bundle: nil),forCellReuseIdentifier: "NotificationCell")
        
    }
}
//MARK: - Extension Table view Delegate
extension NotificationViewController : UITableViewDelegate{
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        return UITableView.automaticDimension
    }
    func numberOfSections(in tableView: UITableView) -> Int {
        return Details?.notification?.count ?? 0
    }
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return Details?.notification?[section].list?.count ?? 0
       
    }
}

//MARK: - Extension Table view Data Source
extension NotificationViewController : UITableViewDataSource{
   
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "NotificationCell", for: indexPath) as? NotificationCell else {
            fatalError("wrong")
        }
        
        
        cell.lblMessage.text = Details?.notification?[indexPath.section].list?[indexPath.row].message
        //cell.viewBack.layer.cornerRadius = 12
        let value = Details?.notification?[indexPath.section].list?.count ?? 0
        if Details?.notification?[indexPath.section].list?.count == 1{
            cell.viewBack.layer.cornerRadius = 12
            cell.BootomView.isHidden = true
        }
        else {
           if indexPath.row == 0{
               cell.BootomView.isHidden = false
            cell.viewBack.roundUpperBothCorner(cornerRadius: 12)
           }
            else if value - 1 ==  indexPath.row
            {
                cell.BootomView.isHidden = true
            cell.viewBack.roundLowerBothCorner(cornerRadius: 12)
          }
        else{
            cell.clipsToBounds = true
            cell.BootomView.isHidden = false
            cell.viewBack.layer.cornerRadius = 0

        }
        }
        

        cell.lblTime.text = notificatioArray[indexPath.section].list?[indexPath.row].time
        cell.selectionStyle = .none
        
        
        return cell
    }
    
   
    
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        let cell = tableView.dequeueReusableCell(withIdentifier: "NotificationBuyerHeader")  as? NotificationBuyerHeader
        
        cell?.lblRecent.text = Details?.notification?[section].date
        return cell
    }
    
    
}

extension NotificationViewController{
    func hitApi(){
        HomeViewModel.shared.notificationBuyer(){ [unowned self]
            data  in
            print(data)
            
            switch data{
            case .success(let data , let code):
               // print(order?.id)
                self.Details = data
                if let count = data?.notification?.count , count > 0{
                    for i in 0...count - 1{
                    self.notificatioArray.append((data?.notification?[i])!)
                    }
                }
//                if let counts =  Notifications.list?.count ?? 0 > 0{
//                    for i in 0...counts - 1{
//                        self.listArr.append(Notification.list?[i])
//                    }
//                }
                tblView.reloadData()
                break
            case .failure(_):
                break
            }
    }
    }
}
        

