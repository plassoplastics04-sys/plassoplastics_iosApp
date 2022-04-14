//
//  OrderDetailVc.swift
//  Plasso_Plastics
//
//  Created by Pawan Kumar on 08/10/21.
//

import UIKit
import Accelerate
import CloudKit

class OrderDetailVc: UIViewController {

//MARK: - Outlet's
    @IBOutlet weak var tvlOrder:UITableView!
    @IBOutlet weak var CallBtn: UIButton!
    @IBOutlet weak var lblRequestId: UILabel!
    @IBOutlet weak var lblName: UILabel!
    
    
//MARK: - Property's
    var Id = Int()
    var type = Int()
    var washType : Int?
    var WashType : String?
    var StatusData : RequestDetail?
    var pushType = Int()
    
//MARK: - View life Cycle
    override func viewDidLoad() {
        super.viewDidLoad()
        if type == 1{
            lblName.text = "Request Details"
        }
        else if type == 2{
            lblName.text = "Ongoing Request Details"
        }
        initSetup()
        hitApi()
        lblRequestId.text = "Request Id :" + "  " + String(Id ?? 0)
    }
    
    
//MARK: - Action's
    @IBAction func btnMsgCall(_ sender: Any) {
        
        let vc = self.storyboard?.instantiateViewController(withIdentifier: "CallVC") as! CallVC
        vc.orderId = Id
        vc.callBAck = {
            let vc = self.storyboard?.instantiateViewController(withIdentifier: "IndividualChatVC") as! IndividualChatVC
            vc.index = self.Id
            vc.name = self.StatusData?.details?.scrap_type?.scrap_type_name
            self.navigationController?.pushViewController(vc, animated: true)
        }
        vc.modalPresentationStyle = .overFullScreen
        present(vc, animated: true, completion: nil)
    }
    
    
    @IBAction func btnBack(_ sender: Any) {
        popup()
    }
    
}

//MARK: - Extension Setup
extension OrderDetailVc{
    func initSetup(){
        tvlOrder.delegate = self
        tvlOrder.dataSource = self
        tvlOrder.isUserInteractionEnabled = true
      //  viewBack.backgroundColor = UIColor.init(red: 0/255, green: 0/255, blue: 0/255, alpha: 0.06)
   
        tvlOrder.backgroundColor =  UIColor.init(red: 0/255, green: 0/255, blue: 0/255, alpha: 0.06)
        tvlOrder.register(UINib(nibName: "TrackCell", bundle: nil),forCellReuseIdentifier: "TrackCell")
        tvlOrder.register(UINib(nibName: "RejectionCell", bundle: nil),forCellReuseIdentifier: "RejectionCell")
        tvlOrder.register(UINib(nibName: "SendRatingCell", bundle: nil),forCellReuseIdentifier: "SendRatingCell")
        tvlOrder.register(UINib(nibName: "itemdetailCell", bundle: nil),forCellReuseIdentifier: "itemdetailCell")
        tvlOrder.register(UINib(nibName: "RatingTableCell", bundle: nil),forCellReuseIdentifier: "RatingTableCell")
    }
}
//MARK: - Extension Table view Delegate
extension OrderDetailVc : UITableViewDelegate{
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
}
//MARK: - Extension Table view Data Source
extension OrderDetailVc : UITableViewDataSource{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if pushType == 1 && StatusData?.rejected_at == nil{
            return 3
        }
        else
        {
        return 2
        }
    }
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
//MARK: - Products Detais
        if indexPath.row == 0{
    
            guard let cell = tableView.dequeueReusableCell(withIdentifier: "itemdetailCell", for: indexPath) as? itemdetailCell else {
                fatalError("wrong")
            }
            cell.lblType.text = StatusData?.details?.scrap_type?.scrap_type_name
            cell.lblColor.text = StatusData?.details?.scrap_color
            cell.lblApplication.text = StatusData?.details?.application
            cell.lblScrapForm.text = StatusData?.details?.scrap_form?.scrap_form_name
            cell.lblQuantity.text = "\(StatusData?.quantity ?? "") \(StatusData?.quantity_unit?.unit_name ?? "")"
            
            cell.lblSupply.text = StatusData?.details?.supply_type
            cell.lblWash.text = WashType
            if washType == 1{
                cell.lblShort.text = "Moisture"
                cell.lblShortage.text = "\(StatusData?.details?.moisture ?? "")\("%")"
            }
            else if washType == 0{
                cell.lblShortage.text = "\(StatusData?.details?.shortage ?? "")\("%")"
            }
            else{
                print("")
            }
            cell.lblYourPrice.text = "\("₹") \(StatusData?.price ?? "")"
            
            if StatusData?.final_price_buyer == nil{
                cell.StackExpectedPricce.isHidden = true
            }else{
                cell.StackExpectedPricce.isHidden = false
                cell.lblExpectedPrice.text = "\("₹") \(StatusData?.final_price_buyer ?? ""  )"
            }
            cell.StatckValidity.isHidden = true
            cell.StackFinalPrice.isHidden = true
            cell.selectionStyle = .none
            return cell
        }
        
        else if indexPath.row == 1 {
//MARK: - Product Tracker
            if StatusData?.rejected_at == nil {
            guard let cell = tableView.dequeueReusableCell(withIdentifier: "TrackCell", for: indexPath) as? TrackCell else {
                fatalError("wrong")
            }
            cell.lblid.text = "Request Id :" + "  " + String(Id ?? 0)
            cell.selectionStyle = .none
            if StatusData?.requestStatus?.placed != "" && StatusData?.requestStatus?.placed != nil {
                cell.imgLine1.image = UIImage(named: "5Gline")
                cell.lblDate1.text = StatusData?.requestStatus?.placed
            }
           
            if StatusData?.requestStatus?.progress != "" && StatusData?.requestStatus?.progress != nil {
                cell.imgTick2.image = UIImage(named: "checkmark-circle")
                cell.imgLine2.image = UIImage(named: "6GLine")
                cell.lblDate2.text = StatusData?.requestStatus?.progress
            }
            if StatusData?.requestStatus?.in_process != "" && StatusData?.requestStatus?.in_process != nil{

                cell.imgTick3.image = UIImage(named: "checkmark-circle")
                cell.lblDate3.text = StatusData?.requestStatus?.in_process
            }
            if StatusData?.requestStatus?.under_plasso != "" && StatusData?.requestStatus?.under_plasso != nil{
                cell.imgLine3.image = UIImage(named: "9GLine")
                cell.lblDate4.text = StatusData?.requestStatus?.under_plasso
            }
            if StatusData?.requestStatus?.delivery_in_process != "" && StatusData?.requestStatus?.delivery_in_process != nil{
                cell.imgTick4.image = UIImage(named: "checkmark-circle")
                cell.lblDate5.text = StatusData?.requestStatus?.delivery_in_process
            }
            if StatusData?.requestStatus?.delivery_initiated != "" && StatusData?.requestStatus?.delivery_initiated != nil{
                cell.imgLine4.image = UIImage(named: "9GLine")
                cell.lblDate6.text = StatusData?.requestStatus?.delivery_initiated
            }
            if StatusData?.requestStatus?.delivery_completed != "" && StatusData?.requestStatus?.delivery_completed != nil{
                cell.imgLine5.image = UIImage(named: "6GLine")
                cell.lblDate7.text = StatusData?.requestStatus?.delivery_completed
            }
            if StatusData?.requestStatus?.completed != "" && StatusData?.requestStatus?.completed != nil{
                cell.imgTick5.image = UIImage(named: "checkmark-circle")
                cell.lblDate8.text = StatusData?.requestStatus?.completed
            }
            return cell
        }
            
//MARK: - Rejection Cell
        else{
                guard let cell = tableView.dequeueReusableCell(withIdentifier: "RejectionCell", for: indexPath) as? RejectionCell else {
                    fatalError("wrong")
                }
            cell.selectionStyle = .none
                return cell
            }
        }
//MARK: - Send Rating
        else{
               if StatusData?.seller_rating == nil{
            guard let cell = tableView.dequeueReusableCell(withIdentifier: "SendRatingCell", for: indexPath) as? SendRatingCell else {
                fatalError("wrong")
            }
            
            cell.callBack = {
                if (cell.TypeScrapView.rating != 0) || (cell.DeliveryView.rating != 0) || (cell.QualityView.rating != 0) || (cell.otherView.rating != 0) || (cell.tvWriteReview.text != ""){
                ItemDetailViewModel.shared.SendRatingSeller(request_id: self.Id, transaction: cell.TypeScrapView.rating, quality_of_order: cell.QualityView.rating, delivery: cell.DeliveryView.rating, others: cell.otherView.rating, Review: cell.tvWriteReview.text) {
                    [unowned self] data in
                    switch data{
                    case .success(_ , _):
                        cell.TypeScrapView.rating = 0
                        cell.QualityView.rating = 0
                        cell.otherView.rating = 0
                        cell.DeliveryView.rating = 0
                        cell.tvWriteReview.text = ""
                        self.hitApi()
                       break
                   case .failure(_):
                       break
                }
                }
                }
                else {
                    self.createAlert(title: "Plasso", message: "Please Enter Rating")
                }
            }
            cell.selectionStyle = .none
            return cell
            }

//MARK: - Show Rating
            else {
                guard let cell = tableView.dequeueReusableCell(withIdentifier: "RatingTableCell", for: indexPath) as? RatingTableCell else {
                    fatalError("wrong")
                }
               
                cell.ViewBack.layer.cornerRadius = 12
                cell.ViewTopBack.roundUpperBothCorner(cornerRadius: 12)
                //cell.ViewbottomBack.dropShadow()
                cell.lblName.text = StatusData?.seller_rating?.seller?.name
                cell.lblComment.text = StatusData?.seller_rating?.review
                cell.lblImage.kf.setImage(with: URL(string: "\(StatusData?.seller_rating?.seller?.image ?? "")"), placeholder: nil, options: nil)
                cell.ViewStar.settings.fillMode = .precise
                cell.ViewStar.rating = Double(StatusData?.seller_rating?.rating ?? "0") ?? 0.0
                cell.ViewStar.isUserInteractionEnabled = false
                cell.selectionStyle = .none
                return cell
            }
            
        }
        
    }
    
    
}


//MARK: - extension API
extension OrderDetailVc{
    func hitApi(){
        ItemDetailViewModel.shared.RequestDetail(type: type, id: Id){
            [unowned self] data in
            switch data{
            case .success(let data , let code):
                StatusData = data
                if StatusData?.id == nil{
                       let alertView = UIAlertController(title: "plasso", message: "Your product is under process", preferredStyle: .alert)
                       let action = UIAlertAction(title: "OK", style: .cancel, handler: { (alert) in
                           self.popup()
                     
                       })
                       alertView.addAction(action)
                       self.present(alertView, animated: true, completion: nil)
                }else{
                washType = StatusData?.details?.wash_type
                if washType == 1{
                    WashType = "Washed"
                }else {
                    WashType = "Unwashed"
                }
                tvlOrder.reloadData()
                }
                break
            case .failure(_):
                break
            }
        }
    }
}

