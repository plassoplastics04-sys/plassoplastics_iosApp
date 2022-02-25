//
//  OrderDetailVc.swift
//  Plasso_Plastics
//
//  Created by Pawan Kumar on 08/10/21.
//

import UIKit

class OrderDetailVc: UIViewController {
    
    @IBOutlet weak var tvlOrder:UITableView!
    
  
    override func viewDidLoad() {
        super.viewDidLoad()
        initSetup()

    }

    @IBAction func btnMsgCall(_ sender: Any) {
        let vc = self.storyboard?.instantiateViewController(withIdentifier: "CallVC") as! CallVC
        vc.modalPresentationStyle = .overFullScreen
        present(vc, animated: true, completion: nil)
    }
    
    
    @IBAction func btnBack(_ sender: Any) {
        popup()
    }
    
    
}

extension OrderDetailVc{
    func initSetup(){
        tvlOrder.delegate = self
        tvlOrder.dataSource = self
        tvlOrder.isUserInteractionEnabled = true
        tvlOrder.register(UINib(nibName: "TrackCell", bundle: nil),forCellReuseIdentifier: "TrackCell")
        tvlOrder.register(UINib(nibName: "SendRatingCell", bundle: nil),forCellReuseIdentifier: "SendRatingCell")
        tvlOrder.register(UINib(nibName: "itemdetailCell", bundle: nil),forCellReuseIdentifier: "itemdetailCell")

    }
}
//MARK: - Extension Table view Delegate
extension OrderDetailVc : UITableViewDelegate{
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
}
//MARK: - Extension Table view Data Source
extension OrderDetailVc : UITableViewDataSource{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 3
    }
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        if indexPath.row == 0{
            
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "itemdetailCell", for: indexPath) as? itemdetailCell else {
            fatalError("wrong")
        }
            
    cell.selectionStyle = .none
        return cell
        }
        else if indexPath.row == 1{
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "TrackCell", for: indexPath) as? TrackCell else {
            fatalError("wrong")
        }
            
            cell.selectionStyle = .none
        return cell
            }
        else{
            guard let cell = tableView.dequeueReusableCell(withIdentifier: "SendRatingCell", for: indexPath) as? SendRatingCell else {
                fatalError("wrong")
            }
            cell.selectionStyle = .none
            return cell
        }
        
    }
    
   

        
   
    
}

