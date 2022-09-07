//
//  Statusvc.swift
//  Plasso_Plastics
//
//  Created by Udit Rajput on 07/10/21.
//

import UIKit

class Statusvc: UIViewController {
    
//MARK: - Outlet's
    @IBOutlet weak var viewBack: UIView!
    @IBOutlet weak var tbl_status: UITableView!
    @IBOutlet weak var segment: CustomSegmentedControl!
    @IBOutlet weak var filterBtn: UIButton!
    @IBOutlet weak var LblRequet: UILabel!
    @IBOutlet weak var imgHistory: UIImageView!
    @IBOutlet weak var lblNodata: UILabel!
    
//MARK: - Property's
    var selectedSegment = Int()
    var title_text = String()
    var requestType = 1
    var pageCount = 1
    var statusarray = [status]()
    var type = 0
   // var reversedNames = [status]()
    var testData : statusBuyer?
    var isLoadingList : Bool = false

//MARK: - View Life Cycle
    override func viewDidLoad() {
        super.viewDidLoad()
        setui()
       // hitApi()
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        Request.shared.selectedScrapId.removeAll()
        Request.shared.selectedScrap.removeAll()
        Request.shared.FromDate = ""
        Request.shared.toDate = ""
        statusarray.removeAll()
      //  reversedNames.removeAll()
        pageCount = 1
        hitApi()
        

    }
//MARK: - Setui
    func setui()
    {
        viewBack.backgroundColor = UIColor.init(red: 0/255, green: 0/255, blue: 0/255, alpha: 0.06)
        self.tbl_status.delegate = self
        self.tbl_status.dataSource = self
        tbl_status.backgroundColor =  UIColor.init(red: 0/255, green: 0/255, blue: 0/255, alpha: 0.06)
        tbl_status.isUserInteractionEnabled = true
        tbl_status.register(UINib(nibName: "RequestCell", bundle: nil),forCellReuseIdentifier: "RequestCell")
    }
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        
    }

//MARK: - Action's
    @IBAction func segment_click(_ sender: Any) {
        selectedSegment = (sender as AnyObject).selectedSegmentIndex
        if selectedSegment == 0
        {
            requestType = 1
            pageCount = 1
            type = 0
            LblRequet.text = "Requests"
            Request.shared.selectedScrapId.removeAll()
            Request.shared.selectedScrap.removeAll()
            Request.shared.FromDate = ""
            Request.shared.toDate = ""
            statusarray.removeAll()
           // reversedNames.removeAll()
            hitApi()
            self.segment.selectedSegmentTintColor = #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)
            
        }
        else
        {
            requestType = 2
            pageCount = 1
            type = 0
            LblRequet.text = "Ongoing Requests"
            Request.shared.selectedScrapId.removeAll()
            Request.shared.selectedScrap.removeAll()
            Request.shared.FromDate = ""
            Request.shared.toDate = ""
            statusarray.removeAll()
           // reversedNames.removeAll()
            hitApi()
            self.segment.selectedSegmentTintColor = #colorLiteral(red: 0.9647058824, green: 0.9647058824, blue: 0.9843137255, alpha: 1)
        }
    }
    
    @IBAction func btnFilter(_ sender: Any) {
        let vc = self.storyboard?.instantiateViewController(withIdentifier: "FilterVc") as! FilterVc
        vc.callBAck = {
            self.statusarray.removeAll()
            //self.reversedNames.removeAll()
            self.pageCount = 1
            self.hitApi()
        }
        vc.modalPresentationStyle = .overFullScreen
        present(vc, animated: true, completion: nil)
    }
}

//MARK: - Extension UI Table view Delegate
extension Statusvc: UITableViewDelegate,UITableViewDataSource
{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return statusarray.count
    }
    
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "RequestCell", for: indexPath) as? RequestCell else {
            fatalError("wrong")
        }
        cell.selectionStyle = .none
        cell.Viewback.layer.cornerRadius = 16.0
        cell.Viewback.dropShadows()
        cell.img.layer.cornerRadius = 12
        cell.contentView.backgroundColor = .clear
        if statusarray[indexPath.row].product_type == 0{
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
        
        cell.lblWeight.text = "\(statusarray[indexPath.row].quantity ?? "")\(statusarray[indexPath.row].quantity_unit?.unit_name ?? "")"
        cell.lbl_Amount.text = "\("₹") \(statusarray[indexPath.row].price ?? "")"
        cell.lbltypeItem.text = statusarray[indexPath.row].details?.scrap_type?.scrap_type_name
        cell.lblDate.text = statusarray[indexPath.row].requested_on
        if (statusarray[indexPath.row].request_images?.count) != 0{
        cell.img.kf.setImage(with: URL(string: "\(statusarray[indexPath.row].request_images?[0].image ?? "")"), placeholder: nil, options: nil)
        }else{
            cell.img.image = UIImage(named: "photo.artframe")
        }
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return  UITableView.automaticDimension
    }


    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let vc = (AppStoryboard.Main.instance.instantiateViewController(withIdentifier: "OrderDetailVc") as? OrderDetailVc)!
        vc.hidesBottomBarWhenPushed = true
        vc.Id = statusarray[indexPath.row].id ?? 0
        vc.type =  requestType
        UIApplication.topViewController()?.navigationController?.pushViewController(vc, animated: true)
    } 
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        let offset = scrollView.contentOffset.y
        let contenHeight = scrollView.contentSize.height
        if offset > contenHeight - scrollView.frame.height && testData?.total ?? 0 > statusarray.count{
            if !isLoadingList{
            self.isLoadingList = true
            pageCount = pageCount + 1
            hitApi()
        }
    }
}
}


//MARK: - Extension Api
extension Statusvc{
    func hitApi(){
        HomeViewModel.shared.Status(type: requestType, page: pageCount, fromDate: "", toDate: "" ) { [unowned self]
            data in
            print(data)
            
            switch data{
            case .success(let data , let code):
                testData = data
//                statusarray.removeAll()
//                reversedNames.removeAll()
                if let count = data?.data?.count , count > 0{
                    for i in 0...count - 1{
                        self.statusarray.append((data?.data?[i])!)
                        type = 1
                    }
                   
                }
                isLoadingList = false
                hide()
                tbl_status.reloadData()
                break
            case .failure(_):
                break
            }
        }
    }
    func hide(){
        if type == 1{
            tbl_status.isHidden = false
            imgHistory.isHidden = true
            lblNodata.isHidden = true
            filterBtn.isHidden = false
        }
        else{
            tbl_status.isHidden = true
            imgHistory.isHidden = false
            lblNodata.isHidden = false
            filterBtn.isHidden = true
        }
    }
}
