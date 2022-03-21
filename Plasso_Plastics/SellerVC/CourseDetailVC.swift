//
//  CourseDetailVC.swift
//  Plasso_Plastics
//
//  Created by Admin on 17/01/22.
//

import UIKit

class CourseDetailVC: UIViewController {

    var selectedIndex : NSInteger! = -1
    var dataArray = [FAQS]()
   // var dataArrayQuestion = [String]()
    
    
    
    @IBOutlet weak var lblDate: UILabel!
    @IBOutlet weak var tableView: UITableView!
    
    
//        var array = ["What scrap metal can be recycled?", "How can I get a fair price for my scrap metal?","Who buys scrap metal in the Midlands?"]
//        var arrayDetailed = ["In publishing and graphic design, Lorem ipsum is a ","In publishing and graphic design, Lorem ipsum is a placeholder text commonly used to demonstrate the visual form of a document In publishing and graphic design, Lorem ipsum is a placeholder text commonly used to demonstrate the visual form of a document or a typeface without relying on meaningful content. Lorem ipsum may be used as a placeholder before final copy is available.","Scrap metals such as aluminum, copper, steel, brass, and iron can be reused many times to make many new products, such as: Construction – roads and bridges Manufacturing – cars and aircraft Containers New and stronger metals Furniture and fittings "]
        override func viewDidLoad() {
            super.viewDidLoad()
            initalSetup()
            hitApi()
            
        }
        
        func initalSetup(){
          
            tableView.delegate = self
            tableView.dataSource = self
        }
        
        @IBAction func actionBtnBack(_ sender: Any) {
            popup()
        }
        
     

    }

    extension CourseDetailVC: UITableViewDelegate,UITableViewDataSource{
        func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
            dataArray.count
        }
        
        
        func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
            let cell = tableView.dequeueReusableCell(withIdentifier: "CourseTableViewCell") as! CourseTableViewCell
            cell.viewBack.dropShadow()
            cell.viewBack.layer.cornerRadius = 12
            cell.lblQuestion.text = dataArray[indexPath.row].question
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





extension CourseDetailVC{
    func hitApi(){
        AuthenticationViewModel.shared.faq(Type: 1){
            [unowned self] data in
            switch data{
            case .success(let data , let code):
                if let count = data?.data.count , count > 0{
                    for i in 0...count - 1{
                        self.dataArray.append((data?.data[i])!)
                        
                       // self.dataArrayQuestion.append((data?.data[i].question)!)
                    }
                    lblDate.text  = "\("Last update on") \(data?.data[0].updated_at ?? "")" 
                }
                //lblDate.text  = "\("Last update on") \(data?.data.updated_at ?? "")" ?? ""
                tableView.reloadData()
                break
            case .failure(_):
                break
            }
        }
    }
        }



class CourseTableViewCell: UITableViewCell{
        
        
   
        
        @IBOutlet weak var lblAnswer: UILabel!
        
        @IBOutlet weak var imgArrow: UIImageView!
        @IBOutlet weak var lblQuestion: UILabel!
        @IBOutlet weak var viewBack: UIView!
        
        @IBOutlet weak var viewMiddle: UIView!
        
        
        override class func awakeFromNib() {
            super.awakeFromNib()
        }
        
    }

