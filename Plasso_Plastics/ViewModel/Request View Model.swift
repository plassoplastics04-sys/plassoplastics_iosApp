//
//  Request View Model.swift
//  Plasso_Plastics
//
//  Created by Admin on 16/02/22.
//

import Foundation
import UIKit


struct TypeScrap : Codable{
    let id : Int?
    let scrap_type_name : String?
}

struct Application : Codable{
    let id : Int?
    let application_name : String?
}
struct FormScrap : Codable{
    let id : Int?
    let scrap_form_name : String?
}
struct Unit : Codable{
    let id : Int?
    let unit_name : String?
}

struct postRequest : Codable{
    
}

struct Ratings : Codable{
    
}

class RequestViewModel{
    
    
    static let shared = RequestViewModel()
    private init(){}
    
    
    func typeOfScrap(completion: @escaping (NetworkResult<[TypeScrap]>) -> Void){
        
        
        NetworkManager.instance.request(endPoint: .TypeOfScrap, method: .get, parameters: nil,showIndicator: true,isBody: false, completion: { (result:NetworkResult<[TypeScrap]>) in
            
            switch result{
            case .success(let data, let code):
                completion(.success(data ,code))
            case .failure( _):
                break
            }
        })
        
    }
    
    func application(completion: @escaping (NetworkResult<[Application]>) -> Void){
        
        
        NetworkManager.instance.request(endPoint: .Application, method: .get, parameters: nil,showIndicator: true,isBody: false, completion: { (result:NetworkResult<[Application]>) in
            switch result{
            case .success(let data, let code):
                completion(.success(data ,code))
            case .failure( _):
                break
            }
        })
    }
    
    
    func ScrapForm(completion: @escaping (NetworkResult<[FormScrap]>) -> Void){
        NetworkManager.instance.request(endPoint: .ScrapForm, method: .get, parameters: nil,showIndicator: true,isBody: false, completion: { (result:NetworkResult<[FormScrap]>) in
            
            switch result{
            case .success(let data, let code):
                completion(.success(data ,code))
            case .failure( _):
                break
            }
        })
    }
    
    func quantityUnit(completion: @escaping (NetworkResult<[Unit]>) -> Void){
        NetworkManager.instance.request(endPoint: .QuantityUnit, method: .get, parameters: nil,showIndicator: true,isBody: false, completion: { (result:NetworkResult<[Unit]>) in
            
            switch result{
            case .success(let data, let code):
                completion(.success(data ,code))
            case .failure( _):
                break
            }
        })
    }
    
    func postrequest(scrapColor :String?, Quantity :String?, washtype :Int?, supplyType :String?, Shortage :String?, moisture :String?,price :String?,Additional :String?,image: [UIImage]?, completion: @escaping (NetworkResult<postRequest>) -> Void){
        
        let params = ["scrap_type_id" : String(Request.shared.scrapId ?? 0) as Any,
                      "scrap_form_id" :  String(Request.shared.scrapForm ?? 0),
                      "scrap_color" : scrapColor,
                      "application" :  Request.shared.applicationId,
                      "quantity" : Quantity,
                      "quantity_unit_id" :  String(Request.shared.unitid ?? 0),
                      "wash_type" : String(washtype ?? 0),
                      "moisture" : moisture,
                      "price" : price,
                      "shortage" : Shortage,
                      "additional_information" : Additional,
                      "latitude" : String(Request.shared.latitude ?? 0.0),
                      "longitude" : String(Request.shared.longitude ?? 0.0),
                      "supply_type" : supplyType,
                     
        ] as [String:Any]
        
        NetworkManager.instance.multipart(endpoint: .PostRequest, image: nil, parameters: params, fileUrl: nil, images: image, showIndicator: true, completion: {  (result:NetworkResult<postRequest>) in
            switch result{
            case .success(let data, let code):
                completion(.success(data ,code))
            case .failure( _):
                break
            }
        })
    }
    
    func BuyerRequest(scrapColor :String?, Quantity :String?, washtype :Int?, supplyType :String?, Shortage :String?, moisture :String?,price :String?,Additional :String?,image: [UIImage]?, completion: @escaping (NetworkResult<postRequest>) -> Void){
        
        let params = ["scrap_type_id" : String(Request.shared.scrapId ?? 0) as Any,
                      "scrap_form_id" :  String(Request.shared.scrapForm ?? 0),
                      "scrap_color" : scrapColor,
                      "application" :  Request.shared.applicationId,
                      "quantity" : Quantity,
                      "quantity_unit_id" :  String(Request.shared.unitid ?? 0),
                      "wash_type" : String(washtype ?? 0),
                      "moisture" : moisture,
                      "price" : price,
                      "shortage" : Shortage,
                      "additional_information" : Additional,
                      "latitude" : String(Request.shared.latitude ?? 0.0),
                      "longitude" : String(Request.shared.longitude ?? 0.0),
                      "supply_type" : supplyType,
                     
        ] as [String:Any]
        
        NetworkManager.instance.multipart(endpoint: .BuyerPostRequest, image: nil, parameters: params, fileUrl: nil, images: image, showIndicator: true, completion: {  (result:NetworkResult<postRequest>) in
            switch result{
            case .success(let data, let code):
                completion(.success(data ,code))
            case .failure( _):
                break
            }
        })
    }
    
    func Rating(id :Int?, scrap :Int?, Quantity :Int?, delivery :Int?, other :Int?, query :String? ,completion: @escaping (NetworkResult<Ratings>) -> Void){
        let params = ["transaction" : scrap,
                      "quality_of_order" : Quantity,
                      "delivery" : delivery,
                      "others" : other,
                      "review" : query,
                      "request_id" : id
                     ] as [String:Any]
    
        NetworkManager.instance.request(endPoint: .Rating,  parameters: params,  showIndicator: true, completion: {  (result:NetworkResult<Ratings>) in
            switch result{
            case .success(let data, let code):
                completion(.success(data ,code))
            case .failure( _):
                break
            }
        })
        
    }
}
