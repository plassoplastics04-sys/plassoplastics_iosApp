//
//  OnboardingVc.swift
//  Plasso_Plastics
//
//  Created by Pawan Kumar on 08/09/21.
//

import UIKit
import JXPageControl
import Photos


class OnboardingVc: UIViewController {
    
    
   
    @IBOutlet weak var lblGetStarted: UILabel!
    @IBOutlet weak var clvSpalsh: UICollectionView!
    @IBOutlet weak var eclipis: JXPageControlEllipse!
    
    @IBOutlet weak var viewTopMain: UIView!
    @IBOutlet var viewMain: UIView!
    @IBOutlet weak var viewDownBack: UIView!
    @IBOutlet weak var pgControl: JXPageControlEllipse!
    @IBOutlet weak var getStartbtn: UIButton!
    
    
    
    var imgArray = ["1","2","3","4","5"] as [Any]
    var footerLbl = ["A Revolution in Plastic Recycling",
                     "Create Account As a Buyer",
                     "Create Account As a Seller",
                     "Get Support",
                     "Get Updates"]
    var subTxt = ["",
                  "If you are a Recycler and require plastic scrap then create a Buyer Account",
                  "If you are a Scarp Trader and want to sell plastic scrap then create a Seller Account",
                  "Plasso will contact you for understanding your Request and fulfilling it..",
                  "You will actively receive status updates on your Requests on the App."]
    
    
    var moveToIndexAt = IndexPath(item: 0, section: 0)
    var index = 0
    
    override func viewDidLoad() {
        super.viewDidLoad()
        LocationManager.shared.startUpdating()
        getStartbtn.isHidden = true
        lblGetStarted.isHidden = true
        clvSpalsh.delegate = self
        clvSpalsh.dataSource = self
        clvSpalsh.backgroundColor = UIColor.init(red: 0/255, green: 0/255, blue: 0/255, alpha: 0.06)
        viewDownBack.backgroundColor = UIColor.init(red: 0/255, green: 0/255, blue: 0/255, alpha: 0.06)
        viewTopMain.backgroundColor = UIColor.init(red: 0/255, green: 0/255, blue: 0/255, alpha: 0.06)
        self.clvSpalsh.isScrollEnabled = true
        self.clvSpalsh.isPagingEnabled = true
        self.setui()
        
        
        PHPhotoLibrary.requestAuthorization({status in
            
        })
//        pgControl.transform = CGAffineTransform(scaleX: 1.8, y: 1.8)
    }
    private func setui()
    {
        
       // self.eclipis.currentPage = imgArray.count
    }
    
    @IBAction func skipTap(_sender:UIButton)
    {
        let vc = AppStoryboard.Main.instance.instantiateViewController(withIdentifier: "SelectUserVc") as? SelectUserVc
        self.navigationController?.pushViewController(vc!, animated: true)
    }
    
    
    @IBAction func btnGetStart(_ sender: Any) {
        let vc = AppStoryboard.Main.instance.instantiateViewController(withIdentifier: "SelectUserVc") as? SelectUserVc
        self.navigationController?.pushViewController(vc!, animated: true)
    }
    
    
    @IBAction func nextTap(_sender:UIButton)
    {
        let collectionBounds = self.clvSpalsh.bounds
        let contentOffset = CGFloat(floor(self.clvSpalsh.contentOffset.x + collectionBounds.size.width))

        let row = clvSpalsh.indexPathsForVisibleItems.first
        if row?.row == imgArray.count - 2 {
            self.moveCollectionToFrame(contentOffset: contentOffset)
            pgControl.isHidden = true
            getStartbtn.isHidden = false
            lblGetStarted.isHidden = false
        }
        else {
            self.moveCollectionToFrame(contentOffset: contentOffset)
        }
    }
    func moveCollectionToFrame(contentOffset : CGFloat) {
        let frame: CGRect = CGRect(x : contentOffset ,y : self.clvSpalsh.contentOffset.y ,width : self.clvSpalsh.frame.width,height : self.clvSpalsh.frame.height)
        self.clvSpalsh.scrollRectToVisible(frame, animated: true)
    }
}

extension OnboardingVc: UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout
{
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return imgArray.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell =  self.clvSpalsh.dequeueReusableCell(withReuseIdentifier: "Splashcell", for: indexPath) as? Splashcell
    
//        pgControl.currentPage = indexPath.row
//        if (indexPath.row == 4)
//        {
            cell!.splaceIconImg.image = UIImage(named:imgArray[indexPath.row] as! String )
            cell?.lblFooter.text = footerLbl[indexPath.item]
            cell?.sublblFooter.text = subTxt[indexPath.item]
            cell?.sublblFooter.setLineHeight(lineHeight: 1.5)
            cell?.splasg_view.dropShadows()
            cell?.splasg_view.layer.cornerRadius = 12
//        }
//        else{
//        cell!.splaceIconImg.image = UIImage(named:imgArray[indexPath.row] as! String )
//        cell?.lblFooter.text = footerLbl[indexPath.item]
//        cell?.sublblFooter.text = subTxt[indexPath.item]
//        cell?.sublblFooter.setLineHeight(lineHeight: 1.5)
//      // cell?.sublblFooter.textAlignment = NSTextAlignment.center;
//        cell?.splasg_view.dropShadows()
//        cell?.splasg_view.layer.cornerRadius = 12
//        }
        return cell!
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize
    {
       
        return CGSize(width: self.clvSpalsh.frame.size.width , height: self.clvSpalsh.frame.size.height)
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumLineSpacingForSectionAt section: Int) -> CGFloat {
        return 0
    }
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumInteritemSpacingForSectionAt section: Int) -> CGFloat {
        return 0
    }
    
    
    func scrollViewDidEndDecelerating(_ scrollView: UIScrollView)
    {
        let center = self.view.convert(self.clvSpalsh.center, to: self.clvSpalsh)
        let index = clvSpalsh!.indexPathForItem(at: center)
        let indexx = index![1]
        pgControl?.currentPage = indexx
        
        if indexx == 4 {
            lblGetStarted.isHidden = false
                      getStartbtn.isHidden = false
                        pgControl.isHidden = true
        }else {
            lblGetStarted.isHidden = true
                    getStartbtn.isHidden = true
                    pgControl.isHidden = false
        }

       
    }
    
    func scrollViewDidEndScrollingAnimation(_ scrollView: UIScrollView)
    {
        
        let center = self.view.convert(self.clvSpalsh.center, to: self.clvSpalsh)
        let index = clvSpalsh!.indexPathForItem(at: center)
        let indexx = index![1]
        pgControl?.currentPage = indexx
//        practice_lbl.text = infoList1[indexx]
//        detai_lbl.text = infoList2[indexx]
//        if index![1] == 4
//        {
//            getStartbtn.isHidden = false
//        }
//        else
//        {
//            getStartbtn.isHidden = true
//        }
    }
}
