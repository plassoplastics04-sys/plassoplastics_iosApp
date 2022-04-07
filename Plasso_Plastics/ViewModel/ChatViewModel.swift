//
//  ChatViewModel.swift
//  Plasso_Plastics
//
//  Created by Admin on 01/03/22.
//

import Foundation

struct Chatlist: Codable{
    let id : Int?
    let seller_id : Int?
    let request_id: Int?
    let scrap_type: String?
    let request_image: ProductImage?
    let message_date : String?
    let message : String?
    let created_at: String?
}
struct ProductImage: Codable{
    let image: String?
}

struct ChatDetails : Codable
{
        let id: Int?
        let seller_product_id: Int?
         let request_id: Int?
        let message: String?
        let created_at: String?
        let sender_id: Int?
        let isSender: Int?
        let time: String?
        let message_date: String?
}
struct SendMessage : Codable
{
}
class ChatViewModel{
    
    static let shared = ChatViewModel()
    private init(){}
    
    
    
    func SellerChatList(search: String?, completion: @escaping (NetworkResult<[Chatlist]>) -> Void){
        
        
        let params = [
            "search": search
        ] as [String:Any]
        
        NetworkManager.instance.request(endPoint: .ChatListSeller, parameters: params, showIndicator: true, completion: { (result:NetworkResult<[Chatlist]>) in
            switch result {
            case .success(let data, let code):
                completion(.success(data ,code))
            case .failure( _):
                break
            }
        })
        
    }
    
    
    func SellerChatDetail(ProductId: Int?, completion: @escaping (NetworkResult<[ChatDetails]>) -> Void){
        
        let params = [
            "request_id": ProductId
        ] as [String:Any]
        NetworkManager.instance.request(endPoint: .ChatDetailSeller, parameters: params, showIndicator: false, completion: { (result:NetworkResult<[ChatDetails]>) in
            switch result {
            case .success(let data, let code):
                completion(.success(data ,code))
            case .failure( _):
                break
            }
        })
    }
    
    
    func SellerMessage(ProductId: Int?,Message: String?, completion: @escaping (NetworkResult<SendMessage>) -> Void){
        
        let params = [
            "request_id": ProductId,
            "message" : Message
        ] as [String:Any]
        
        NetworkManager.instance.request(endPoint: .SendMessageSeller, parameters: params, showIndicator: false, completion: { (result:NetworkResult<SendMessage>) in
            switch result {
            case .success(let data, let code):
                completion(.success(data ,code))
            case .failure( _):
                break
            }
        })
    }
    
    func BuyerChatList(search: String?, completion: @escaping (NetworkResult<[Chatlist]>) -> Void){
        
        
        let params = [
            "search": search
        ] as [String:Any]
        NetworkManager.instance.request(endPoint: .ChatListBuyer, parameters: params, showIndicator: true, completion: { (result:NetworkResult<[Chatlist]>) in
            switch result {
            case .success(let data, let code):
                completion(.success(data ,code))
            case .failure( _):
                break
            }
        })
    }
    
    func BuyerChatDetails(ProductId: Int?, completion: @escaping (NetworkResult<[ChatDetails]>) -> Void){
        
        let params = [
            "request_id": ProductId
        ] as [String:Any]
        NetworkManager.instance.request(endPoint: .ChatDetailBuyer, parameters: params, showIndicator: false, completion: { (result:NetworkResult<[ChatDetails]>) in
            switch result {
            case .success(let data, let code):
                completion(.success(data ,code))
            case .failure( _):
                break
            }
        })
    }
    
    func BuyerSendMessage(ProductId: Int?,Message: String?, completion: @escaping (NetworkResult<SendMessage>) -> Void){
        
        let params = [
            "request_id": ProductId,
            "message" : Message
        ] as [String:Any]
        
        NetworkManager.instance.request(endPoint: .SendMessageBuyer, parameters: params, showIndicator: false, completion: { (result:NetworkResult<SendMessage>) in
            switch result {
            case .success(let data, let code):
                completion(.success(data ,code))
            case .failure( _):
                break
            }
        })
    }
    
    
    
}
