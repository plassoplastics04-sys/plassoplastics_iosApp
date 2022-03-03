//
//  FilterVc.swift
//  Plasso_Plastics
//
//  Created by Admin on 17/01/22.
//

import UIKit
import IBAnimatable


class FilterVc: UIViewController {

    //MARK: = Outlet's
    @IBOutlet weak var tfScrapType: AnimatableTextField!
    @IBOutlet weak var tfFromDate: AnimatableTextField!
    @IBOutlet weak var tfTodate: AnimatableTextField!
    @IBOutlet weak var toDateBtn: UIButton!
    @IBOutlet weak var fromDateBtn: UIButton!
    @IBOutlet weak var ScrapTypeBtn: UIButton!
    
    
    //MARK: - Property's
    let datePicker = UIDatePicker()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        swipe()
        createDatePicker()
        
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
        dismiss(animated: true)
    }
    
    
    //MARK: - Extension
    @IBAction func btnScrapType(_ sender: Any) {
    }
    
    @IBAction func btnFrom(_ sender: Any) {
        createDatePicker()
    }
    
    @IBAction func btnTo(_ sender: Any) {
    }
    
    @IBAction func btnSaveChnges(_ sender: Any) {
    }
    
    
}




extension FilterVc{
    func Setup(){
        //tfTodate.delegate = self
        //tfFromDate.delegate = self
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
        datePicker.minimumDate = Calendar.current.date(byAdding: .year, value: -100, to: Date())
        
    }
    @objc func donePickers() {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .none
        formatter.dateFormat = "d MMMM yyyy"
        formatter.locale = Locale(identifier: "en")
        print(datePicker.date)
        let dateString = formatter.string(from: datePicker.date)
        print(dateString)
        tfFromDate.text = formatter.string(from: datePicker.date)
        view.endEditing(true)
    }
}
