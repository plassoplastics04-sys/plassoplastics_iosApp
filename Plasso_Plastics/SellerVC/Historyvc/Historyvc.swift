//
//  Historyvc.swift
//  Plasso_Plastics
//
//  Created by Pawan Kumar on 13/09/21.
//

import UIKit

class Historyvc: UIViewController {
    var history : History?
    var historyArray = [HistoryData]()
    @IBOutlet weak var tvlHistory: UITableView!
    @IBOutlet weak var viewBack: UIView!
    @IBOutlet weak var imgHistory: UIImageView!
    @IBOutlet weak var lblHistory: UILabel!
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.setui()
        //hitApi()
       
    }
    
    @IBAction func btnFilter(_ sender: Any) {
        let vc = self.storyboard?.instantiateViewController(withIdentifier: "FilterVc") as! FilterVc
        vc.modalPresentationStyle = .overFullScreen
        present(vc, animated: true, completion: nil)
    }
    
    
    
    func setui()
    {
        viewBack.dropShadow()
        tvlHistory.backgroundColor = UIColor.init(red: 0/255, green: 0/255, blue: 0/255, alpha: 0.06)
        self.tvlHistory.delegate = self
        tvlHistory.isUserInteractionEnabled = true
        self.tvlHistory.dataSource = self
        tvlHistory.register(UINib(nibName: "RequestCell", bundle: nil),forCellReuseIdentifier: "RequestCell")
        
    }
    
    
}

extension Historyvc: UITableViewDelegate,UITableViewDataSource
{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return historyArray.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "RequestCell", for: indexPath) as? RequestCell else {
            fatalError("wrong")
        }
        
        cell.selectionStyle = .none
        cell.Viewback.layer.cornerRadius = 16.0
        cell.Viewback.dropShadows()
        cell.lbltypeItem.text = historyArray[indexPath.row].scrap_type?.scrap_type_name
        cell.lblDate.text =  historyArray[indexPath.row].created_at
        cell.lblWeight.text = historyArray[indexPath.row].quantity
        cell.lbl_Amount.text = historyArray[indexPath.row].price
        cell.img.kf.setImage(with: URL(string: "\(historyArray[indexPath.row].seller_product_images?[0].image ?? "")"), placeholder: nil, options: nil)
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return  UITableView.automaticDimension
    }
    
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let vc = (AppStoryboard.Main.instance.instantiateViewController(withIdentifier: "OrderDetailVc") as? OrderDetailVc)!
        vc.hidesBottomBarWhenPushed = true
        UIApplication.topViewController()?.navigationController?.pushViewController(vc, animated: true)
    }
}
extension Historyvc {
    func hitApi(){
        HomeViewModel.shared.history(){
            [unowned self] data in
            switch(data){
        case .success(let data, _):
                self.history = data
                   if let count = data?.data?.count , count > 0{
                      for i in 0...count - 1{
                     self.historyArray.append((data?.data?[i])!)
                      }
                  }
                tvlHistory.reloadData()
                check()
            break
        case .failure(_):
            break
        }
        }
    }
    
    func check(){
        if historyArray.count == 0{
            tvlHistory.isHidden = true
        }
        else{
            imgHistory.isHidden = true
            lblHistory.isHidden = true
            setui()
        }
    }
}
