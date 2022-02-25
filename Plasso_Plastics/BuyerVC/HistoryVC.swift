//
//  HistoryVC.swift
//  Plasso_Plastics
//
//  Created by Admin on 25/01/22.
//

import UIKit

class HistoryVC: UIViewController {

    @IBOutlet weak var tblView: UITableView!
    @IBOutlet weak var viewTop: UIView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setui()
        // Do any additional setup after loading the view.
    }
    @IBAction func btnFilter(_ sender: Any) {
    }
    
}

extension HistoryVC {
    func setui()
    {
        viewTop.dropShadow()
        tblView.backgroundColor = UIColor.init(red: 0/255, green: 0/255, blue: 0/255, alpha: 0.06)
        self.tblView.delegate = self
        tblView.isUserInteractionEnabled = true
        self.tblView.dataSource = self
        tblView.register(UINib(nibName: "OrderDetailCell", bundle: nil),forCellReuseIdentifier: "OrderDetailCell")
        
    }
    
}

extension HistoryVC: UITableViewDelegate,UITableViewDataSource
{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 10
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "OrderDetailCell", for: indexPath) as? OrderDetailCell else {
            fatalError("wrong")
        }
        
        cell.selectionStyle = .none
      cell.viewBack.layer.cornerRadius = 16.0
       cell.viewBack.dropShadows()
         cell.contentView.backgroundColor = .clear
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return  UITableView.automaticDimension
    }
    
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let vc = ( self.storyboard?.instantiateViewController(withIdentifier: "RequestDetailViewController") as? RequestDetailViewController)!
        vc.hidesBottomBarWhenPushed = true
        UIApplication.topViewController()?.navigationController?.pushViewController(vc, animated: true)

    }
}
