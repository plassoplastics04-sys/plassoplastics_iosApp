//
//  StatusVC.swift
//  Plasso_Plastics
//
//  Created by Admin on 25/01/22.
//

import UIKit

class StatusVC: UIViewController {

    @IBOutlet weak var tblView: UITableView!
    @IBOutlet weak var viewBack: UIView!
    @IBOutlet weak var segments: CustomSegmentedControl!
    @IBOutlet weak var FilterBtn: UIButton!
    @IBOutlet weak var lblTop: UILabel!
    @IBOutlet weak var imgHistory: UIImageView!
    @IBOutlet weak var lblNoData: UILabel!
    
    
    
    var selectedSegment = Int()
    var title_text = String()
    var requestType = 1
    var pageCount = 1
    var type = 0
    var statusarray = [status]()
    var testData : statusBuyer?
    var isLoadingList : Bool = false
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setui()
     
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

   
    @IBAction func btnFilter(_ sender: Any) {
        let vc = self.storyboard?.instantiateViewController(withIdentifier: "FilterViewController") as! FilterViewController
        vc.callBack = {
            self.statusarray.removeAll()
            self.pageCount = 1
            self.hitApi()
        }
        vc.modalPresentationStyle = .overFullScreen
        present(vc, animated: true, completion: nil)
    }
    @IBAction func BtnSegment(_ sender: Any) {
        selectedSegment = (sender as AnyObject).selectedSegmentIndex
        if selectedSegment == 0
        {
            requestType = 1
            pageCount = 1
            type = 0
            lblTop.text = "Request"
            Request.shared.selectedScrapId.removeAll()
            Request.shared.selectedScrap.removeAll()
            Request.shared.FromDate = ""
            Request.shared.toDate = ""
            statusarray.removeAll()
           // reversedNames.removeAll()
            hitApi()
          
            self.segments.selectedSegmentTintColor = #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)
        }
        else
        {
           
            requestType = 2
            pageCount = 1
            type = 0
            lblTop.text = "Ongoing Requests"
            Request.shared.selectedScrapId.removeAll()
            Request.shared.selectedScrap.removeAll()
            Request.shared.FromDate = ""
            Request.shared.toDate = ""
            statusarray.removeAll()
          //reversedNames.removeAll()
            hitApi()
            self.segments.selectedSegmentTintColor = #colorLiteral(red: 0.9647058824, green: 0.9647058824, blue: 0.9843137255, alpha: 1)
        }
    }
    
}
extension StatusVC{
    func setui()
    {
        viewBack.backgroundColor = UIColor.init(red: 0/255, green: 0/255, blue: 0/255, alpha: 0.06)
        self.tblView.delegate = self
        self.tblView.dataSource = self
        tblView.backgroundColor =  UIColor.init(red: 0/255, green: 0/255, blue: 0/255, alpha: 0.06)
        tblView.isUserInteractionEnabled = true
        tblView.register(UINib(nibName: "OrderDetailCell", bundle: nil),forCellReuseIdentifier: "OrderDetailCell")
    }
}


extension StatusVC : UITableViewDelegate,UITableViewDataSource{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return statusarray.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "OrderDetailCell", for: indexPath) as? OrderDetailCell else {
            fatalError("wrong")
        }
        cell.selectionStyle = .none
        cell.viewBack.layer.cornerRadius = 16.0
        cell.viewBack.dropShadows()
        cell.contentView.backgroundColor = .clear
        
        
        if statusarray[indexPath.row].validity == ""{
            cell.viewBackValid.isHidden = true
            cell.heightViewBottom.constant = 0.1
            cell.viewbottom.isHidden = true
        } else {
            
            cell.viewBackValid.isHidden = false
            cell.viewbottom.isHidden = false
            cell.heightViewBottom.constant = 35
            cell.lblValidDate.text =  "\("valid till") \(statusarray[indexPath.row].validity ?? "")"
            
        }
        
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
        cell.lblweight.text = statusarray[indexPath.row].quantity ?? ""
        cell.lblAmount.text = statusarray[indexPath.row].price
         cell.lblType.text = statusarray[indexPath.row].details?.scrap_type?.scrap_type_name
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
        let vc = ( self.storyboard?.instantiateViewController(withIdentifier: "RequestDetailViewController") as? RequestDetailViewController)!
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

extension StatusVC{
    func hitApi(){
        HomeViewModel.shared.buyerStatus(type: requestType, page: pageCount, fromDate: "", toDate: ""){
            [unowned self] data in
           
            switch data{
            case .success(let data , let code):
                   if let count = data?.data?.count , count > 0{
                          for i in 0...count - 1
                {
                          self.statusarray.append((data?.data?[i])!)
                              type = 1
                }
            }
                isLoadingList = false
                hide()
                tblView.reloadData()
                break
            case .failure(_):
                break
            }
            
        }
    }
    
    func hide(){
        if type == 1{
            tblView.isHidden = false
            imgHistory.isHidden = true
            lblNoData.isHidden = true
            FilterBtn.isHidden = false
        }
        else{
            tblView.isHidden = true
            imgHistory.isHidden = false
            lblNoData.isHidden = false
            FilterBtn.isHidden = true
        }
    }
}
