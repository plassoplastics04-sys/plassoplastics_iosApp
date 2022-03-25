//
//  HomeViewController.swift
//  Plasso_Plastics
//
//  Created by Admin on 27/01/22.
//

import UIKit

class HomeViewController: UIViewController {

    
    
    var homefeed : HomeData?
    var bannerArray = [Banner]()
    var requestArray = [BuyerRequestData]()
    var ratingArray = [Rating]()
    
    @IBOutlet weak var lblAddress: UILabel!
    @IBOutlet var viewbottom: UIView!
    @IBOutlet var viewHeaderTop: UIView!
    @IBOutlet weak var TopView: UIView!
    @IBOutlet weak var tblView: UITableView!
    override func viewDidLoad() {
        super.viewDidLoad()
        initSetup()
        apiHit()
        LocationManager.shared.startUpdating()
    }
    
    @IBAction func btnViewAll(_ sender: Any) {
        let vc = self.storyboard?.instantiateViewController(withIdentifier: "ViewAllVC") as! ViewAllVC
          self.navigationController?.pushViewController(vc, animated: true)
    }
    
    @IBAction func btnLocation(_ sender: Any) {
        
    }
    
    @IBAction func btnNotification(_ sender: Any) {
        let vc = self.storyboard?.instantiateViewController(withIdentifier: "NotificationViewController") as! NotificationViewController
          self.navigationController?.pushViewController(vc, animated: true)
    }
}

extension HomeViewController{
    func initSetup(){
        tblView.delegate = self
        tblView.dataSource = self
        tblView.backgroundColor = UIColor.init(red: 0/255, green: 0/255, blue: 0/255, alpha: 0.06)
        tblView.isUserInteractionEnabled = true
        tblView.register(UINib(nibName: "RatingTableCell", bundle: nil),forCellReuseIdentifier: "RatingTableCell")
        tblView.register(UINib(nibName: "HomeTopcell", bundle: nil),forCellReuseIdentifier: "HomeTopcell")
        viewHeaderTop.backgroundColor = .clear
        viewbottom.backgroundColor = .clear
        
    }
}


extension HomeViewController: UITableViewDelegate,UITableViewDataSource
{
    func numberOfSections(in tableView: UITableView) -> Int {
        return 3
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if section == 0
        {
            return 1
        }
        else if section == 1
        {
            return 1
        }
        else{
            return ratingArray.count
        }
    }
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if indexPath.section == 0
        {
            guard let cell = tableView.dequeueReusableCell(withIdentifier: "HomeTopcell", for: indexPath) as? HomeTopcell else {
                fatalError("wrong")
            }
            cell.selectionStyle = .none
            cell.arrayBnaner = bannerArray
            cell.AdCollectionView.reloadData()
            return cell
        }
        else if indexPath.section == 1
        {
            guard let cell = tableView.dequeueReusableCell(withIdentifier: "IteamCell", for: indexPath) as? IteamCell else {
                fatalError("wrong")
            }
            cell.selectionStyle = .none
            cell.requestArry = requestArray
            cell.collection.reloadData()
            return cell
            
        }
        else
        {
            guard let cell = tableView.dequeueReusableCell(withIdentifier: "RatingTableCell", for: indexPath) as? RatingTableCell else {
                fatalError("wrong")
            }
          
            cell.heightViewTop.constant = 0.1
            cell.ViewBack.backgroundColor = .clear
            cell.ViewTopBack.isHidden = true
            cell.ViewbottomBack.layer.cornerRadius = 12
            cell.ViewbottomBack.dropShadow()
            cell.lblName.text = ratingArray[indexPath.row].user?.name
            cell.lblComment.text = ratingArray[indexPath.row].review
            cell.lblImage.kf.setImage(with: URL(string: "\(ratingArray[indexPath.row].user?.image ?? "")"), placeholder: nil, options: nil)
            cell.ViewStar.settings.fillMode = .precise
            cell.ViewStar.rating = Double(ratingArray[indexPath.row].rating ?? "0") ?? 0.0
            cell.ViewStar.isUserInteractionEnabled = false
            cell.selectionStyle = .none
            return cell
        }
        
    }
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        
        if section == 1{
            return viewHeaderTop
        }
        else if section == 2{
            return viewbottom
        }
        else{
            return nil
        }
    }
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        if section == 1
        {
            return 20
        }
        else if section == 2
        {
            return 20
        }
        else{
            return 0.1
        }
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        if indexPath.section == 1
        {
            if requestArray.count <= 2{
            return 250
            }
            else if requestArray.count > 2{
                return 250 * 2
            }
            else {
                return 250 * 2
            }
        }
        else {
            return UITableView.automaticDimension
        }
    }
}



extension HomeViewController{
    func apiHit(){
        HomeViewModel.shared.HomeBuyer(){[unowned self] data in
            switch(data)
            {
            case .success(let data , let code):
//                   self.homefeed = data
               print(data?.products)
                      if let count = data?.banner?.count , count > 0{
                         for i in 0...count - 1{
                        self.bannerArray.append((data?.banner?[i])!)
                         }
                     }
          if let count = data?.products?.count ,count > 0{
          for i in 0...count - 1{
              self.requestArray.append((data?.products?[i])!)
          }
      }
      if let count = data?.rating?.count ,count > 0{
          for i in 0...count - 1{
          self.ratingArray.append((data?.rating?[i])!)
          }
      }
                tblView.reloadData()
                break
            case .failure(_):
                break
            }
        }
            
        }
    }
