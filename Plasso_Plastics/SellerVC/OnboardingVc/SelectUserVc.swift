//
//  SelectUserVc.swift
//  Plasso_Plastics
//
//  Created by Pawan Kumar on 08/09/21.
//

import UIKit

class SelectUserVc: UIViewController {
    
    @IBOutlet weak var tblSelected: UITableView!
    @IBOutlet weak var headerview: UIView!
    @IBOutlet weak var btnContinuew: UIButton!
    @IBOutlet weak var greenTicks: UIImageView!
    
    @IBOutlet weak var greenTickSeller: UIImageView!
    
    @IBOutlet weak var buyerImg: UIImageView!
    @IBOutlet weak var buyerlbl: UILabel!
    @IBOutlet weak var btnSelected: UIButton!
    @IBOutlet weak var viewBuyer: UIView!
    
    
    @IBOutlet weak var sellerview: UIView!
    @IBOutlet weak var sellerlbl: UILabel!
    @IBOutlet weak var btnSellerSelected: UIButton!
    @IBOutlet weak var viewseller: UIView!
    @IBOutlet weak var sellerImg: UIImageView!
    
    var selecteduser = Bool()
    var alert = ""
    var Usertype = ""
    var businessType = 0
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.setui()
    }
    private func setui()
    {
        self.tblSelected.delegate = self
        self.tblSelected.dataSource = self
        self.buyerImg.image = UIImage(named: "buyer_unselected")
        self.sellerImg.image = UIImage(named: "sellertImgUnselected")
        self.greenTicks.isHidden  =  true
        self.greenTickSeller.isHidden = true
        self.btnContinuew.backgroundColor = #colorLiteral(red: 0.5607843137, green: 0.5607843137, blue: 0.5607843137, alpha: 1)
        self.tblSelected.isScrollEnabled = true
        self.tblSelected.alwaysBounceVertical = false
        self.tblSelected.alwaysBounceHorizontal = false
        Api()
        
    }
    
    @IBAction func continew_tap(_sender:UIButton)
    {
        
        if alert ==  "seller"
        {
            
            Usertype = "1"
            businessType = 1
            Request.shared.userType = Usertype
            Request.shared.BusinessType = businessType
            let storyboard: UIStoryboard = UIStoryboard(name: "Main", bundle: nil)
            let vc = storyboard.instantiateViewController(
                withIdentifier: "Getstartedvc") as! Getstartedvc
            
            navigationController?.pushViewController(vc, animated: true)
        }
        else if alert == "buyer"
        {
            Usertype = "2"
            businessType = 2
            Request.shared.userType = Usertype
            Request.shared.BusinessType = businessType
            let storyboard: UIStoryboard = UIStoryboard(name: "Buyer", bundle: nil)
            let vc = storyboard.instantiateViewController(
                withIdentifier: "LoginVc") as! LoginVc
            navigationController?.pushViewController(vc, animated: true)
            
        }
        else if alert == ""
        {
            // createAlert(title: AppName, message: "Select user type")
        }
        
        
        
        
    }
    @IBAction func selectedUser (_sender:UIButton)
    {
        alert =  "buyer"
        if  selecteduser == false
        {
            
            self.buyerImg.image = UIImage(named:"buyerImgSeleced" )
            self.sellerImg.image = UIImage(named: "sellertImgUnselected")
            self.greenTicks.image = UIImage(named:"green_tick" )
//            self.buyerlbl.textColor = #colorLiteral(red: 0.4196078431, green: 0.7176470588, blue: 0.3098039216, alpha: 1)
//            self.sellerlbl.textColor = #colorLiteral(red: 0, green: 0, blue: 0, alpha: 0.64)
            self.greenTickSeller.isHidden  =  true
            self.greenTicks.isHidden  = false
            self.btnContinuew.backgroundColor = #colorLiteral(red: 0.4196078431, green: 0.7176470588, blue: 0.3098039216, alpha: 1)
            
            btnSelected.isSelected = !btnSelected.isSelected
            
        }
        else
        {
            
            self.buyerImg.image = UIImage(named:"buyer_unselected" )
            self.sellerImg.image = UIImage(named: "sellerSelected")
            self.greenTickSeller.image = UIImage(named:"green_tick" )
            self.greenTickSeller.isHidden  =  false
            self.greenTicks.isHidden  = true
//            self.buyerlbl.textColor = #colorLiteral(red: 0.4196078431, green: 0.7176470588, blue: 0.3098039216, alpha: 1)
//            self.sellerlbl.textColor = #colorLiteral(red: 0, green: 0, blue: 0, alpha: 0.64)
            self.greenTicks.isHidden  =  true
            self.btnContinuew.backgroundColor = #colorLiteral(red: 0.5607843137, green: 0.5607843137, blue: 0.5607843137, alpha: 1)
            
        }
        
        
    }
    
    @IBAction func selectedseller (_sender:UIButton)
    {
        alert =  "seller"
        if selecteduser == false
        {
            self.sellerImg.image = UIImage(named:"sellerSelected" )
            self.buyerImg.image = UIImage(named: "buyer_unselected")
            self.greenTickSeller.image = UIImage(named:"green_tick" )
//            self.buyerlbl.textColor = #colorLiteral(red: 0, green: 0, blue: 0, alpha: 0.64)
//            self.sellerlbl.textColor = #colorLiteral(red: 0.4196078431, green: 0.7176470588, blue: 0.3098039216, alpha: 1)
            self.greenTicks.isHidden  =  true
            self.greenTickSeller.isHidden  =  false
            self.btnContinuew.backgroundColor = #colorLiteral(red: 0.4196078431, green: 0.7176470588, blue: 0.3098039216, alpha: 1)
            btnSellerSelected.isSelected = !btnSellerSelected.isSelected
            
        }
        else
        {
            self.buyerImg.image = UIImage(named:"buyerImgSeleced" )
            self.sellerImg.image = UIImage(named: "sellertImgUnselected")
            self.greenTicks.image = UIImage(named:"green_tick" )
//            self.buyerlbl.textColor = #colorLiteral(red: 0.4196078431, green: 0.7176470588, blue: 0.3098039216, alpha: 1)
//            self.sellerlbl.textColor = #colorLiteral(red: 0, green: 0, blue: 0, alpha: 0.64)
            self.greenTicks.isHidden  =  false
            self.greenTickSeller.isHidden  =  true
            self.btnContinuew.backgroundColor = #colorLiteral(red: 0.5607843137, green: 0.5607843137, blue: 0.5607843137, alpha: 1)
        }
        
        
    }
}





extension SelectUserVc: UITableViewDelegate,UITableViewDataSource
{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        return UITableViewCell()
    }
    
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        return headerview
    }
    
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        return 800
    }
}





extension SelectUserVc{
    func Api(){
        AuthenticationViewModel.shared.AppVersion(){
            [unowned self] data in
            switch data{
            case .success(let data , let code):
                break
            case .failure(_):
                break
            }
        }
        }
    }
