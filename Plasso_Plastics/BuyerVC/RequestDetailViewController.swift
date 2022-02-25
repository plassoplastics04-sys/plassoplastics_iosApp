//
//  RequestDetailViewController.swift
//  Plasso_Plastics
//
//  Created by Admin on 27/01/22.
//

import UIKit

class RequestDetailViewController: UIViewController {

    @IBOutlet weak var tblView: UITableView!
    @IBOutlet weak var ViewBack: UIView!
    @IBOutlet weak var viewTop: UIView!
    
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        initSetup()

       
    }
    

    @IBAction func btnBack(_ sender: Any) {
        popup()
    }
    
    @IBAction func btnCall(_ sender: Any) {
    }
}

extension RequestDetailViewController{
    func initSetup(){
        tblView.delegate = self
        tblView.dataSource = self
        tblView.backgroundColor = UIColor.init(red: 0/255, green: 0/255, blue: 0/255, alpha: 0.06)
        tblView.isUserInteractionEnabled = true
        tblView.register(UINib(nibName: "TrackCell", bundle: nil),forCellReuseIdentifier: "TrackCell")
        tblView.register(UINib(nibName: "SendRatingCell", bundle: nil),forCellReuseIdentifier: "SendRatingCell")
        tblView.register(UINib(nibName: "itemdetailCell", bundle: nil),forCellReuseIdentifier: "itemdetailCell")
        
    }
}
extension RequestDetailViewController : UITableViewDelegate{
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
   
}
//MARK: - Extension Table view Data Source
extension RequestDetailViewController : UITableViewDataSource{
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

