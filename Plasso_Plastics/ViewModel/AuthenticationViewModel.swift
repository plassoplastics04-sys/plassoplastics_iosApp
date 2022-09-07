//
//  AuthenticationViewModel.swift
//  Plasso_Plastics
//
//  Created by Admin on 11/01/22.
//

import Foundation
import UIKit
import Alamofire


struct CMS: Codable{
    let content: String?
    let updated_at : String?
    let updated_on : String?
}

struct Login: Codable{
    let access_token : String?
    let user_type: Int?
    let name: String?
    let address: String?
}
struct verify: Codable{
    
}
struct signUp: Codable{
    let access_token : String?
    let user_type : String?
    let name : String?
    let address: String?
}

struct Faq: Codable{
    let data : [FAQS]
}
struct FAQS: Codable{
    let question: String?
    let answer : String?
    let updated_at: String?
}

struct callModel : Codable {
    let mobile_no : Int?
    let email : String?
}

struct AppVesion: Codable{
      let id: Int?
      let app_version: String?
      let force_update: Int?
}


class AuthenticationViewModel{
    
    static let shared = AuthenticationViewModel()
    private init(){}
    
    
    func login(user_type: String?, mobile_no: Int?, completion: @escaping (NetworkResult<Login>) -> Void){
        
        let params = [
            "user_type": user_type,
            "mobile_no" : mobile_no
        ] as [String:Any]
        
        NetworkManager.instance.request(endPoint: .login, parameters: params, showIndicator: true, loadingText: "", completion: { (result:NetworkResult<Login>) in
            switch result{
            case .success(let data,let code):
                
                if code == 200{
                    let token = data?.access_token
                    MyUserDefaults.instance.set(value: token, key: .access_token)
                    let type = data?.user_type
                    MyUserDefaults.instance.set(value: type, key: .userType)
                    let name = data?.name
                    MyUserDefaults.instance.set(value: name, key: .name)
                    let address = data?.address
                    MyUserDefaults.instance.set(value: address, key: .address)
                    completion(.success(data, code))
                    
                    
                    
                }
                else{
                    print(code)
                    completion(.success(data, code))
                }
            case .failure(_):
                break
            }
        })
        
    }
    
    
    func Verify( mobile_no: Int?, completion: @escaping (NetworkResult<verify>) -> Void){
        
        let params = [
            "user_type": Request.shared.userType,
            "mobile_no" : mobile_no
        ] as [String:Any]
        
        NetworkManager.instance.request(endPoint: .mobileVerify, parameters: params, showIndicator: true, loadingText: "", completion: { (result:NetworkResult<verify>) in
            switch result{
            case .success(let data,let code):
                print(code)
                completion(.success(data, code))
            case .failure(_):
                break
            }
        })
    }
    
    func Signup(comapanyName :String?, panNo :String?, gstNo :String?, completion: @escaping (NetworkResult<signUp>) -> Void){
        let params = [
            "user_type": Request.shared.userType ,
            "mobile_no" : String(Request.shared.number ?? 0),
            "email" : Request.shared.email,
            "name" : Request.shared.name,
           // "city" : Request.shared.cityName ?? "",
           // "state" : Request.shared.stateName ?? "",
            "company_name" : comapanyName,
            "business_type" : String(Request.shared.BusinessType ?? 0),
            "pan_no" : panNo,
            "gst_no" : gstNo,
            "latitude" : String(Request.shared.latitude ?? 0.0),
            "longitude" : String(Request.shared.longitude ?? 0.0),
            "address" : Request.shared.address ?? "",
            "pincode" : Request.shared.pinCode
        ] as [String:Any]
        
        
        
        NetworkManager.instance.multipart(endpoint: .SignUp, parameters: params, showIndicator: true, completion: { (result:NetworkResult<signUp>) in
            switch result{
            case .success(let data, let code):
                let token = data?.access_token
               MyUserDefaults.instance.set(value: token, key: .access_token)
                let type = data?.user_type
                MyUserDefaults.instance.set(value: type, key: .userType)
                let name = data?.name
                MyUserDefaults.instance.set(value: name, key: .name)
                let address = data?.address
                MyUserDefaults.instance.set(value: address, key: .address)
                completion(.success(data, code))
                
            case .failure(_):
                break
            }
        })
        
    }
    
    func AboutUs(Type: Int?,Content_type: Int?, completion: @escaping (NetworkResult<CMS>) -> Void){
        
        let params = [
            "user_type": Type,
            "content_type" : Content_type
        ] as [String:Any]
        NetworkManager.instance.request(endPoint: .SellerCMS,parameters: params, showIndicator: true, completion: { (result:NetworkResult<CMS>) in
        switch result{
        case .success(let data, let code):

            completion(.success(data, code))
        case .failure(_):
            break
        }
    })
    
}
    func faq(Type: Int?,completion: @escaping (NetworkResult<Faq>) -> Void){
        
        let params = [
            "user_type": Type,
            "search" : ""
        ] as [String:Any]
        NetworkManager.instance.request(endPoint: .SellerFaq,parameters: params, showIndicator: true, completion: { (result:NetworkResult<Faq>) in
        switch result{
        case .success(let data, let code):
            completion(.success(data, code))
        case .failure(_):
            break
        }
    })
}
    
    func Call(completion: @escaping (NetworkResult<callModel>) -> Void ) {
        
        NetworkManager.instance.request(endPoint: .Call,method: .get, parameters: nil,showIndicator: true,isBody: false, completion: { (result:NetworkResult<callModel>) in
            switch result{
            case .success(let data, let code):
                completion(.success(data ,code))
            case .failure( _):
                
                break
            }
        })
    }

    func ContactUs(Query: String?, completion: @escaping (NetworkResult<callModel>) -> Void ){
        
        let params = [
            "query": Query,
            "call_opted" : 0]
             as [String:Any]
        
        
        NetworkManager.instance.request(endPoint: .ContactUs,parameters: params, showIndicator: true, completion: { (result:NetworkResult<callModel>) in
            switch result{
            case .success(let data, let code):
                completion(.success(data ,code))
                
            case .failure( _):
                
                break
            }
        })
    }
        func ContactUsBuyer(Query: String?, completion: @escaping (NetworkResult<callModel>) -> Void ){
            
            let params = [
                "query": Query,
                "call_opted" : 0]
                 as [String:Any]
            
            
            NetworkManager.instance.request(endPoint: .BuyerContactUs,parameters: params, showIndicator: true, completion: { (result:NetworkResult<callModel>) in
                switch result{
                case .success(let data, let code):
                    completion(.success(data ,code))
                    
                case .failure( _):
                    
                    break
                }
            })
    }
    func DeviceToken(completion: @escaping (NetworkResult<callModel>) -> Void ){
        
        let token:String = UserDefaults.standard.string(forKey: "fcmToken") ?? ""
        
        let params = [
            "device_token": token]as [String:Any]
        
        
        NetworkManager.instance.request(endPoint: .DeviceToken,parameters: params, showIndicator: true, completion: { (result:NetworkResult<callModel>) in
            switch result{
            case .success(let data, let code):
                completion(.success(data ,code))
                
            case .failure( _):
                
                break
            }
        })
    }
    
    
    func AppVersion(completion: @escaping (NetworkResult<AppVesion>) -> Void){
        
        let param = ["app_type" : "ios"]
        
        
        NetworkManager.instance.request(endPoint: .AppVersion,method: .get, parameters: param, showIndicator: false,isBody: false, completion: { (result:NetworkResult<AppVesion>) in
            switch result{
            case .success(let data, let code):
                print(data)
                completion(.success(data ,code))
                
            case .failure( _):
                
                break
            }
        })
    }
    
}

class Request{
    static var shared = Request()
    
    var profilePhoto: UIImage?
    var name: String?
    var email: String?
    var number: Int?
    var pinCode: String?
    var userType: String?
    var address: String?
    var countryName: String?
    var stateName: String?
    var cityName: String?
    var BusinessType: Int?
    var postColorId:String?
    var isColored: String?
    var longitude: Double?
    var latitude: Double?
    var scrapId : Int?
    var applicationId : String??
    var scrapForm : Int?
    var scrapFormID : Int?
    var unitid : Int?
    var price : String?
    var quantity: String?
    var selectedScrapId = [Int]()
    var selectedScrap = [String]()
    var FromDate : String?
    var toDate: String?
    var total: Int?
    
}
