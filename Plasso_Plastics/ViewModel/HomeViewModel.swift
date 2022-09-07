//
//  HomeViewModel.swift
//  Plasso_Plastics
//
//  Created by Admin on 07/02/22.
//

import Foundation
import UIKit


struct HomeData: Codable{
   
    let banner: [Banner]?
    let advertisement: [Advertisement]?
    let products: [BuyerRequestData]?
    let buyerRequestData: [BuyerRequestData]?
    let rating: [Rating]?
    
}

struct Advertisement: Codable{
    
}
struct BuyerRequestData: Codable{
     let id: Int?
    let quantity : String?
//    let price: String?
    let expected_price : String?
    let final_price_seller: String?
    let validity: String?
    let  latitude: String?
    let longitude: String?
    let details: Details?
    let request_images : [OrderImage]?
    let quantity_unit : QuantityUnit?
}

struct ScrapType : Codable{
    let scrap_type_name : String?
}
struct OrderImage : Codable{
    let image: String?
}
struct ScrapForm : Codable{
    let scrap_form_name: String?
}
struct QuantityUnit : Codable{
    let unit_name: String?
}

struct Rating: Codable{
    let review: String?
    let rating: String?
    let user : Seller?
    let seller: Seller?
    
}
struct Seller: Codable{
    let name: String?
    let image: String?
}

struct Banner: Codable{
    let file: String?
    let file_type : Int?
    
}

struct ViewAll: Codable {
    let data: [BuyerRequestData]?
    let total: Int?
    
}


struct NotificationData: Codable{
    let notification:[Notifications]?
}
struct Notifications : Codable{
    let date: String?
    let list: [List]?
}
struct List : Codable{
    let message: String?
    let time: String?
}

struct statusBuyer : Codable{
    let data : [status]?
    let total: Int?
}//asdasdasd
struct status : Codable{
    let id, seller_id, scrap_type_id: Int?
    let scrap_color, condition_of_scrap, supply_type, application: String?
    let quantity: String?
    let quantity_unit_id: Int?
    let wash_type: Int?
    let moisture, shortage: String?
    let price: String?
    let expected_price: String?
    let final_price_seller: String?
     let final_price_buyer: String?
    let remaining_amount: String?
    let additional_information: String?
    let status, product_status, payment_status: Int?
    let latitude, longitude, requested_on, updatedAt: String?
    let scrapFormID: Int?
    let product_type: Int?
    let orderType: String?
    let validity: String?
    let order_image: [SellerProductImage]?
    let request_images: [SellerProductImage]?
    let details: DataDetail?
    let scrap_type: Scrap?
    let quantity_unit: Quantity?
}


struct DataDetail: Codable{
    let scrap_type: Scrap?
}


// MARK: - QuantityUnit
struct Quantity: Codable {
    let id: Int?
    let unit_name: String?
    //    let status: Int?
    //    let createdAt, updatedAt: String?
}


struct Scrap : Codable{
    let id: Int?
    let scrap_type_name: String?
    //    let scrapTypeDescription: String?
    //    let status: Int?
    //    let created_at, updated_at: String?
}
struct SellerProductImage : Codable {
    let id: Int?
    let image: String?
    //let created_at, updated_at: String?
}

struct History: Codable{
    let data: [HistoryData]?
}
struct HistoryData: Codable{
    let id: Int?
    let price: String?
    let quantity : String?
    let created_at : String
    let seller_product_images: [SellerProductImage]?
    let order_image: [SellerProductImage]
    let scrap_type: Scrap?
    let quantity_unit: Quantity?
}
struct RequestNow : Codable{
    
}


struct ItemDetailBuyer : Codable{
    let id: Int?
    let quantity : String?
    let price: String?
   let expected_price : String?
   let final_price_seller: String?
    let final_price_buyer: String?
   let validity: String?
   let  latitude: String?
   let longitude: String?
    let details: Details?
    let request_images : [OrderImage]?
    let quantity_unit : QuantityUnit?
}



class HomeViewModel{
    
    static let shared = HomeViewModel()
    private init(){}
    func notification(completion: @escaping (NetworkResult<NotificationData>) -> Void){
        
        NetworkManager.instance.request(endPoint: .NotificationSeller,method: .get, parameters: nil,showIndicator: true,isBody: false, completion: { (result:NetworkResult<NotificationData>) in
            
            switch result{
            case .success(let data, let code):
                completion(.success(data ,code))
                
            case .failure( _):
                
                break
            }
        })
        
    }
    
    func notificationBuyer(completion: @escaping (NetworkResult<NotificationData>) -> Void){
        
        NetworkManager.instance.request(endPoint: .BuyerNotification,method: .get, parameters: nil,showIndicator: true,isBody: false, completion: { (result:NetworkResult<NotificationData>) in
            
            switch result{
            case .success(let data, let code):
                completion(.success(data ,code))
                
            case .failure( _):
                
                break
            }
        })
        
    }
    
    
    func home(completion: @escaping (NetworkResult<HomeData>) -> Void){
        
        let params = ["latitude" :  Request.shared.latitude ?? 0.0,
                      "longitude" : Request.shared.longitude ?? 0.0
        ]
        as [String:Any]
        
        NetworkManager.instance.request(endPoint: .HomeFeed, parameters: params, showIndicator: true, completion: { (result:NetworkResult<HomeData>) in
            switch result{
            case .success(let data, let code):
                completion(.success(data ,code))
                
            case .failure( _):
                
                break
            }
        })
        
    }
    
    
    
    
    func Status(type: Int?, page: Int?, fromDate: String?,toDate: String?, completion: @escaping (NetworkResult<statusBuyer>) -> Void){
        
        let params = ["order_status_type" : type,
                      "scrap_type" : Request.shared.selectedScrapId,
                      "page" : page,
                      "from_date" : Request.shared.FromDate,
                      "to_date" : Request.shared.FromDate]
        as [String:Any]
        
        NetworkManager.instance.request(endPoint: .StatusSeller, parameters: params, showIndicator: true, completion: { (result:NetworkResult<statusBuyer>) in
            switch result{
            case .success(let data, let code):
                completion(.success(data ,code))
            case .failure( _):
                break
            }
        })
        
        
    }
    
    func ItemDetail(orderDetail: Int?, completion: @escaping (NetworkResult<ItemDetailBuyer>) -> Void)
    {
        let params = ["request_id": orderDetail] as [String:Any]
        
        NetworkManager.instance.request(endPoint: .ItemDetailSeller, parameters: params, showIndicator: true, completion: { (result:NetworkResult<ItemDetailBuyer>) in
            
            switch result {
            case .success(let data, let code):
                completion(.success(data ,code))
                
            case .failure( _):
                break
            }
        })
        
        
    }
    
    
    
    func history(completion: @escaping (NetworkResult<History>) -> Void){
        
        
        let params = ["product_status_type":"3",
                      "scrap_type":[],
                      "from_date":"",
                      "to_date":"",
                      "page" : 0]
        as [String : Any]
        
        
        
        NetworkManager.instance.request(endPoint: .HistorySeller, parameters: params, showIndicator: true, completion: { (result:NetworkResult<History>) in
            
            switch result {
            case .success(let data, let code):
                completion(.success(data ,code))
                
            case .failure( _):
                break
            }
        })
    }
    
    
    func Requestnow(orderid:String?,image:[UIImage]?, completion: @escaping (NetworkResult<RequestNow>) -> Void){
        let params = ["seller_id":"1",
                      "request_id": orderid,
                      "quantity": Request.shared.quantity,
                      "price": Request.shared.price,
                      "latitude": String(Request.shared.latitude ?? 0.0),
                      "longitude" : String(Request.shared.longitude ?? 0.0),
                      "address": Request.shared.address] as [String : Any]
        
        NetworkManager.instance.multipart(endpoint: .RequestNow, parameters: params,images: image, showIndicator: true, completion: { (result:NetworkResult<RequestNow>) in
            
            switch result {
            case .success(let data, let code):
                completion(.success(data ,code))
                
            case .failure( _):
                break
            }
        })
        
    }
    
    func HomeBuyer(completion: @escaping (NetworkResult<HomeData>) -> Void){
                let params = ["latitude" :  Request.shared.latitude ?? 0.0,
                      "longitude" : Request.shared.longitude ?? 0.0
        ]
        as [String:Any]
        
        NetworkManager.instance.request(endPoint: .BuyerHome, parameters: params, showIndicator: true, completion: { (result:NetworkResult<HomeData>) in
            switch result{
            case .success(let data, let code):
                completion(.success(data ,code))
                
            case .failure( _):
                
                break
            }
        })
        
    }
    func buyerStatus(type: Int?,page: Int?, fromDate: String?,toDate: String?, completion: @escaping (NetworkResult<statusBuyer>) -> Void){
        
        let params = ["order_status_type" : type,
                      "scrap_type" : Request.shared.selectedScrapId,
                      "page" : page,
                      "from_date" : fromDate,
                      "to_date" : toDate]
        as [String:Any]
        
        NetworkManager.instance.request(endPoint: .BuyerStatus, parameters: params, showIndicator: true, completion: { (result:NetworkResult<statusBuyer>) in
            switch result{
            case .success(let data, let code):
                completion(.success(data ,code))
                
            case .failure( _):
                
                break
            }
        })
        
    }
    
    
    func HistoryBuyer(completion: @escaping (NetworkResult<History>) -> Void){
        
        
        let params = ["scrap_type":[],
                      "from_date":"",
                      "to_date":""]
        as [String : Any]
        NetworkManager.instance.request(endPoint: .BuyerHistory, parameters: params, showIndicator: true, completion: { (result:NetworkResult<History>) in
            
            switch result {
            case .success(let data, let code):
                completion(.success(data ,code))
                
            case .failure( _):
                break
            }
        })
    }
    
    
    
    
    func BuyerItemDetail(orderDetail: Int?, completion: @escaping (NetworkResult<ItemDetailBuyer>) -> Void)
    {
        let params = ["request_id": orderDetail] as [String:Any]
        
        NetworkManager.instance.request(endPoint: .BuyerItemDetail, parameters: params, showIndicator: true, completion: { (result:NetworkResult<ItemDetailBuyer>) in
            
            switch result {
            case .success(let data, let code):
                completion(.success(data ,code))
                
            case .failure( _):
                break
            }
        })
    }
    
    
    
    func ViellAllSeller(Page: Int?, completion: @escaping (NetworkResult<[BuyerRequestData]>) -> Void){
        let params = ["latitude" :  Request.shared.latitude ?? 0.0,
                      "longitude" : Request.shared.longitude ?? 0.0,
                      "page" : Page
        ]
        as [String:Any]
        
        NetworkManager.instance.request(endPoint: .ViewAllSeller, parameters: params, showIndicator: true, completion: { (result:NetworkResult<[BuyerRequestData]>) in
            
            switch result {
            case .success(let data, let code):
                completion(.success(data ,code))
                
            case .failure( _):
                break
            }
        })
    }
    
    func ViewAllBuyer(page:Int?, completion: @escaping (NetworkResult<ViewAll>) -> Void){
        let params = ["latitude" :  Request.shared.latitude ?? 0.0,
                      "longitude" : Request.shared.longitude ?? 0.0,
                      "page" : page] as [String:Any]
        NetworkManager.instance.request(endPoint: .ViewAllBuyer, parameters: params, showIndicator: true, completion: { (result:NetworkResult<ViewAll>) in
            
            switch result {
            case .success(let data, let code):
                completion(.success(data ,code))
                
            case .failure( _):
                break
            }
        })
    
}
    
    
    func RequestnowBuyer(orderid:String?, completion: @escaping (NetworkResult<RequestNow>) -> Void){
        
        let params = ["request_id": orderid,
                      "quantity": Request.shared.quantity,
                      "price": Request.shared.price,
                      "latitude": String(Request.shared.latitude ?? 0.0),
                      "longitude" : String(Request.shared.longitude ?? 0.0),
                      "address": Request.shared.address] as [String : Any]
        
        NetworkManager.instance.multipart(endpoint: .RequestNowBuyer, parameters: params, showIndicator: true, completion: { (result:NetworkResult<RequestNow>) in
            
            switch result {
            case .success(let data, let code):
                completion(.success(data ,code))
                
            case .failure( _):
                break
            }
        })
        
    }
}

