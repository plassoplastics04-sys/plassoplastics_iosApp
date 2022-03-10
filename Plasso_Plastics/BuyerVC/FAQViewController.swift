//
//  FAQViewController.swift
//  Plasso_Plastics
//
//  Created by Admin on 27/01/22.
//

import UIKit

class FAQViewController: UIViewController {
//MARK: - outlet's
    @IBOutlet weak var lblDate: UILabel!
    @IBOutlet weak var tfSearchBAr: UISearchBar!
    @IBOutlet weak var tblView: UITableView!
    
    
    //MARK: - Property's
    var selectedIndex : NSInteger! = -1
    var dataArray = [FAQS]()
    
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
       initalSetup()
        hitApi()
    }
    
    
    func initalSetup(){
      
        tblView.delegate = self
        tblView.dataSource = self
    }

    
    @IBAction func btnBack(_ sender: Any) {
        popup()
        
    }
    
}
extension FAQViewController: UITableViewDelegate,UITableViewDataSource{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        dataArray.count
    }
    
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "FAQTableCell") as! FAQTableCell
        cell.viewBAck.dropShadow()
        cell.viewBAck.layer.cornerRadius = 12
        cell.lblQuetion.text = dataArray[indexPath.row].question
        cell.lblAnswer.text = dataArray[indexPath.row].answer
        
        
        if indexPath.row == selectedIndex{
            cell.lblAnswer.isHidden = false
            cell.viewMiddle.isHidden = false
            cell.imgArrow.image = #imageLiteral(resourceName: "arrow_up")
          }else{
            cell.lblAnswer.isHidden = true
              cell.viewMiddle.isHidden = true

            cell.imgArrow.image = #imageLiteral(resourceName: "IconDown")
          }
        return cell
    }
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        
        let cell:CourseTableViewCell? = tableView.cellForRow(at: indexPath) as? CourseTableViewCell
        
        if indexPath.row == selectedIndex{
              selectedIndex = -1
            cell?.lblAnswer.isHidden = true
            cell?.viewMiddle.isHidden = true

             
          }else{
            cell?.lblAnswer.isHidden = false
            
              selectedIndex = indexPath.row
          }
        tableView.reloadData()

    }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
    
    
}


extension FAQViewController{
    func hitApi(){
        AuthenticationViewModel.shared.faq(Type: 2){
            [unowned self] data in
            switch data{
            case .success(let data , let code):
                if let count = data?.data.count , count > 0{
                    for i in 0...count - 1{
                        self.dataArray.append((data?.data[i])!)
                        
                       // self.dataArrayQuestion.append((data?.data[i].question)!)
                    }
                }
                //lblDate.text  = "\("Last update on") \(data?.data.updated_at ?? "")" ?? ""
                tblView.reloadData()
                break
            case .failure(_):
                break
            }
        }
    }
        }




class FAQTableCell: UITableViewCell{
    
    @IBOutlet weak var viewBAck: UIView!
    @IBOutlet weak var lblQuetion: UILabel!
    @IBOutlet weak var lblAnswer: UILabel!
    @IBOutlet weak var viewMiddle: UIView!
    @IBOutlet weak var imgArrow: UIImageView!
    
}
