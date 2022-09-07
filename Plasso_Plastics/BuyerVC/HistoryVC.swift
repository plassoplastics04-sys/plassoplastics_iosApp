//
//  HistoryVC.swift
//  Plasso_Plastics
//
//  Created by Admin on 25/01/22.
//

import UIKit

class HistoryVC: UIViewController {

    @IBOutlet weak var FileterBtn: UIButton!
    @IBOutlet weak var tblView: UITableView!
    @IBOutlet weak var viewTop: UIView!
    @IBOutlet weak var imgHistory: UIImageView!
    @IBOutlet weak var lblHistory: UILabel!
    
    var historyArray = [status]()
    var testData : statusBuyer?
    var pageCount = 1
    var isLoadingList : Bool = false
    var type = 0
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setui()
        historyArray.removeAll()
         //hitApi()
//        Request.shared.selectedScrapId.removeAll()
//        Request.shared.selectedScrap.removeAll()
            Request.shared.FromDate = ""
            Request.shared.toDate = ""
        // Do any additional setup after loading the view.
    }
    
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(true)
        historyArray.removeAll()
        hitApi()
        Request.shared.selectedScrapId.removeAll()
        Request.shared.selectedScrap.removeAll()
        Request.shared.FromDate = ""
        Request.shared.toDate = ""
    }
    
    @IBAction func btnFilter(_ sender: Any) {
        let vc = self.storyboard?.instantiateViewController(withIdentifier: "FilterViewController") as! FilterViewController
        vc.callBack = {
            self.historyArray.removeAll()
            self.pageCount = 1
            self.hitApi()
        }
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
        
        if historyArray[indexPath.row].validity == ""{
            cell.viewBackValid.isHidden = true
            cell.heightViewBottom.constant = 0.1
            cell.viewbottom.isHidden = true
        } else {
            
            cell.viewBackValid.isHidden = false
            cell.viewbottom.isHidden = false
            cell.heightViewBottom.constant = 35
            cell.lblValidDate.text =  "\("valid till") \(historyArray[indexPath.row].validity ?? "")"
            
        }
        if historyArray[indexPath.row].product_type == 0{
            cell.lblRequestType.text = "Marketplace"
            cell.lblRequestType.textColor = UIColor.init(hexString: "#6BB74F")
            cell.viewRequestType.backgroundColor = UIColor.init(hexString: "#6BB74F", alpha: 0.14)
            cell.imgRequestType.image = UIImage(named: "marketPlace")
        }else{
            cell.lblRequestType.text = "Custom"
            cell.lblRequestType.textColor = UIColor.init(hexString: "#FCAC0D")
            cell.viewRequestType.backgroundColor = UIColor.init(hexString: "#FCAC0D", alpha: 0.14)
            cell.imgRequestType.image = UIImage(named: "custom")
            
        }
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
        vc.pushType = 1
        vc.Id = historyArray[indexPath.row].id ?? 0
        vc.type = 3
        UIApplication.topViewController()?.navigationController?.pushViewController(vc, animated: true)

    }
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        let offset = scrollView.contentOffset.y
        let contenHeight = scrollView.contentSize.height
        if offset > contenHeight - scrollView.frame.height && testData?.total ?? 0 > historyArray.count{
            if !isLoadingList{
            self.isLoadingList = true
            pageCount = pageCount + 1
            hitApi()
        }
    }
}
}


extension HistoryVC {
    func hitApi(){
        HomeViewModel.shared.buyerStatus(type: 3, page: pageCount, fromDate: "", toDate: ""){
            [unowned self] data in
            switch data{
            case .success(let data , let code):
                if let count = data?.data?.count , count > 0{
                    for i in 0...count - 1{
                        self.historyArray.append((data?.data?[i])!)
                        type = 1
                    }
                }
             isLoadingList = false
                tblView.reloadData()
                hide()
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
            tblView.isHidden = false
            imgHistory.isHidden = true
            lblHistory.isHidden = true
            setui()
        }
    }
    func hide(){
        if type == 1{
            FileterBtn.isHidden = false
        }
        else{
            FileterBtn.isHidden = true
        }
    }
}
