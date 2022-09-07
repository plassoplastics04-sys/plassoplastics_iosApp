//
//  Historyvc.swift
//  Plasso_Plastics
//
//  Created by Udit Rajput on 13/09/21.
//

import UIKit

class Historyvc: UIViewController {
   
// MARK: - Outlet's
    @IBOutlet weak var tvlHistory: UITableView!
    @IBOutlet weak var viewBack: UIView!
    @IBOutlet weak var imgHistory: UIImageView!
    @IBOutlet weak var lblHistory: UILabel!
    @IBOutlet weak var FilterBtn: UIButton!
    

// MARK: - Property's
    var HistoryArray = [status]()
    var testData : statusBuyer?
    var pageCount = 1
    var type = 0
    var isLoadingList : Bool = false

//MARK: - View Life Cycle
    override func viewDidLoad() {
        super.viewDidLoad()
        self.setui()
        HistoryArray.removeAll()
          //hitApi()
//        Request.shared.selectedScrapId.removeAll()
//        Request.shared.selectedScrap.removeAll()
        Request.shared.FromDate = ""
        Request.shared.toDate = ""
       
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(true)
        HistoryArray.removeAll()
        hitApi()
        Request.shared.selectedScrapId.removeAll()
        Request.shared.selectedScrap.removeAll()
        Request.shared.FromDate = ""
        Request.shared.toDate = ""
    }
// MARK: - Action's
    @IBAction func btnFilter(_ sender: Any) {
        let vc = self.storyboard?.instantiateViewController(withIdentifier: "FilterVc") as! FilterVc
        vc.callBAck = {
            self.HistoryArray.removeAll()
           
            self.pageCount = 1
            self.hitApi()
        }
        //vc.Push = 1
        vc.modalPresentationStyle = .overFullScreen
        present(vc, animated: true, completion: nil)
    }
    
    
//MARK: - SetUi
    func setui()
    {
        viewBack.dropShadow()
        tvlHistory.backgroundColor = UIColor.init(red: 0/255, green: 0/255, blue: 0/255, alpha: 0.06)
        self.tvlHistory.delegate = self
        tvlHistory.isUserInteractionEnabled = true
        self.tvlHistory.dataSource = self
        tvlHistory.register(UINib(nibName: "RequestCell", bundle: nil),forCellReuseIdentifier: "RequestCell")
        
    }
    
    
}

//MARK: - extension UITableViewDelegate,UITableViewDataSource
extension Historyvc: UITableViewDelegate,UITableViewDataSource
{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
         return HistoryArray.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "RequestCell", for: indexPath) as? RequestCell else {
            fatalError("wrong")
        }
        cell.selectionStyle = .none
        cell.Viewback.layer.cornerRadius = 16.0
        cell.Viewback.dropShadows()
        cell.img.layer.cornerRadius = 12
        cell.lblWeight.text = "\(HistoryArray[indexPath.row].quantity ?? "")\(HistoryArray[indexPath.row].quantity_unit?.unit_name ?? "")"
        cell.lbl_Amount.text = "\("₹") \(HistoryArray[indexPath.row].price ?? "")"
        cell.lbltypeItem.text = HistoryArray[indexPath.row].details?.scrap_type?.scrap_type_name
        cell.lblDate.text = HistoryArray[indexPath.row].requested_on
        if (HistoryArray[indexPath.row].request_images?.count) != 0{
        cell.img.kf.setImage(with: URL(string: "\(HistoryArray[indexPath.row].request_images?[0].image ?? "")"), placeholder: nil, options: nil)
        }else{
            cell.img.image = UIImage(named: "photo.artframe")
        }
        
        if HistoryArray[indexPath.row].product_type == 0{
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

        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return  UITableView.automaticDimension
    }
    
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let vc = (AppStoryboard.Main.instance.instantiateViewController(withIdentifier: "OrderDetailVc") as? OrderDetailVc)!
        vc.hidesBottomBarWhenPushed = true
        vc.Id = HistoryArray[indexPath.row].id ?? 0
        vc.pushType = 1
        vc.type = 3
        UIApplication.topViewController()?.navigationController?.pushViewController(vc, animated: true)
    }
    
    
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        let offset = scrollView.contentOffset.y
        let contenHeight = scrollView.contentSize.height
        if offset > contenHeight - scrollView.frame.height && testData?.total ?? 0 > HistoryArray.count{
            if !isLoadingList{
            self.isLoadingList = true
            pageCount = pageCount + 1
            hitApi()
        }
    }
}
}







// MARK: - Extension Api
extension Historyvc {
    func hitApi(){
        HomeViewModel.shared.Status(type: 3, page: pageCount, fromDate: "", toDate: "" ) { [unowned self]
            data in
            print(data)
            
            switch data{
            case .success(let data , let code):
                testData = data
               // HistoryArray.removeAll()
                if let count = data?.data?.count , count > 0{
                    for i in 0...count - 1{
                        self.HistoryArray.append((data?.data?[i])!)
                        type = 1
                    }
                }
                isLoadingList = false
                tvlHistory.reloadData()
                check()
                hide()
                break
            case .failure(_):
                break
            }
        }
    }
    
    func check(){
        if HistoryArray.count == 0{
            tvlHistory.isHidden = true
        }
        else{
            tvlHistory.isHidden = false
            imgHistory.isHidden = true
            lblHistory.isHidden = true
            setui()
        }
    }
    func hide(){
        if type == 1{
            FilterBtn.isHidden = false
        }
        else{
            FilterBtn.isHidden = true
        }
    }
}
