//
//  ChatViewModel.swift
//  Plasso_Plastics
//
//  Created by Admin on 01/03/22.
//

import Foundation

struct Chatlist: Codable{
    let id : Int?
    let seller_product_id : Int?
    let scrap_type: String?
    let product_image: ProductImage?
    let message_date : String?
    let message : String?
}
struct ProductImage: Codable{
    let image: String?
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
    
    
    
    
}
