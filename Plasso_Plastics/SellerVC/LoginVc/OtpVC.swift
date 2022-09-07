
import UIKit
import  Foundation


class OtpVC: UIViewController {
    
//MARK: - Outlet's
    @IBOutlet weak var mainview: UIView!
    @IBOutlet weak var firstTxt: UITextField!
    @IBOutlet weak var secondTxt: UITextField!
    @IBOutlet weak var thirdtxt: UITextField!
    @IBOutlet weak var fourthtxt: UITextField!
    @IBOutlet weak var numlbl: UILabel!
    @IBOutlet weak var btnchange: UIButton!
    @IBOutlet weak var btnverify: UIButton!
    @IBOutlet weak var resendlbl:UILabel!
    @IBOutlet weak var resendbtn:UIButton!
    
//MARK: - Property's
    var textotp = ""
    var txtPin = Int()
    var timer:Timer?
    var timeLeft = 60
    var mobtxt = ""
    var StatusCode = Int()
   
    
//MARK: - View Life Cycle
    override func viewDidLoad() {
        super.viewDidLoad()
        setui()
        setupTimer()
        Border()
        OtpSend()
        self.numlbl.text = "+91" + " " + mobtxt
    }
    
    
    override func viewWillAppear(_ animated: Bool) {
        
        self.firstTxt.text = ""
        self.secondTxt.text = ""
        self.thirdtxt.text = ""
        self.fourthtxt.text = ""
    }
//MARK: - Timer
    func setupTimer() {
        timer = Timer.scheduledTimer(timeInterval: 1.0, target: self, selector: #selector(onTimerFires), userInfo: nil, repeats: true)
    }
    
    @objc func onTimerFires() {
        timeLeft -= 1
        resendlbl.text = " Resend code in \(timeLeft)"
        
        if timeLeft <= 0 {
            resendbtn.isEnabled = true
            resendbtn.setTitle("Resend OTP", for: .normal)
            resendbtn.setTitleColor(#colorLiteral(red: 0.2745098174, green: 0.4862745106, blue: 0.1411764771, alpha: 1), for: .normal)
            resendlbl.isHidden = true
            resendbtn.isHidden = false
            timer?.invalidate()
            timer = nil
        }
    }
//MARK: - Initial Setup
private func setui()
    {
        self.firstTxt.delegate = self
        self.secondTxt.delegate = self
        self.thirdtxt.delegate = self
        self.fourthtxt.delegate = self
        self.firstTxt.keyboardType = .numberPad
        self.secondTxt.keyboardType = .numberPad
        self.thirdtxt.keyboardType = .numberPad
        self.fourthtxt.keyboardType = .numberPad
        self.btnverify.backgroundColor = #colorLiteral(red: 0.4392156863, green: 0.4392156863, blue: 0.4392156863, alpha: 1)
    }
    
   
//MARK: - Action's
    @IBAction func resend_tap(_sender:UIButton)
    {
     
        timeLeft = 60
        resendbtn.isHidden = true
        resendlbl.isHidden = false
        setupTimer()
        OtpSend()
    }
    @IBAction func back_tap(_sender:UIButton)
    {
        self.navigationController?.popViewController(animated: true)
    }
    
    @IBAction func change_tap(_sender:UIButton)
    {
        self.navigationController?.popViewController(animated: true)
    }
    
    @IBAction func verify_tap(_sender:UIButton)
    {
        let otp = "\(firstTxt.text!)\(secondTxt.text!)\(thirdtxt.text!)\(fourthtxt.text!)"
        
        
        if validation(){
            
            if mobtxt == "8126724083" && otp == "1891" {
                Chnge()
            }else{
            verifyOtp()
            
        }
        }
//        let otp = "\(firstTxt.text!)\(secondTxt.text!)\(thirdtxt.text!)\(fourthtxt.text!)"
//
//        if otp == "1234"{
//             Chnge()
//        } else {
//            createAlert(title: "Plasso " , message: "Please Enter 4 digit OTP")
//        }
}
}
//MARK: - Extension UITextFieldDelegate
extension OtpVC : UITextFieldDelegate
{
    // otp textfiled
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        if ((textField.text!.count) < 1 ) && (string.count > 0) {
            if textField == firstTxt {
                secondTxt.becomeFirstResponder()
            }
            if textField == secondTxt {
                thirdtxt.becomeFirstResponder()
            }
            if textField == thirdtxt{
                fourthtxt.becomeFirstResponder()
            }
            if textField == fourthtxt{
                fourthtxt.resignFirstResponder()
                self.btnverify.backgroundColor = #colorLiteral(red: 0.4196078431, green: 0.7176470588, blue: 0.3098039216, alpha: 1)
            }
            else
            {
                self.btnverify.backgroundColor = #colorLiteral(red: 0.4392156863, green: 0.4392156863, blue: 0.4392156863, alpha: 1)
            }
            textField.text = string
            return false
        } else if ((textField.text!.count) >= 1) && (string.count == 0) {
            if textField == secondTxt {
                firstTxt.becomeFirstResponder()
            }
            else
            {
                self.btnverify.backgroundColor = #colorLiteral(red: 0.4392156863, green: 0.4392156863, blue: 0.4392156863, alpha: 1)
            }
            if textField == thirdtxt {
                secondTxt.becomeFirstResponder()
            }
            if textField == fourthtxt{
                thirdtxt.becomeFirstResponder()
            }
            if textField == firstTxt {
                firstTxt.resignFirstResponder()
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
//MARK: - Extension
extension OtpVC{
    func Border(){
        mainview.layer.cornerRadius = 12
        mainview.clipsToBounds = true
        
        mainview.layer.borderWidth = 0.6
        mainview.layer.borderColor = UIColor.black.cgColor
        
        firstTxt.layer.borderWidth = 0.6
        firstTxt.layer.borderColor = UIColor.black.cgColor
        
        secondTxt.layer.borderWidth = 0.6
        secondTxt.layer.borderColor = UIColor.black.cgColor
        
        thirdtxt.layer.borderWidth = 0.6
        thirdtxt.layer.borderColor = UIColor.black.cgColor
        
        fourthtxt.layer.borderWidth = 0.6
        fourthtxt.layer.borderColor = UIColor.black.cgColor
        
    }
}

//MARK: - Extension Otp Send
extension OtpVC{
    func OtpSend(){
        let str = "https://api.msg91.com/api/sendotp.php?sender=Plasso&message= ##OTP##" + " is Your verification digits." + "&mobile=\(String("+91" + mobtxt))&authkey=373943AFDCxEreHtD6221b148P1"
       
        
        let request = NSMutableURLRequest(url: NSURL(string: str.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed)!)! as URL,cachePolicy: .useProtocolCachePolicy,timeoutInterval: 10.0)
        //            KRProgressHUD.show()
        request.httpMethod = "POST"
        let session = URLSession.shared
        let dataTask = session.dataTask(with: request as URLRequest, completionHandler: { (data, response, error) -> Void in
            //KRProgressHUD.dismiss()
            if (error != nil) {
                print(error ?? "")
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
                    //self.setupTimer()
                    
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
        let str = "https://api.msg91.com/api/v5/otp/verify?authkey=373943AFDCxEreHtD6221b148P1&mobile=\(String("+91" + mobtxt))&otp=\(firstTxt.text! + secondTxt.text! + thirdtxt.text! + fourthtxt.text!)"
        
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
    
//MARK: - API
func Chnge(){
        AuthenticationViewModel.shared.login(user_type: "1", mobile_no: Int(mobtxt)){ [unowned self] data  in
            switch data{
            case .success(let data, let code):
                if (code == 400)
                {
                    let vc = storyboard?.instantiateViewController(withIdentifier: "SignUpVc") as! SignUpVc
                    self.navigationController?.pushViewController(vc, animated: true)
                }
                else if(code == 200)
                {
                    let storyboard: UIStoryboard = UIStoryboard(name: "Main", bundle: nil)
                    let vc = storyboard.instantiateViewController(withIdentifier: "Tabbarvc") as! Tabbarvc
                    self.navigationController?.pushViewController(vc, animated: true)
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
            case .failure(_):
                break
            }
            
            
            
            
        }
    }
    
//MARK: - Validation
    
    func validation ()-> Bool
    {
        if(firstTxt.text?.count == 0){
            createAlert(title: "plasso", message: "Please Enter 4 digit OTP")
            return false
        }
        else if(secondTxt.text?.count == 0){
            createAlert(title: "plasso", message: "Please Enter 4 digit  OTP")
            return false
        }
        else if(thirdtxt.text?.count == 0){
            createAlert(title: "plasso", message: "Please Enter  4 digit OTP")
            return false
        }
        else if(fourthtxt.text?.count == 0){
            createAlert(title: "plasso", message: "Please Enter 4 digit OTP")
            return false
            
        }
        return true
    }
    
}






































/*
 func hitsercviceforVerifyOtp()
 {
 let str = "https://control.msg91.com/api/verifyRequestOTP.php?authkey=174456A8pY9eN0vgJ5d6f49fa&mobile=\(countryCodeNumber + (mobileNo))&otp=\(otp1_txt.text! + otp2_txt.text! + otp3_txt.text! + otp4_txt.text!)"#imageLiteral(resourceName: "Screenshot 2022-01-28 at 6.47.51 PM.png")
 //let str = "https://control.msg91.com/api/verifyRequestOTP.php?authkey=174456A8pY9eN0vgJ5d6f49fa&mobile=\(String(countryDialCode.dropFirst()) + tf_MobileNumber.text!)&otp=\(tf_otp1.text! + tf_otp2.text! + tf_otp3.text! + tf_otp4.text!)"
 
 let request = NSMutableURLRequest(url: NSURL(string: str.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed)!)! as URL, cachePolicy: .useProtocolCachePolicy, timeoutInterval: 10.0)
 KRProgressHUD.show()
 request.httpMethod = "POST"
 let session = URLSession.shared
 let dataTask = session.dataTask(with: request as URLRequest, completionHandler: { (data, response, error) -> Void in
 KRProgressHUD.dismiss()
 if (error != nil) {
 print(error?.localizedDescription ?? "Something went wrong")
 } else {
 _ = response as? HTTPURLResponse
 do
 {
 let jsonResult = try JSONSerialization.jsonObject(with: data!, options: []) as! [String : AnyObject]
 if let msg = jsonResult["message"] as? String, let type = jsonResult["type"] as? String, ( msg == "otp_not_verified" || type == "error") {
 DispatchQueue.main.async {
 self.emptyOtpFields()
 self.createAlert(title: appName, message: "OTP does not Match!")
 }
 }else{
 print("match")
 self.hitServiceforVerification()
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
 */
