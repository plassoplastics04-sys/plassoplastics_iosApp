
import UIKit
import Kingfisher


class IteamCell: UITableViewCell {
    
    //MARK: - Outlet's
    @IBOutlet weak var collection: UICollectionView!
    
    //MARK: - Property's
    var requestArry: [BuyerRequestData]?{
        didSet{
            collection.reloadData()
        }
    }
    //MARK: - view Life Cycle
    override func awakeFromNib() {
        super.awakeFromNib()
        self.collection.delegate = self
        self.collection.dataSource = self
        collection.backgroundColor = UIColor.init(red: 0/255, green: 0/255, blue: 0/255, alpha: 0.06)
    }
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
    }
}

//MARK: - extension UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout
extension IteamCell: UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout
{
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return requestArry?.count ?? 0
    }
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        
        guard let cell = self.collection.dequeueReusableCell(withReuseIdentifier: "IteamcolleCell", for: indexPath) as? IteamcolleCell else{
            fatalError("wrong")
        }
        cell.viewColl.layer.cornerRadius = 12
        cell.viewColl.clipsToBounds = true
        cell.viewColl.dropShadows()
        
        //MARK: - Seller
        if MyUserDefaults.instance.get(key: .userType) == 1 {
            cell.quntitiylbl.text = "\(requestArry?[indexPath.row].quantity ?? "") \(requestArry?[indexPath.row].quantity_unit?.unit_name ?? "")"
            cell.colorshow.text = requestArry?[indexPath.row].details?.scrap_color
            cell.typeLbl.text = requestArry?[indexPath.row].details?.scrap_type?.scrap_type_name
            
            if (requestArry?[indexPath.row].request_images?.count) != 0{
                cell.imgcollection.kf.setImage(with: URL(string: "\(requestArry?[indexPath.row].request_images?[0].image ?? "")"), placeholder: nil, options: nil)
            }
            else{
                cell.imgcollection.image = UIImage(named: "photo.artframe")
            }
        }
        
        //MARK: - Buyer
        else if MyUserDefaults.instance.get(key: .userType) == 2 {
            
            cell.quntitiylbl.text = "\(requestArry?[indexPath.row].quantity ?? "") \(requestArry?[indexPath.row].quantity_unit?.unit_name ?? "")"
            cell.colorshow.text = requestArry?[indexPath.row].details?.scrap_color
            cell.viewDate.roundLowerBothCorner(cornerRadius: 12)
            if requestArry?[indexPath.row].validity == "" {
                cell.heightView.constant = 0.01
                cell.viewDate.isHidden = true
            }else{
                cell.heightView.constant = 28
                cell.viewDate.isHidden = false
                cell.lblDate.text = "\("valid till") \(requestArry?[indexPath.row].validity ?? "")"
            }
            
            
            // cell.lblTupe.isHidden = true
            cell.viewDate.roundLowerBothCorner(cornerRadius: 12)
            cell.viewDate.dropShadow()
            cell.typeLbl.text = requestArry?[indexPath.row].details?.scrap_type?.scrap_type_name
            if (requestArry?[indexPath.row].request_images?.count) != 0{
                cell.imgcollection.kf.setImage(with: URL(string: "\(requestArry?[indexPath.row].request_images?[0].image ?? "")"), placeholder: nil, options: nil)
            }
            else{
                cell.imgcollection.image = UIImage(named: "photo.artframe")
            }
        }
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
//MARK: - Seller Cell Height
        if MyUserDefaults.instance.get(key: .userType) == 1{
            let size = (collectionView.frame.size.width - 10) / 2
            // let height = (collectionView.frame.size.height)
            return CGSize(width: size, height: 216)
        }
//MARK: - Buyer Cell Height
        else if MyUserDefaults.instance.get(key: .userType) == 2 {
            let size = (collectionView.frame.size.width - 10) / 2
            // let height = (collectionView.frame.size.height)
            return CGSize(width: size, height: 248)
        }
        return CGSize(width: 0, height: 236)
    }
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {

//MARK: - Seller Push
        if MyUserDefaults.instance.get(key: .userType) == 1 {
            let vc = (AppStoryboard.Main.instance.instantiateViewController(withIdentifier: "ItemDetailVc") as? ItemDetailVc)!
            vc.hidesBottomBarWhenPushed = true
            vc.index = requestArry?[indexPath.row].id
            UIApplication.topViewController()?.navigationController?.pushViewController(vc, animated: true)
        }
//MARK: - Buyer Push
        else if MyUserDefaults.instance.get(key: .userType) == 2 {
            let story = UIStoryboard(name: "Buyer", bundle:nil)
            let vc = story.instantiateViewController(withIdentifier: "ItemDetailViewController") as! ItemDetailViewController
            vc.hidesBottomBarWhenPushed = true
            vc.index = requestArry?[indexPath.row].id
            UIApplication.topViewController()?.navigationController?.pushViewController(vc, animated: true)
        }
    }
}

//MARK: - Root View Controller
extension UIApplication
{
    class func topViewController(base: UIViewController? = UIApplication.shared.keyWindow?.rootViewController) -> UIViewController?
    {
        if let nav = base as? UINavigationController
        {
            return topViewController(base: nav.visibleViewController)
        }
        if let tab = base as? UITabBarController
        {
            if let selected = tab.selectedViewController
            {
                return topViewController(base: selected)
            }
        }
        if let presented = base?.presentedViewController
        {
            return topViewController(base: presented)
        }
        return base
    }
}
