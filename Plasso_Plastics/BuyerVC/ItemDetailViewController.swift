//
//  ItemDetailViewController.swift
//  Plasso_Plastics
//
//  Created by Admin on 27/01/22.
//

import UIKit

class ItemDetailViewController: UIViewController {

    @IBOutlet weak var viewTopBack: UIView!
    @IBOutlet weak var tbleView: UITableView!
    override func viewDidLoad() {
        super.viewDidLoad()
        initSetup()
        // Do any additional setup after loading the view.
    }
    

    @IBAction func btnBack(_ sender: Any) {
        popup()
    }
    
}

extension ItemDetailViewController{
    func initSetup(){
        viewTopBack.dropShadow()
        
        tbleView.delegate = self
        tbleView.dataSource = self
        tbleView.backgroundColor = UIColor.init(red: 0/255, green: 0/255, blue: 0/255, alpha: 0.06)
        tbleView.register(UINib(nibName: "itemdetailCell", bundle: nil),forCellReuseIdentifier: "itemdetailCell")
        tbleView.register(UINib(nibName: "ScrapImagesCell", bundle: nil),forCellReuseIdentifier: "ScrapImagesCell")
        tbleView.register(UINib(nibName: "QuantityCell", bundle: nil),forCellReuseIdentifier: "QuantityCell")
    }
}

extension ItemDetailViewController : UITableViewDelegate{
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
}
extension ItemDetailViewController : UITableViewDataSource{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 3
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        if indexPath.row == 0
        {
            guard let cell = tableView.dequeueReusableCell(withIdentifier: "itemdetailCell", for: indexPath) as? itemdetailCell else {
                fatalError("wrong")
            }
            cell.StackFinalPrice.isHidden = true
            cell.StackYourPrice.isHidden = true
            return cell
        }
        else if indexPath.row == 1
        {
            guard let cell = tableView.dequeueReusableCell(withIdentifier: "ScrapImagesCell", for: indexPath) as? ScrapImagesCell else {
                fatalError("wrong")
            }
            return cell
        }
        else{
            guard let cell = tableView.dequeueReusableCell(withIdentifier: "QuantityCell", for: indexPath) as? QuantityCell else {
                fatalError("wrong")
            }
            return cell
        }
    }
    
    
}
