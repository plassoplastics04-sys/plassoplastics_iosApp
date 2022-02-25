//
//  Statusvc.swift
//  Plasso_Plastics
//
//  Created by Pawan Kumar on 07/10/21.
//

import UIKit

class Statusvc: UIViewController {
    
    
    @IBOutlet weak var viewBack: UIView!
    @IBOutlet weak var tbl_status: UITableView!
    @IBOutlet weak var segment: CustomSegmentedControl!
    
    var selectedSegment = Int()
    var title_text = String()
    var requestType = 1
    var statusarray = [status]()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setui()
        hitApi()
    }
    
    func setui()
    {
        viewBack.backgroundColor = UIColor.init(red: 0/255, green: 0/255, blue: 0/255, alpha: 0.06)
        self.tbl_status.delegate = self
        self.tbl_status.dataSource = self
        tbl_status.backgroundColor =  UIColor.init(red: 0/255, green: 0/255, blue: 0/255, alpha: 0.06)
        tbl_status.isUserInteractionEnabled = true
        tbl_status.register(UINib(nibName: "RequestCell", bundle: nil),forCellReuseIdentifier: "RequestCell")
    }
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        
    }
    
    @IBAction func segment_click(_ sender: Any) {
        selectedSegment = (sender as AnyObject).selectedSegmentIndex
        if selectedSegment == 0
        {
            requestType = 1
            hitApi()
            self.segment.selectedSegmentTintColor = #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)
            
        }
        else
        {
            requestType = 2
            hitApi()
            self.segment.selectedSegmentTintColor = #colorLiteral(red: 0.9647058824, green: 0.9647058824, blue: 0.9843137255, alpha: 1)
        }
    }
    
    @IBAction func btnFilter(_ sender: Any) {
        let vc = self.storyboard?.instantiateViewController(withIdentifier: "FilterVc") as! FilterVc
        vc.modalPresentationStyle = .overFullScreen
        present(vc, animated: true, completion: nil)
    }
    
    
}
extension Statusvc: UITableViewDelegate,UITableViewDataSource
{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return statusarray.count
    }
    
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "RequestCell", for: indexPath) as? RequestCell else {
            fatalError("wrong")
        }
        cell.selectionStyle = .none
        cell.Viewback.layer.cornerRadius = 16.0
        cell.Viewback.dropShadows()
        cell.contentView.backgroundColor = .clear
        cell.lblWeight.text = statusarray[indexPath.row].quantity ?? ""
        cell.lbl_Amount.text = statusarray[indexPath.row].price
         cell.lbltypeItem.text = statusarray[indexPath.row].scrap_type?.scrap_type_name
        cell.lblDate.text = statusarray[indexPath.row].created_at
        if (statusarray[indexPath.row].seller_product_images?.count) != 0{
        cell.img.kf.setImage(with: URL(string: "\(statusarray[indexPath.row].seller_product_images?[0].image ?? "")"), placeholder: nil, options: nil)
        }else{
            cell.img.image = UIImage(named: "Mask Group 20")
        }
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return  UITableView.automaticDimension
        
    }
//    func tableView(_ tableView: UITableView, willDisplay cell: UITableViewCell, forRowAt indexPath: IndexPath) {
//
//    let rotationTransform = CATransform3DTranslate(CATransform3DIdentity, 0, 200, 0)
//    cell.layer.transform = rotationTransform
//    cell.alpha = 0.5
//
//    UIView.animate(withDuration: 0.5){
//        cell.layer.transform = CATransform3DIdentity
//        cell.alpha = 1.0
//    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let vc = (AppStoryboard.Main.instance.instantiateViewController(withIdentifier: "OrderDetailVc") as? OrderDetailVc)!
        vc.hidesBottomBarWhenPushed = true
        UIApplication.topViewController()?.navigationController?.pushViewController(vc, animated: true)
    }
}

extension Statusvc{
    func hitApi(){
        HomeViewModel.shared.Status(type: requestType, page: 1) { [unowned self]
            data in
            print(data)
            statusarray.removeAll()
            switch data{
            case .success(let data , let code):
                if let count = data?.count , count > 0{
                    for i in 0...count - 1{
                        self.statusarray.append((data?[i])!)
                    }
                }
                tbl_status.reloadData()
                break
            case .failure(_):
                break
            }
        }
    }
}
