//
//  HistoryVC.swift
//  Plasso_Plastics
//
//  Created by Admin on 25/01/22.
//

import UIKit

class HistoryVC: UIViewController {

    @IBOutlet weak var tblView: UITableView!
    @IBOutlet weak var viewTop: UIView!
    @IBOutlet weak var imgHistory: UIImageView!
    @IBOutlet weak var lblHistory: UILabel!
    
    var historyArray = [status]()
 //   var reversedNames = [status]()
    var testData : statusBuyer?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setui()
         hitApi()
       
        
        // Do any additional setup after loading the view.
    }
    @IBAction func btnFilter(_ sender: Any) {
        let vc = self.storyboard?.instantiateViewController(withIdentifier: "FilterViewController") as! FilterViewController
        vc.modalPresentationStyle = .overFullScreen
        present(vc, animated: true, completion: nil)
    }
    
}

extension HistoryVC {
    func setui()
    {
        viewTop.dropShadow()
        tblView.backgroundColor = UIColor.init(red: 0/255, green: 0/255, blue: 0/255, alpha: 0.06)
        self.tblView.delegate = self
        tblView.isUserInteractionEnabled = true
        self.tblView.dataSource = self
        tblView.register(UINib(nibName: "OrderDetailCell", bundle: nil),forCellReuseIdentifier: "OrderDetailCell")
        
    }
    
}

extension HistoryVC: UITableViewDelegate,UITableViewDataSource
{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return historyArray.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "OrderDetailCell", for: indexPath) as? OrderDetailCell else {
            fatalError("wrong")
        }
       cell.selectionStyle = .none
       cell.viewBack.layer.cornerRadius = 16.0
       cell.viewBack.dropShadows()
       cell.contentView.backgroundColor = .clear
        cell.lblweight.text = historyArray[indexPath.row].quantity ?? ""
        cell.lblAmount.text = historyArray[indexPath.row].price
         cell.lblType.text = historyArray[indexPath.row].details?.scrap_type?.scrap_type_name
        cell.lblDate.text = historyArray[indexPath.row].requested_on
        if (historyArray[indexPath.row].request_images?.count) != 0{
        cell.img.kf.setImage(with: URL(string: "\(historyArray[indexPath.row].request_images?[0].image ?? "")"), placeholder: nil, options: nil)
        }else{
            cell.img.image = UIImage(named: "Mask Group 20")
        }
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return  UITableView.automaticDimension
    }
    
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let vc = ( self.storyboard?.instantiateViewController(withIdentifier: "RequestDetailViewController") as? RequestDetailViewController)!
        vc.Id = historyArray[indexPath.row].id ?? 0
        UIApplication.topViewController()?.navigationController?.pushViewController(vc, animated: true)

    }
}


extension HistoryVC {
    func hitApi(){
        HomeViewModel.shared.buyerStatus(type: 3, page: 1, fromDate: "", toDate: ""){
            [unowned self] data in
           
            switch data{
                
                
            case .success(let data , let code):
                if let count = data?.data?.count , count > 0{
                    for i in 0...count - 1{
                        self.historyArray.append((data?.data?[i])!)
                    }
                   // statusarray = Array(reversedNames.reversed())
                }
             
                tblView.reloadData()
                check()
                break
            case .failure(_):
                break
            }
    }
    }
    
    
    func check(){
        if historyArray.count == 0{
            tblView.isHidden = true
        }
        else{
            imgHistory.isHidden = true
            lblHistory.isHidden = true
            setui()
        }
    }
}
