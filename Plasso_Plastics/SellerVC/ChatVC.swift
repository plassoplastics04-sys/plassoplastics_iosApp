//
//  ChatVC.swift
//  Plasso_Plastics
//
//  Created by Admin on 13/01/22.
//

import UIKit
import IBAnimatable



class ChatVC: UIViewController {
    
    
    @IBOutlet weak var tfSearch: AnimatableTextField!
    @IBOutlet weak var viewBack: UIView!
    @IBOutlet weak var viewTop: UIView!
    @IBOutlet weak var tblView: UITableView!
    @IBOutlet weak var lblMsg: UILabel!
    @IBOutlet weak var imgmsg: UIImageView!
    
    
    var  Dates : [String] = []
    let datePicker = UIDatePicker()
    
    var details = [Chatlist]()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        tfSearch.delegate = self
        lblMsg.isHidden = true
        imgmsg.isHidden = true
        // Do any additional setup after loading the view.
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(true)
        details.removeAll()
        hitApi()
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
       tblView.backgroundColor = UIColor.init(red: 0/255, green: 0/255, blue: 0/255, alpha: 0.06)
       // viewBack.backgroundColor = UIColor.init(red: 0/255, green: 0/255, blue: 0/255, alpha: 0.06)
       // viewTop.dropShadows()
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
        cell.lblMsg.text = details[indexPath.row].message
        cell.lblOrderId.text = "Request Id :" + "  " + String(details[indexPath.row].request_id ?? 0)
        cell.lblName.text = details[indexPath.row].scrap_type
      //  cell.lblDay.text = details[indexPath.row].message_date
        
        let dateFormatterGet = DateFormatter()
                dateFormatterGet.dateFormat = "MM-dd-yyyy"
        datePicker.minimumDate = Calendar.current.date(byAdding: .year, value: 0, to: Date())
                 // Convert Date to String
                 let current_date_get =  dateFormatterGet.string(from: datePicker.minimumDate!)
        print(current_date_get)
        
       let date_get =  self.getFormattedDate(strDate: details[indexPath.row].message_date!, currentFomat: "dd MMM yyyy", expectedFromat: "MM-dd-yyyy")
        cell.imgView.kf.setImage(with: URL(string: "\(details[indexPath.row].request_image?.image ?? "")"), placeholder: nil, options: nil)
       
        let today = Date()
        let format = DateFormatter()
        let modifiedDate = Calendar.current.date(byAdding: .day, value: -1, to: today)!
        format.dateFormat = "yyyy-MM-dd HH:mm:ss Z"
        let finalDate = format.string(from: modifiedDate)

        let newDate = self.getFormattedDate(strDate: finalDate, currentFomat: "yyyy-MM-dd HH:mm:ss Z", expectedFromat: "MM-dd-yyyy")
        print(modifiedDate)
        
        if current_date_get == date_get {
            cell.lblDay.text = "Today"
        }
        
        else if date_get == newDate {
            cell.lblDay.text = "Yesterday"
        }
        else{
            cell.lblDay.text = details[indexPath.row].message_date
            
        }
        return cell
    }
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let vc = self.storyboard?.instantiateViewController(withIdentifier: "IndividualChatVC") as! IndividualChatVC
        vc.index = details[indexPath.row].request_id
        vc.name = details[indexPath.row].scrap_type
        self.navigationController?.pushViewController(vc, animated: true)
    }
}

extension ChatVC{
func getFormattedDate(strDate: String , currentFomat:String, expectedFromat: String) -> String{
    let dateFormatterGet = DateFormatter()
    dateFormatterGet.dateFormat = currentFomat

    let date : Date = dateFormatterGet.date(from: strDate) ?? Date()

    dateFormatterGet.dateFormat = expectedFromat
    return dateFormatterGet.string(from: date)
}
}

extension ChatVC{
    func hitApi(){
        ChatViewModel.shared.SellerChatList(search: tfSearch.text){
            [unowned self] data in
            details.removeAll()
            switch data{
            case .success(let data , let code):
                if let count = data?.count , count > 0{
                    for i in 0...count - 1{
                        self.details.append((data?[i])!)
                    }
                }
                tblView.reloadData()
                Show()
                break
            case .failure(_):
                break
            }
        }
    }
    
    func Show(){
        if details.count == 0{
            lblMsg.isHidden = false
            imgmsg.isHidden = false
            tblView.isHidden = true
        }
        else{
            tblView.isHidden = false
            lblMsg.isHidden = true
            imgmsg.isHidden = true
            initSetup()
        }
    }
}

extension ChatVC : UITextFieldDelegate{
    func textFieldDidEndEditing(_ textField: UITextField) {
        hitApi()
    }
     
        
    
}

