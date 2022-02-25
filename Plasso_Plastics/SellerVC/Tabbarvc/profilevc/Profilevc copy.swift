//
//  Profilevc.swift
//  Plasso_Plastics
//
//  Created by Pawan Kumar on 13/09/21.
//

import UIKit

class Profilevc: UIViewController {
    @IBOutlet weak var headerview: UIView!
    @IBOutlet weak var footerview: UIView!
    @IBOutlet weak var lblName: UILabel!
    @IBOutlet weak var lblNo: UILabel!
    @IBOutlet weak var tblview: UITableView!
    @IBOutlet weak var profileImg: UIImageView!
    @IBOutlet weak var logoutview: UIView!
    
    
    
    var dataCom = [
        ["title":"Company name", "Subtitle": "Shaki Group Pvt. Ltd.","img":"compname"],
        ["title":"Pan number","Subtitle": "29AADCB2230M1ZP","img":"panno."],
        ["title":"GST number","Subtitle":"A29AADCB2230M1ZPbout","img":"panno."],
    ]
    
    var dataAccount = [
       
        ["title":"FAQ's","img":"Faqs"],
        ["title":"About us","img":"About"],
        ["title":"Privacy Policy","img":"privacy"],
        ["title":"Terms & Conditions","img":"Term"],
        ["title":"Contact us","img":"About"],
        
    ]
 

    override func viewDidLoad() {
        super.viewDidLoad()
        setui()

        
    }
    
    private func setui()
    {
        self.tblview.delegate = self
        self.tblview.dataSource = self
        self.logoutview.layer.cornerRadius = 12
        self.logoutview.dropShadows()
    
    }
    
    
      
}
extension Profilevc: UITableViewDelegate,UITableViewDataSource
{
    func numberOfSections(in tableView: UITableView) -> Int {
        return 2
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {

        
        if section == 0
        {
            return dataCom.count + 1
        }
        else
        {
            return dataAccount.count + 1
        }
        
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        

        
            if indexPath.section == 0
            {
           
            if indexPath.row == 0
            {
                let cell = self.tblview.dequeueReusableCell(withIdentifier: "cusCell", for: indexPath) as? cusCell
                cell?.lblTile.text = "Company Details"
                cell?.viewCus.layer.cornerRadius = 12
                cell?.viewCus.dropShadows()
                
                
                
                    return cell!
            }
                else
            {
                let cell = self.tblview.dequeueReusableCell(withIdentifier: "CompanyDetailCell", for: indexPath) as? CompanyDetailCell
                    
                 cell!.imgComp.image = UIImage(named:dataCom[indexPath.row - 1]["img"] ?? "")
                cell?.lbltitle.text = dataCom[indexPath.row - 1]["title"]
                cell?.sublbltitle.text = dataCom[indexPath.row - 1]["Subtitle"]
                if indexPath.row == 3{
                    cell?.viewComp.layer.cornerRadius = 12
                                      cell?.viewComp.layer.maskedCorners = [.layerMaxXMaxYCorner, .layerMinXMaxYCorner]
                }
                else{
                    cell?.viewComp.layer.cornerRadius = 0
                }
                cell?.viewComp.dropShadows()
                if indexPath.row == 3{
                    cell?.bottom_constraint.constant = 4
                }
                else{
                    cell?.bottom_constraint.constant = 0
                }
                
                return cell!
            }
           
           
            }
    
            else
            {
                
                if indexPath.row == 0
                {
                    let cell = self.tblview.dequeueReusableCell(withIdentifier: "cusCell", for: indexPath) as! cusCell
                    cell.lblTile.text = "Account Setting"
//                    cell.bottomcons.constant = 0
                
                    cell.viewCus.dropShadows()
                    return cell
                }
                else
                {
                    let cell = self.tblview.dequeueReusableCell(withIdentifier: "AccountDetailCell", for: indexPath) as! AccountDetailCell
                    cell.imgAcc.image = UIImage(named:dataAccount[indexPath.row - 1]["img"] ?? "")
                    cell.lbltext.text = dataAccount[indexPath.row - 1]["title"]
                   
                   
                    if indexPath.row == 5
                    {
                        cell.viewAccount.clipsToBounds = true
                        cell.viewAccount.layer.cornerRadius = 14
                        cell.viewAccount.layer.maskedCorners = [.layerMaxXMaxYCorner, .layerMinXMaxYCorner]
                        cell.topcons.constant = 0
                        cell.bottomcons.constant = 20
                    }
                    else{
                        cell.viewAccount.layer.cornerRadius = 0
                        cell.topcons.constant = 0
                        cell.bottomcons.constant = 0
                        
                    }
                    
                    cell.viewAccount.dropShadows()
                    return cell
                }
                
                
                
                
            }
        
    }

    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
       if section == 0
       {
        return headerview
       }
        else
       {return nil}
    
    }
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        if section == 0
        {
            return 430
        }
        else
        {
            return 0.001
            
        }
   
}
    func tableView(_ tableView: UITableView, viewForFooterInSection section: Int) -> UIView? {
        if section == 1
        {
        return footerview
        }
        else
        {
            return nil
        }
      
    }
    func tableView(_ tableView: UITableView, heightForFooterInSection section: Int) -> CGFloat {
        if section == 1
        { return 120}
        
      
        else{
            return 0.001
            
        }
    }
    
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
}


