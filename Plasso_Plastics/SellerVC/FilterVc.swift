//
//  FilterVc.swift
//  Plasso_Plastics
//
//  Created by Admin on 17/01/22.
//

import UIKit
import IBAnimatable
import DropDown


class FilterVc: UIViewController, UITextFieldDelegate {

    //MARK: = Outlet's
    @IBOutlet weak var viewBack: UIView!
    @IBOutlet weak var tfScrapType: AnimatableTextField!
    @IBOutlet weak var tfFromDate: AnimatableTextField!
    @IBOutlet weak var tfTodate: AnimatableTextField!
    @IBOutlet weak var toDateBtn: UIButton!
    @IBOutlet weak var fromDateBtn: UIButton!
    @IBOutlet weak var ScrapTypeBtn: UIButton!
    
    
    //MARK: - Property's
    let dropScrapType = DropDown()
    let datePicker = UIDatePicker()
    var ScrapTypeArray = [String]()
    var ScrapId = [Int]()
    var Scrap = [String]()
    var selected = [Int]()
 
    var callBAck:(()->())?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        tfScrapType.placeholder = "Select Scrap Type"
        swipe()
        typeOfScrap()
        dropDown()
        createDatePicker()
        toDatePicker()
        viewBack.roundUpperBothCorner(cornerRadius: 30)
        tfTodate.delegate = self
        tfFromDate.text = Request.shared.FromDate
        tfTodate.text =  Request.shared.toDate
        tfScrapType.text = Request.shared.selectedScrap.joined(separator: ", ")
        
    }
    func swipe()
       {
       let gesture = UISwipeGestureRecognizer(target: self, action: #selector(dismissVC))
               gesture.direction = .down
               view.isUserInteractionEnabled = true // For UIImageView
               view.addGestureRecognizer(gesture)
        }
    @objc
    private func dismissVC() {
        Request.shared.selectedScrapId.removeAll()
        dismiss(animated: true)
    }
    
    
    //MARK: - Extension
    @IBAction func btnScrapType(_ sender: Any) {
        dropScrapType.dataSource = ScrapTypeArray
        dropScrapType.show()
    }
    
    @IBAction func btnFrom(_ sender: Any) {
      //  createDatePicker()
    }
    
    @IBAction func btnTo(_ sender: Any) {
        toDatePicker()
    }
    
    @IBAction func btnSaveChnges(_ sender: Any) {
        self.callBAck?()
        dismiss(animated: true)
    }
    func textFieldDidEndEditing(_ textField: UITextField) {
//        if tfFromDate.text > tfTodate.text {
//         createAlert(title: "Plaaso", message: "enter Valid Date")
//        }
    }
    
}
extension FilterVc{
    func  dropDown(){
        dropScrapType.anchorView = tfScrapType
        dropScrapType.bottomOffset = CGPoint(x: 0, y:(dropScrapType.anchorView?.plainView.bounds.height)!)
        dropScrapType.topOffset = CGPoint(x: 0, y:-(dropScrapType.anchorView?.plainView.bounds.height)!)
        dropScrapType.direction = .bottom
        tfScrapType.text =  dropScrapType.selectedItem
        dropScrapType.multiSelectionAction = { [unowned self] (index: [Int], item: [String])  in
                tfScrapType.text = item.joined(separator: ",  ")
            Request.shared.selectedScrapId.removeAll()
            Request.shared.selectedScrap.removeAll()
            for i in index
            {
                Request.shared.selectedScrap.append(ScrapTypeArray[i])
            }
                for i in index
                {
                    Request.shared.selectedScrapId.append(ScrapId[i])
                }
    }
        
}
    
    
    
func createDatePicker()
    {
        let toolbar = UIToolbar()
        toolbar.sizeToFit()
        let doneButtons = UIBarButtonItem(title: "Done", style: UIBarButtonItem.Style.plain, target: self, action: #selector(self.donePickers))
        toolbar.setItems([doneButtons], animated: false)
        toolbar.isUserInteractionEnabled = true
        // toolbar.tintColor = UIColor(red: 88/255, green: 29/255, blue: 93/255, alpha: 1.0)
        toolbar.tintColor = UIColor(red: 0/255, green: 0/255, blue: 0/255, alpha: 1.0)
        toolbar.sizeToFit()
        tfFromDate.inputAccessoryView = toolbar
        tfFromDate.inputView = datePicker
        
        toolbar.isUserInteractionEnabled = true
        datePicker.datePickerMode = .date
        datePicker.locale = Locale(identifier: "en")
        datePicker.datePickerMode = .date
        if #available(iOS 13.4, *)
               {
                   datePicker.preferredDatePickerStyle = .wheels
               }
        datePicker.maximumDate = Calendar.current.date(byAdding: .year, value: 0, to: Date())
        datePicker.minimumDate = Calendar.current.date(byAdding: .year, value: -30, to: Date())
        
    }
    func toDatePicker()
        {
            let toolbar = UIToolbar()
            toolbar.sizeToFit()
            let saveDate = UIBarButtonItem(title: "Done", style: UIBarButtonItem.Style.plain, target: self, action: #selector(self.ToPickers))
            toolbar.setItems([saveDate], animated: false)
            toolbar.isUserInteractionEnabled = true
            // toolbar.tintColor = UIColor(red: 88/255, green: 29/255, blue: 93/255, alpha: 1.0)
            toolbar.tintColor = UIColor(red: 0/255, green: 0/255, blue: 0/255, alpha: 1.0)
            toolbar.sizeToFit()
            tfTodate.inputAccessoryView = toolbar
            tfTodate.inputView = datePicker
            
            toolbar.isUserInteractionEnabled = true
            datePicker.datePickerMode = .date
            datePicker.locale = Locale(identifier: "en")
            datePicker.datePickerMode = .date
            if #available(iOS 13.4, *)
                   {
                       datePicker.preferredDatePickerStyle = .wheels
                   }
            datePicker.maximumDate = Calendar.current.date(byAdding: .year, value: 0, to: Date())
            datePicker.minimumDate = Calendar.current.date(byAdding: .year, value: -30, to: Date())
            
        }
    @objc func donePickers() {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .none
        formatter.dateFormat = "dd MMM yyyy"
        formatter.locale = Locale(identifier: "en")
        print(datePicker.date)
        let dateString = formatter.string(from: datePicker.date)
        print(dateString)
        tfFromDate.text = formatter.string(from: datePicker.date)
       Request.shared.FromDate = dateString
        view.endEditing(true)
    }
    
    @objc func ToPickers() {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .none
        formatter.dateFormat = "dd MMM yyyy"
        formatter.locale = Locale(identifier: "en")
        print(datePicker.date)
        let toDate = formatter.string(from: datePicker.date)
        print(toDate)
        tfTodate.text = formatter.string(from: datePicker.date)
       Request.shared.toDate = toDate
        view.endEditing(true)
    }
    
    
    func typeOfScrap(){
        //MARK: - Api Type of Scrap
        RequestViewModel.shared.typeOfScrap(){ [unowned self]
            data  in
            
            switch data{
            case .success(let data , _):
                if let count = data?.count , count > 0{
                    for i in 0...count - 1{
                        self.ScrapTypeArray.append((data?[i].scrap_type_name)!)
                        self.ScrapId.append((data?[i].id)!)
                    }
                }
                break
            case .failure(_):
                break
            }
        }
}
}
