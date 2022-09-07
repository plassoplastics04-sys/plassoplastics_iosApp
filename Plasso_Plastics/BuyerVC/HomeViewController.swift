//
//  HomeViewController.swift
//  Plasso_Plastics
//
//  Created by Admin on 27/01/22.
//

import UIKit
import SKPhotoBrowser
import AVKit
import CoreLocation

class HomeViewController: UIViewController {
    
    

    
    
    var homefeed : HomeData?
    var bannerArray = [Banner]()
    var requestArray = [BuyerRequestData]()
    var ratingArray = [Rating]()
    var showImage = [SKPhoto]()
    
    @IBOutlet weak var lblAddress: UILabel!
    @IBOutlet var viewbottom: UIView!
    @IBOutlet var viewHeaderTop: UIView!
    @IBOutlet weak var TopView: UIView!
    @IBOutlet weak var tblView: UITableView!
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        initSetup()
       // DeviceToken()
        if let Address:String = MyUserDefaults.instance.get(key: .address){
        lblAddress.text = Address
        }

    }
    
    override func viewWillAppear(_ animated: Bool) {
       //  LocationManager.shared.stopUpdatingLocation()
        apiHit()
    }
    override func viewWillDisappear(_ animated: Bool) {
        requestArray.removeAll()
        ratingArray.removeAll()
        bannerArray.removeAll()
        super.viewWillDisappear(true)
    }
    
    @IBAction func btnViewAll(_ sender: Any) {
        let vc = self.storyboard?.instantiateViewController(withIdentifier: "ViewAllVC") as! ViewAllVC
          self.navigationController?.pushViewController(vc, animated: true)
    }
    
    @IBAction func btnLocation(_ sender: Any) {
        
        if CLLocationManager.locationServicesEnabled() {
            switch CLLocationManager.authorizationStatus() {
            case .notDetermined, .restricted, .denied:
                createAlert(title: "Plasso", message: "Please Provide Location Permisson")
                break
            case .authorizedAlways, .authorizedWhenInUse:
           let vc = self.storyboard?.instantiateViewController(withIdentifier: "MapVC") as! MapVC
              vc.delegate = self
              vc.hidesBottomBarWhenPushed = true
          self.navigationController?.pushViewController(vc, animated: true)
                break
            }
        } else {
            createAlert(title: "Plasso", message: "Please enable your Location")
        }
        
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
            if let name:String = MyUserDefaults.instance.get(key: .name){
                cell.labelNamw.text = "Hi" + " " + name + ","
            }
            cell.delegate = self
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
            if requestArray.count == 0{
            return nil
        }
            else {
            return viewHeaderTop
        }
        }
        else if section == 2{
            if ratingArray.count == 0{
            return nil
        }
            else {
            return viewbottom
        }
        }
        else{
            return nil
        }
    }
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        if section == 1
        {
            if requestArray.count == 0{
                return 1
        }
            else {
                return 20
        }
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
            if requestArray.count == 0{
                 return 0
             }
           else if requestArray.count <= 2{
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
                if code == 401{
                    let alertView = UIAlertController(title: "Plasso", message: "Your Account is inactive", preferredStyle: .alert)
                    let action = UIAlertAction(title: "OK", style: .cancel, handler: { (alert) in
                        let story = UIStoryboard(name: "Main", bundle:nil)
                        let vc = story.instantiateViewController(withIdentifier: "SelectUserVc") as! SelectUserVc
                        self.navigationController?.setViewControllers([vc], animated: false)
                  
                    })
                    alertView.addAction(action)
                    self.present(alertView, animated: true, completion: nil)
                }
                else if code == 200{
//                   self.homefeed = data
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
                }
                break
            case .failure(_):
                break
            }
        }
            
        }
    }

extension HomeViewController: DataSet
{
    func sendData(myData: String) {
        lblAddress.text = myData
}
}


extension HomeViewController : images{
    func tapOnImage(index: Int?) {
        showImage.removeAll()
        if bannerArray[index ?? 0].file_type == 1{
         let counts = bannerArray.count
                for i in 0...counts - 1 {
                    let photo = SKPhoto.photoWithImageURL(bannerArray[index ?? 0].file ?? "")
                    photo.shouldCachePhotoURLImage = false // you can use image cache by true(NSCache)
                    showImage.append(photo)
                }
            
            let browser = SKPhotoBrowser(photos: showImage)
            browser.initializePageIndex(index ?? 0)
            present(browser, animated: true, completion: {})

        }
        else if bannerArray[index ?? 0].file_type == 2{
            guard let url = URL(string: bannerArray[index ?? 0].file ?? "")else {return}
            let player = AVPlayer(url: url)
            let playerController = AVPlayerViewController()
            playerController.player = player
            // playerController.allowsPictureInPicturePlayback = true
            playerController.player?.play()
            self.present(playerController, animated: true, completion: nil)
        }
        }
    
    
//    func DeviceToken(){
//        AuthenticationViewModel.shared.DeviceToken(){
//            [unowned self] data in
////            switch data{
////            case .success(_ , _):
////                break
////            case .failure(_):
////                break
////            }
//        }
//    }
}
    
    

