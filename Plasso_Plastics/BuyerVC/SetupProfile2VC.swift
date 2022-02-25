//
//  SetupProfile2VC.swift
//  Plasso_Plastics
//
//  Created by Admin on 27/01/22.
//

import UIKit
import Alamofire
import IBAnimatable

class SetupProfile2VC: UIViewController {
    
    
    
    @IBOutlet weak var tfComapanyName: AnimatableTextField!
    @IBOutlet weak var tfPanNo: AnimatableTextField!
    @IBOutlet weak var tfGstNo: AnimatableTextField!
    @IBOutlet weak var tfLocation: AnimatableTextField!
    @IBOutlet weak var ContinueBtn: AnimatableButton!
    @IBOutlet weak var imgGst: UIImageView!
    @IBOutlet weak var imgPan: UIImageView!
    
    var iconClick = true
    var clickIcon = true
    var Cname = String()
    var pan = String()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        initSetup()
        imgGst.isHidden = true
        imgPan.isHidden = true
    }
    
    @IBAction func btnGst(_ sender: Any) {
        createAlert(title: "Plaaso", message: "This is not mandatory at the time of enrolment but withing one month you have to supplied this information otherwise you can not trade on this app.")

    }
    
    @IBAction func btnPan(_ sender: Any) {
        createAlert(title: "Plaaso", message: "This is not mandatory at the time of enrolment but withing one month you have to supplied this information otherwise you can not trade on this app.")

    }
    
    
    
    
    @IBAction func btnLocation(_ sender: Any) {
        let vc = storyboard?.instantiateViewController(withIdentifier: "MapVC") as! MapVC
        vc.delegate = self
        navigationController?.pushViewController(vc, animated: true)
    }
    
    @IBAction func btnContinue(_ sender: Any) {
        if validation(){
            AuthenticationViewModel.shared.Signup(comapanyName: tfComapanyName.text, panNo: tfPanNo.text, gstNo: tfGstNo.text){ [unowned self] data  in
                switch data{
                case .success(let data, let code):
                    let vc = self.storyboard?.instantiateViewController(withIdentifier: "StartedVC") as? StartedVC
                    self.navigationController?.pushViewController(vc!, animated: true)
                    break
                case .failure(let error):
                    break
                }
            }
        }
    }
    
    @IBAction func btnBack(_ sender: Any) {
        popup()
    }
    
    
}

extension SetupProfile2VC: UITextFieldDelegate
{
    
    func validation() -> Bool{
        guard let company = tfComapanyName.text, !company.isBlank else{
            createAlert(title: "plasso", message: "hello")
            return false
        }
        guard let location = tfLocation.text, !location.isBlank else{
            createAlert(title: "plasso", message: "hello")
            return false
        }
        if(tfGstNo.text == ""){
            return true
        }
        else{
            if (tfPanNo.text != pan){
                createAlert(title: "Plasso", message: "Enter Valid Pan")
                return false
            }
            else if(tfComapanyName.text != Cname) {
                createAlert(title: "Plasso", message: "Enter Valid Comapany Name")
                return false
                
            }
            else{
                return true
            }
        }
        //return true
    }
    func textFieldDidEndEditing(_ textField: UITextField) {
        if (textField == tfGstNo){
            if valid(){
                get_data_from_url()
            }
        }
    }
    func valid() -> Bool{
        guard let Gst = tfGstNo.text, !Gst.isBlank else{
            //createAlert(title: "Plasso", message: "Enter Correct GST Number")
            return false
        }
        return true
    }
    
}


extension SetupProfile2VC{
    func initSetup(){
        tfComapanyName.delegate = self
        tfGstNo.delegate = self
        tfPanNo.delegate = self
        tfLocation.delegate = self
        
        
        
        
    }
}




extension SetupProfile2VC {
    func get_data_from_url()
    {
        let urlString = "https://appyflow.in/api/verifyGST?gstNo=\(tfGstNo.text ?? "")&key_secret=Wyw3af2fKHUtbfFBziOyv4XZIVR2"
        Alamofire.request(urlString, method: .get, parameters: [:], encoding: URLEncoding.httpBody, headers: nil).responseJSON { (resposeData) in
            print(resposeData.result.value as Any)
            
            if let responseDict : NSDictionary = resposeData.result.value as? NSDictionary{
                
                let error = responseDict.value(forKey: "error") ?? 0
                let message = responseDict.value(forKey: "message") ?? ""
                let contentInfo = responseDict.value(forKey: "taxpayerInfo") as? NSDictionary
                print("contentInfo:---->",contentInfo)
                let contentDict = contentInfo
                // print(contentInfo?["lgnm"])
                self.Cname = contentInfo?["tradeNam"] as? String ?? ""
                self.pan = contentInfo?["panNo"] as? String ?? ""
                
                if error as? Int == 1{
                    self.createAlert(title: "Plasso", message: message as! String)
                }
                
            }
        }
    }
}
extension SetupProfile2VC: DataSet{
    func sendData(myData: String) {
        tfLocation.text = myData
    }
}
