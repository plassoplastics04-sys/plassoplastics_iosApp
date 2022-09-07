//
//  ProfileViewModel.swift
//  Plasso_Plastics
//
//  Created by Admin on 31/01/22.
//

import Foundation
import UIKit


struct profiledetail : Codable {
    
    let id: Int?
    let name, email, company_name: String?
    let mobile_no, businessType: Int?
    let image: String?
    let pan_no, gst_no: String?
    //let password: NSNull
    let status: Int?
    let latitude, longitude: String?
    //   // let chatID: NSNull
    let state, city, address: String?
    let pincode, user_Type, creditOption, notificationStatus: Int?
    //let deviceToken: NSNull
    let acceptedAt: String?
    // let rejectedAt, rejectionReason, emailVerifiedAt, rememberToken: NSNull
    let createdAt, updatedAt: String?
}
struct editProfileSeller: Codable{
}


class ProfileViewModel{
    
    static let shared = ProfileViewModel()
    private init(){}
    
    
    func profile(completion: @escaping (NetworkResult<profiledetail>) -> Void ) {
        
        NetworkManager.instance.request(endPoint: .profileDetailSeller,method: .get, parameters: nil,showIndicator: true,isBody: false, completion: { (result:NetworkResult<profiledetail>) in
            switch result{
            case .success(let data, let code):
                completion(.success(data ,code))
                
            case .failure( _):
                
                break
            }
        })
    }
    
    func editProfileS(name: String?, email: String?,number: String?, gstno:String?, companyName: String?, completion: @escaping (NetworkResult<editProfileSeller>) -> Void ){
        
        var imageData = [String: Data]()
     
        let params = ["name" : name,
                      "email" : email,
                      "company_name" : companyName,
                      "mobile_no": number,
                      "gst_no" : gstno]
        
        
        if let image = Request.shared.profilePhoto {
            if  let data = image.jpegData(compressionQuality: 0.01){
                imageData =  ["image" :data]
                
                NetworkManager.instance.multipart(endpoint: .editProfileSeller, image: imageData, parameters: params as [String : Any], showIndicator: true, completion: {(result:NetworkResult<editProfileSeller>) in
                    switch result{
                        
                    case .success(let data, let code):
                        completion(.success(data ,code))
                    case .failure( _):
                        
                        break
                    }
                })
            }
        }else {
            NetworkManager.instance.multipart(endpoint: .editProfileSeller, image: nil, parameters: params as [String : Any], showIndicator: true, completion: {(result:NetworkResult<editProfileSeller>) in
        switch result{
            
        case .success(let data, let code):
            completion(.success(data ,code))
        case .failure( _):
            
            break
        }
    })
        }
        
        
    }
    func BuyerProfile(completion: @escaping (NetworkResult<profiledetail>) -> Void ) {
        
        NetworkManager.instance.request(endPoint: .BuyerProfile,method: .get, parameters: nil,showIndicator: true,isBody: false, completion: { (result:NetworkResult<profiledetail>) in
            switch result{
            case .success(let data, let code):
                completion(.success(data ,code))
                
            case .failure( _):
                
                break
            }
        })
    }
    
    func editProfileBuyer(name: String?, email: String?,number: String?, gstno:String?, companyName: String?, completion: @escaping (NetworkResult<editProfileSeller>) -> Void ){
        var imageData = [String: Data]()
        let params = ["name" : name,
                      "email" : email,
                      "company_name" : companyName,
                      "mobile_no": number,
                      "gst_no" : gstno]
        if let image = Request.shared.profilePhoto {
            if  let data = image.jpegData(compressionQuality: 0.01){
                imageData =  ["image" :data]
        
        NetworkManager.instance.multipart(endpoint: .BuyerEditProfile, image : imageData, parameters: params as [String : Any], showIndicator: true, completion: {(result:NetworkResult<editProfileSeller>) in
            switch result{
                
            case .success(let data, let code):
                completion(.success(data ,code))
            case .failure( _):
                
                break
            }
        })
            }
        }
        else {
            NetworkManager.instance.multipart(endpoint: .BuyerEditProfile, image : nil, parameters: params as [String : Any], showIndicator: true, completion: {(result:NetworkResult<editProfileSeller>) in
                switch result{
                    
                case .success(let data, let code):
                    completion(.success(data ,code))
                case .failure( _):
                    
                    break
                }
            })
        }
    
}
}
