//
//  NotificationVC.swift
//  Plasso_Plastics
//
//  Created by Admin on 13/01/22.
//

import UIKit

class NotificationVC: UIViewController {

//MARK: - Outlet's
    @IBOutlet weak var tblView: UITableView!
    @IBOutlet weak var viewBack: UIView!
    
//MARK: - Property's
    var Details : NotificationData?
    var notificatioArray = [Notifications]()
    var  Dates : [String] = []
    let datePicker = UIDatePicker()
    
//MARK: - View Life Cycle
    override func viewDidLoad()
  
    {
        super.viewDidLoad()
        hitApi()
        initSetup()
        viewBack.backgroundColor =  UIColor.init(red: 0/255, green: 0/255, blue: 0/255, alpha: 0.06)
        
    }
//MARK: - Action's
    @IBAction func btnBack(_ sender: Any) {
        popup()
    }
    

}

//MARK: - Extension
extension NotificationVC{
    func initSetup(){
        tblView.delegate = self
        tblView.dataSource = self
        tblView.backgroundColor =  UIColor.init(red: 0/255, green: 0/255, blue: 0/255, alpha: 0.06)
        tblView.register(UINib(nibName: "NotificationCell", bundle: nil),forCellReuseIdentifier: "NotificationCell")
        
    }
}
//MARK: - Extension Table view Delegate
extension NotificationVC : UITableViewDelegate{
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
extension NotificationVC : UITableViewDataSource{
   
    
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
        let cell = tableView.dequeueReusableCell(withIdentifier: "NotificatioheaderCell")  as? NotificatioheaderCell
        
        let dateFormatterGet = DateFormatter()
                dateFormatterGet.dateFormat = "MM-dd-yyyy"
        datePicker.minimumDate = Calendar.current.date(byAdding: .year, value: 0, to: Date())
                 // Convert Date to String
                 let current_date_get =  dateFormatterGet.string(from: datePicker.minimumDate!)
        print(current_date_get)
        let date_get =  self.getFormattedDate(strDate: (Details?.notification?[section].date)!, currentFomat: "dd MMM yyyy", expectedFromat: "MM-dd-yyyy")
        let today = Date()
        let format = DateFormatter()
        let modifiedDate = Calendar.current.date(byAdding: .day, value: -1, to: today)!
        format.dateFormat = "yyyy-MM-dd HH:mm:ss Z"
        let finalDate = format.string(from: modifiedDate)

        let newDate = self.getFormattedDate(strDate: finalDate, currentFomat: "yyyy-MM-dd HH:mm:ss Z", expectedFromat: "MM-dd-yyyy")
        print(modifiedDate)
        
        if current_date_get == date_get {
            cell?.lblHeader.text = "Recent"
        }
        
        else if date_get == newDate {
            cell?.lblHeader.text = "Yesterday"
        }
        else{
            cell?.lblHeader.text = Details?.notification?[section].date
            
        }

        
        return cell
    }
    
    
}
//MARK: - Extension Api
extension NotificationVC{
    func hitApi(){
        HomeViewModel.shared.notification(){ [unowned self]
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

extension NotificationVC{
func getFormattedDate(strDate: String , currentFomat:String, expectedFromat: String) -> String{
    let dateFormatterGet = DateFormatter()
    dateFormatterGet.dateFormat = currentFomat

    let date : Date = dateFormatterGet.date(from: strDate) ?? Date()

    dateFormatterGet.dateFormat = expectedFromat
    return dateFormatterGet.string(from: date)
}
}
