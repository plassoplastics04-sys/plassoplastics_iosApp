

import UIKit
import Cosmos
import SKPhotoBrowser
import AVKit
import CoreLocation

class Homevc: UIViewController {
    
    
    //MARK: - Outlet's
    @IBOutlet weak var btnlocation: UIButton!
    @IBOutlet weak var btn_notification: UIButton!
    @IBOutlet weak var tbl_home: UITableView!
    @IBOutlet var viewTop: UIView!
    @IBOutlet weak var lblAddress: UILabel!
    @IBOutlet weak var viewDashed: UIView!
    @IBOutlet var viewDown: UIView!
    
    //MARK: - Property's
    var homefeed : HomeData?
    var bannerArray = [Banner]()
    var requestArray = [BuyerRequestData]()
    var ratingArray = [Rating]()
    var showImage = [SKPhoto]()
    
    //MARK: - View Life Cycle
    override func viewDidLoad() {
        super.viewDidLoad()
        // LocationManager.shared.stopUpdatingLocation()
        //  viewDashed.addDashedBorder(remove: false)
        setui()
        DeviceToken()
        if let Address:String = MyUserDefaults.instance.get(key: .address){
            lblAddress.text = Address
        }
    }
    override func viewWillAppear(_ animated: Bool) {
        hitApi()
    }
    override func viewWillDisappear(_ animated: Bool) {
        requestArray.removeAll()
        ratingArray.removeAll()
        bannerArray.removeAll()
        super.viewWillDisappear(true)
    }
    
    
    //MARK: - Action's
    @IBAction func btnall(_ sender: Any) {
        let vc = AppStoryboard.Main.instance.instantiateViewController(withIdentifier: "RequiredMaterialVc") as! RequiredMaterialVc
        // vc.DataArray = requestArray
        vc.hidesBottomBarWhenPushed = true
        navigationController?.pushViewController(vc, animated: false)
    }
    
    
    
    @IBAction func btnNotification(_ sender: Any) {
        let vc = AppStoryboard.Main.instance.instantiateViewController(withIdentifier: "NotificationVC") as! NotificationVC
        vc.hidesBottomBarWhenPushed = true
        navigationController?.pushViewController(vc, animated: false)
    }
    @IBAction func btnLocation(_ sender: Any) {
        
        if CLLocationManager.locationServicesEnabled() {
            
            switch CLLocationManager.authorizationStatus() {
                
            case .notDetermined, .restricted, .denied:
                createAlert(title: "Plasso", message: "Please Provide Location Permisson")
                break
                
            case .authorizedAlways, .authorizedWhenInUse:
                
                let vc = AppStoryboard.Main.instance.instantiateViewController(withIdentifier: "MapgetVC") as! MapgetVC
                vc.delegate = self
                vc.hidesBottomBarWhenPushed = true
                self.navigationController?.pushViewController(vc, animated: true)
                break
            }
        } else {
            createAlert(title: "Plasso", message: "Please enable your Location")
        }
        
        
    }
    
//MARK: - Init setup
    private func setui()
    {
        self.tbl_home.delegate = self
        self.tbl_home.dataSource = self
        tbl_home.backgroundColor = UIColor.init(red: 0/255, green: 0/255, blue: 0/255, alpha: 0.06)
        tbl_home.isUserInteractionEnabled = true
        tbl_home.register(UINib(nibName: "RatingTableCell", bundle: nil),forCellReuseIdentifier: "RatingTableCell")
        tbl_home.register(UINib(nibName: "HomeTopcell", bundle: nil),forCellReuseIdentifier: "HomeTopcell")
        viewTop.backgroundColor = .clear
        viewDown.backgroundColor = .clear
        
    }
}


//MARK: - Table View Delegate And Data source
extension Homevc: UITableViewDelegate,UITableViewDataSource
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
            let cell = self.tbl_home.dequeueReusableCell(withIdentifier: "HomeTopcell") as! HomeTopcell
            cell.delegate = self
            cell.selectionStyle = .none
            cell.arrayBnaner = self.bannerArray
            cell.lblHead.text = "The Best Place to Sell Plastic Scrap!"
            if let name:String = MyUserDefaults.instance.get(key: .name){
                cell.labelNamw.text = "Hi" + " " + name + ","
            }
            cell.AdCollectionView.reloadData()
            return cell
        }
        
        else if indexPath.section == 1
        {
            let cell = self.tbl_home.dequeueReusableCell(withIdentifier: "IteamCell") as! IteamCell
            cell.requestArry = self.requestArray
            cell.selectionStyle = .none
            cell.collection.reloadData()
            return cell
            
        }
        else
        {
            let cell = self.tbl_home.dequeueReusableCell(withIdentifier: "RatingTableCell") as! RatingTableCell
            cell.heightViewTop.constant = 0.1
            cell.ViewBack.backgroundColor = .clear
            cell.ViewTopBack.isHidden = true
            cell.ViewbottomBack.layer.cornerRadius = 12
            cell.ViewbottomBack.dropShadow()
            cell.lblName.text = ratingArray[indexPath.row].seller?.name
            cell.lblComment.text = ratingArray[indexPath.row].review
            cell.lblImage.kf.setImage(with: URL(string: "\(ratingArray[indexPath.row].seller?.image ?? "")"), placeholder: nil, options: nil)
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
                return viewTop
            }
            
        }
        else if section == 2{
            if ratingArray.count == 0{
                return nil
            }
            else {
                return viewDown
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
                return 216
            }
            else if requestArray.count > 2{
                return 216 * 2
            }
            else {
                return 216 * 2
            }
        }
        else {
            return UITableView.automaticDimension
        }
    }
}

//MARK: - Extension Api's
extension Homevc{
    func hitApi(){
        HomeViewModel.shared.home(){ [unowned self]
            data  in
            print(data)
            
            switch data{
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
                    self.homefeed = data
                    // print(data?.buyerRequestData)
                    if let count = data?.banner?.count , count > 0{
                        for i in 0...count - 1{
                            self.bannerArray.append((data?.banner?[i])!)
                        }
                    }
                    if let count = data?.buyerRequestData?.count ,count > 0{
                        for i in 0...count - 1{
                            self.requestArray.append((data?.buyerRequestData?[i])!)
                        }
                    }
                    if let count = data?.rating?.count ,count > 0{
                        for i in 0...count - 1{
                            self.ratingArray.append((data?.rating?[i])!)
                        }
                    }
                    tbl_home.reloadData()
                }
                break
            case .failure(_):
                break
            }
        }
    }
    
    func DeviceToken(){
        AuthenticationViewModel.shared.DeviceToken(){
            [unowned self] data in
        }
    }
}

//MARK: - Extension Show Image
extension Homevc : images{
    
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
}

//MARK: - Extension protocol
extension Homevc: CallBack{
    func sendData(myData: String) {
        lblAddress.text = myData
    }
}
