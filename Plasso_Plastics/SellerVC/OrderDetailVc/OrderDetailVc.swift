//
//  OrderDetailVc.swift
//  Plasso_Plastics
//
//  Created by Pawan Kumar on 08/10/21.
//

import UIKit
import Accelerate

class OrderDetailVc: UIViewController {
    
    @IBOutlet weak var tvlOrder:UITableView!
    @IBOutlet weak var CallBtn: UIButton!
    
    
    var Id = Int()
    var type = Int()
    var washType : Int?
    var WashType : String?
    var StatusData : RequestDetail?
    
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        initSetup()
        hitApi()
        
    }
    
    @IBAction func btnMsgCall(_ sender: Any) {
        let vc = self.storyboard?.instantiateViewController(withIdentifier: "CallVC") as! CallVC
        
        vc.modalPresentationStyle = .overFullScreen
        present(vc, animated: true, completion: nil)
    }
    
    
    @IBAction func btnBack(_ sender: Any) {
        popup()
    }
    
}

extension OrderDetailVc{
    func initSetup(){
        tvlOrder.delegate = self
        tvlOrder.dataSource = self
        tvlOrder.isUserInteractionEnabled = true
        tvlOrder.register(UINib(nibName: "TrackCell", bundle: nil),forCellReuseIdentifier: "TrackCell")
        tvlOrder.register(UINib(nibName: "SendRatingCell", bundle: nil),forCellReuseIdentifier: "SendRatingCell")
        tvlOrder.register(UINib(nibName: "itemdetailCell", bundle: nil),forCellReuseIdentifier: "itemdetailCell")
        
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
        return 2
    }
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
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
                cell.lblShortage.text = StatusData?.details?.moisture
            }
            else if washType == 0{
                cell.lblShortage.text = StatusData?.details?.shortage
            }
            else{
                print("")
            }
            cell.lblExpectedPrice.text = StatusData?.price
            
            if StatusData?.final_price_buyer == nil{
                cell.StackYourPrice.isHidden = true
            }else{
                cell.lblYourPrice.text = StatusData?.final_price_buyer
            }
            cell.StackFinalPrice.isHidden = true
            cell.selectionStyle = .none
            return cell
        }
        else  {
            guard let cell = tableView.dequeueReusableCell(withIdentifier: "TrackCell", for: indexPath) as? TrackCell else {
                fatalError("wrong")
            }
            cell.selectionStyle = .none
            if StatusData?.requestStatus?.placed != nil{
                
            }
            
            
            
            return cell
        }
        
    }
    
    
    
}



extension OrderDetailVc{
    func hitApi(){
        ItemDetailViewModel.shared.RequestDetail(type: type, id: Id){
            [unowned self] data in
            
            switch data{
            case .success(let data , let code):
                StatusData = data
                washType = StatusData?.details?.wash_type
                if washType == 1{
                    WashType = "Washed"
                }else {
                    WashType = "Unwashed"
                }
                tvlOrder.reloadData()
                break
            case .failure(_):
                break
            }
        }
    }
}

