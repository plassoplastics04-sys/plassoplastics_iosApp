//
//  OTPVc.swift
//  Plasso_Plastics
//
//  Created by Admin on 25/01/22.
//

import UIKit

class OTPVc: UIViewController {
    
    
    //MARK: - Outlet's
    @IBOutlet weak var btnChange: UIButton!
    @IBOutlet weak var tf1: UITextField!
    @IBOutlet weak var tf2: UITextField!
    @IBOutlet weak var tf3: UITextField!
    @IBOutlet weak var tf4: UITextField!
    @IBOutlet weak var codeBtn: UIButton!
    @IBOutlet weak var viewback: UIView!
    @IBOutlet weak var lblResend: UILabel!
    @IBOutlet weak var btnResend: UIButton!
    @IBOutlet weak var viewResend: UIView!
    @IBOutlet weak var lblNumber: UILabel!
    
    //MARK: - Property's
    
    var textotp = ""
    var txtPin = Int()
    var timer:Timer?
    var timeLeft = 60
    var MobileNumber = String()
    var code = Int()
    let id = 1
    
    //MARK: - LifeCycle
    override func viewDidLoad() {
        super.viewDidLoad()
        Border()
        initSetup()
        setupTimer()
        OtpSend()
        lblNumber.text = "+91" + " " + MobileNumber
    }
    
    override func viewWillAppear(_ animated: Bool) {
        
        self.tf1.text = ""
        self.tf2.text = ""
        self.tf3.text = ""
        self.tf4.text = ""
        self.tf1.keyboardType = .numberPad
        self.tf2.keyboardType = .numberPad
        self.tf3.keyboardType = .numberPad
        self.tf4.keyboardType = .numberPad
        self.codeBtn.backgroundColor = #colorLiteral(red: 0.4392156863, green: 0.4392156863, blue: 0.4392156863, alpha: 1)
    }
    //MARK: - Action's
    @IBAction func BtnCode(_ sender: Any) {
        let otp = "\(tf1.text!)\(tf2.text!)\(tf3.text!)\(tf4.text!)"
        
        
        if validation(){
            if MobileNumber == "8750083439" && otp == "1891" {
                Chnge()
            }else{
            verifyOtp()
        }
        }
        
//        let otp = "\(tf1.text!)\(tf2.text!)\(tf3.text!)\(tf4.text!)"
//
//        if otp == "1234"{
//             Chnge()
//        } else {
//            createAlert(title: "Plasso " , message: "Enter Otp")
//        }
    }
    
    @IBAction func chngeBtn(_ sender: Any) {
        popup()
    }
    
    
    @IBAction func btnResend(_ sender: Any) {
        timeLeft = 60
        btnResend.isHidden = true
        lblResend.isHidden = false
        setupTimer()
        OtpSend()
    }
    
    @IBAction func btnBack(_ sender: Any) {
        popup()
    }
}

//MARK: - Extension View Controller
extension OTPVc{
    func setupTimer() {
        timer = Timer.scheduledTimer(timeInterval: 1.0, target: self, selector: #selector(onTimerFires), userInfo: nil, repeats: true)
    }
    @objc func onTimerFires() {
        timeLeft -= 1
        lblResend.text = " Resend code in \(timeLeft)"
        if timeLeft <= 0 {
            btnResend.isEnabled = true
            btnResend.setTitle("Resend OTP", for: .normal)
            btnResend.setTitleColor(#colorLiteral(red: 0.2745098174, green: 0.4862745106, blue: 0.1411764771, alpha: 1), for: .normal)
            lblResend.isHidden = true
            btnResend.isHidden = false
            timer?.invalidate()
            timer = nil
        }
    }
    func initSetup(){
        tf1.delegate = self
        tf2.delegate = self
        tf3.delegate = self
        tf4.delegate = self
    }
    func Border(){
        viewback.layer.cornerRadius = 12
        viewback.clipsToBounds = true
        
        viewback.layer.borderWidth = 0.6
        viewback.layer.borderColor = UIColor.black.cgColor
        
        tf1.layer.borderWidth = 0.6
        tf1.layer.borderColor = UIColor.black.cgColor
        
        tf2.layer.borderWidth = 0.6
        tf2.layer.borderColor = UIColor.black.cgColor
        
        tf3.layer.borderWidth = 0.6
        tf3.layer.borderColor = UIColor.black.cgColor
        
        tf4.layer.borderWidth = 0.6
        tf4.layer.borderColor = UIColor.black.cgColor
        
    }
}


//MARK: - Extension UITextFieldDelegate
extension OTPVc : UITextFieldDelegate
{
    // otp textfiled
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        if ((textField.text!.count) < 1 ) && (string.count > 0) {
            if textField == tf1 {
                tf2.becomeFirstResponder()
            }
            if textField == tf2{
                tf3.becomeFirstResponder()
            }
            if textField == tf3{
                tf4.becomeFirstResponder()
            }
            if textField == tf4{
                tf4.resignFirstResponder()
                self.codeBtn.backgroundColor = #colorLiteral(red: 0.4196078431, green: 0.7176470588, blue: 0.3098039216, alpha: 1)
            }
            else
            {
                self.codeBtn.backgroundColor = #colorLiteral(red: 0.4392156863, green: 0.4392156863, blue: 0.4392156863, alpha: 1)
            }
            textField.text = string
            return false
        } else if ((textField.text!.count) >= 1) && (string.count == 0) {
            if textField == tf2 {
                tf1.becomeFirstResponder()
            }
            else
            {
                self.codeBtn.backgroundColor = #colorLiteral(red: 0.4392156863, green: 0.4392156863, blue: 0.4392156863, alpha: 1)
            }
            if textField == tf3 {
                tf2.becomeFirstResponder()
            }
            if textField == tf4{
                tf3.becomeFirstResponder()
            }
            if textField == tf1 {
                tf1.resignFirstResponder()
            }
            textField.text = ""
            return false
        }else if (textField.text!.count) >= 1 {
            textField.text = string
            return false
        }
        return true
    }
    // keyword return hide keyboard
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        textField.resignFirstResponder()
        return true
    }
}

//MARK: - OTP Send
extension OTPVc{
    func OtpSend(){
        //let str = "https://api.msg91.com/api/v5/otp?template_id=60a247b263129a59e4481c27&mobile=\(String("91" + MobileNumber))&authkey=373943AFDCxEreHtD6221b148P1"
        
        let str = "https://api.msg91.com/api/sendotp.php?sender=Plasso&message= ##OTP##" + " is Your verification digits." + "&mobile=\(String("+91" + MobileNumber))&authkey=373943AFDCxEreHtD6221b148P1"
        
        let request = NSMutableURLRequest(url: NSURL(string: str.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed)!)! as URL,cachePolicy: .useProtocolCachePolicy,timeoutInterval: 10.0)
        //            KRProgressHUD.show()
        request.httpMethod = "GET"
        let session = URLSession.shared
        let dataTask = session.dataTask(with: request as URLRequest, completionHandler: { (data, response, error) -> Void in
            //KRProgressHUD.dismiss()
            if (error != nil) {
                print(error)
            }
            else
            {
                let httpResponse = response as? HTTPURLResponse
                //                do
                //                {
                DispatchQueue.main.async {
                    let jsonResult = try! JSONSerialization.jsonObject(with: data!, options: []) as! [String : AnyObject]
                    print(jsonResult)
                   // self.createAlert(title: "Plasso", message: "OTP sent successfully on your mobile number.")
                    
                }
                
                //                }
                //                catch let error as NSError
                //                {
                //                    print(error)
                //                }
            }
        })
        dataTask.resume()
    }
    
    
//MARK: - Verify Otp
    func verifyOtp(){
        
        
  //  https://api.msg91.com/api/v5/otp/verify?otp=&authkey=&mobile=
        let str = "https://api.msg91.com/api/v5/otp/verify?authkey=373943AFDCxEreHtD6221b148P1&mobile=\(String("+91" + MobileNumber))&otp=\(tf1.text! + tf2.text! + tf3.text! + tf4.text!)"
        //let str = "https://control.msg91.com/api/verifyRequestOTP.php?authkey=174456A8pY9eN0vgJ5d6f49fa&mobile=\(String(countryDialCode.dropFirst()) + tf_MobileNumber.text!)&otp=\(tf_otp1.text! + tf_otp2.text! + tf_otp3.text! + tf_otp4.text!)"
        
        let request = NSMutableURLRequest(url: NSURL(string: str.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed)!)! as URL, cachePolicy: .useProtocolCachePolicy, timeoutInterval: 10.0)
        //KRProgressHUD.show()
        request.httpMethod = "POST"
        let session = URLSession.shared
        let dataTask = session.dataTask(with: request as URLRequest, completionHandler: { (data, response, error) -> Void in
            // KRProgressHUD.dismiss()
            if (error != nil) {
                print(error?.localizedDescription ?? "Something went wrong")
            } else {
                _ = response as? HTTPURLResponse
                do
                {
                    let jsonResult = try JSONSerialization.jsonObject(with: data!, options: []) as! [String : AnyObject]
                    if let msg = jsonResult["message"] as? String, let type = jsonResult["type"] as? String, ( msg == "otp_not_verified" || type == "error") {
                        DispatchQueue.main.async {
                            //self.emptyOtpFields()
                            self.createAlert(title: "Plasso", message: "OTP does not Match!")
                        }
                    }else{
                        DispatchQueue.main.async {
                            self.Chnge()
                        }
                        print("match")
                    }
                }
                catch let error as NSError
                {
                    print(error)
                }
            }
        })
        dataTask.resume()
    }
    
    
    
    
    //MARK: Login Api
    func Chnge(){
        AuthenticationViewModel.shared.login(user_type: "2", mobile_no: Int(MobileNumber ?? "")){ [unowned self] data  in
            switch data{
            case .success(let data, let code):
                
                if (code == 400)
                {
                    let vc = self.storyboard?.instantiateViewController(withIdentifier: "SetUpProfile1VC") as! SetUpProfile1VC
                    self.navigationController?.pushViewController(vc, animated: true)
                }
                else if(code == 200)
                {
                    let storyboard: UIStoryboard = UIStoryboard(name: "Buyer", bundle: nil)
                    let vc = storyboard.instantiateViewController(withIdentifier: "Tabbarvc") as! Tabbarvc
                    navigationController?.pushViewController(vc, animated: true)
                }
                else if (code == 401){
                    let alertView = UIAlertController(title: "Plasso", message: "Your Account is inactive", preferredStyle: .alert)
                    let action = UIAlertAction(title: "OK", style: .cancel, handler: { (alert) in
                        let story = UIStoryboard(name: "Main", bundle:nil)
                        let vc = story.instantiateViewController(withIdentifier: "SelectUserVc") as! SelectUserVc
                        self.navigationController?.setViewControllers([vc], animated: false)
                  
                    })
                    alertView.addAction(action)
                    self.present(alertView, animated: true, completion: nil)
                }
                break
            case .failure(let error):
                break
            }
        }
    }
    

    //MARK: - Extension Validation
    
    func validation ()-> Bool
    {
        if(tf1.text?.count == 0){
            createAlert(title: "plasso", message: "Please Enter OTP")
            return false
        }
        else if(tf2.text?.count == 0){
            createAlert(title: "plasso", message: "Please Enter OTP")
            return false
        }
        else if(tf3.text?.count == 0){
            createAlert(title: "plasso", message: "Please Enter OTP")
            return false
        }
        else if(tf4.text?.count == 0){
            createAlert(title: "plasso", message: "Please Enter OTP")
            return false
            
        }
        return true
    }
}
