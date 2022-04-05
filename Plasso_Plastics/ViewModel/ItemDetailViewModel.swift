//
//  ItemDetailViewModel.swift
//  Plasso_Plastics
//
//  Created by Admin on 10/03/22.
//

import Foundation
import UIKit

struct RequestDetail : Codable{
    let id: Int?
    let quantity: String?
    let quantity_unit_id: Int?
    let price: String?
    let expected_price: String?
    let final_price_buyer: String?
    let final_price_seller: String?
    let rejected_at : String?
    let requestStatus : Requeststatus?
    let request_images: [SellerProductImage]?
    let order_image: [SellerProductImage]?
    let seller_rating: Rating?
    let buyer_rating: Rating?
    let details : Details?
    let quantity_unit: Quantity?
}

//struct UserRatings : Codable{
//    let id:Int?
//    //let rating: String?
//   // let review: String?
//
//}
struct Requeststatus: Codable{
    let placed: String?
    let progress: String?
    let in_process: String?
    let under_plasso: String?
    let delivery_in_process: String?
    let delivery_initiated : String?
    let delivery_completed : String?
    let completed: String?

}

struct Details: Codable{
    let scrap_color, condition_of_scrap, supply_type, application: String?
    let wash_type: Int?
    let moisture, shortage: String?
    let scrap_form: ScrapForm?
    let scrap_type: ScrapType?
    let latitude, longitude, created_at: String?
}
struct SellerRating: Codable{
    
}


class ItemDetailViewModel{
    
    static let shared = ItemDetailViewModel()
    private init(){}
    
    func RequestDetail(type: Int?, id: Int?,completion: @escaping (NetworkResult<RequestDetail>) -> Void){
        
        let params = ["order_status_type" : type,
                      "request_id": id ]
        as [String:Any]
        
        NetworkManager.instance.request(endPoint: .SellerRequestDetail, parameters: params, showIndicator: true, completion: { (result:NetworkResult<RequestDetail>) in
            switch result{
            case .success(let data, let code):
                completion(.success(data ,code))
                
            case .failure( _):
                
                break
            }
        })
    }
    func RequestDetailBuyer(type: Int?, id: Int?,completion: @escaping (NetworkResult<RequestDetail>) -> Void){
        
        let params = ["order_status_type" : type,
                      "request_id": id ]
        as [String:Any]
        
        NetworkManager.instance.request(endPoint: .BuyerRequestDetail, parameters: params, showIndicator: true, completion: { (result:NetworkResult<RequestDetail>) in
            switch result{
            case .success(let data, let code):
                completion(.success(data ,code))
                
            case .failure( _):
                
                break
            }
        })
    }
    
    func SendRatingSeller( request_id: Int?,transaction: Double?, quality_of_order: Double?, delivery: Double?, others: Double?, Review: String?,completion: @escaping (NetworkResult<SellerRating>) -> Void) {
        
    let params = [ "request_id":request_id,//required
                   "transaction":transaction,
                   "quality_of_order":quality_of_order,
                   "delivery":delivery,
                   "others":others,
                   "review": Review ] as [String:Any]
        
        NetworkManager.instance.request(endPoint: .RatingSeller, parameters: params, showIndicator: true, completion: { (result:NetworkResult<SellerRating>) in
            switch result{
            case .success(let data, let code):
                completion(.success(data ,code))
                
            case .failure( _):
                
                break
            }
        })

        
        
    }
    func SendRatingBuyer( request_id: Int?,transaction: Double?, quality_of_order: Double?, delivery: Double?, others: Double?, Review: String?,completion: @escaping (NetworkResult<SellerRating>) -> Void) {
        
    let params = [ "request_id":request_id,//required
                   "transaction":transaction,
                   "quality_of_order":quality_of_order,
                   "delivery":delivery,
                   "others":others,
                   "review": Review ] as [String:Any]
        
        NetworkManager.instance.request(endPoint: .BuyerRating, parameters: params, showIndicator: true, completion: { (result:NetworkResult<SellerRating>) in
            switch result{
            case .success(let data, let code):
                completion(.success(data ,code))
                
            case .failure( _):
                
                break
            }
        })

        
        
    }
    
//    func SendRatingSeller( request_id: Int?,transaction: Double?, quality_of_order: Double?, delivery: Double?, others: Double?, Review: String?,completion: @escaping (NetworkResult<SellerRating>) -> Void) {
//        
//    let params = [ "request_id":request_id,//required
//                   "transaction":transaction,
//                   "quality_of_order":quality_of_order,
//                   "delivery":delivery,
//                   "others":others,
//                   "review": Review ] as [String:Any]
//        
//        NetworkManager.instance.request(endPoint: .RatingSeller, parameters: params, showIndicator: true, completion: { (result:NetworkResult<SellerRating>) in
//            switch result{
//            case .success(let data, let code):
//                completion(.success(data ,code))
//                
//            case .failure( _):
//                
//                break
//            }
//        })
//
//        
//        
//    }
}
