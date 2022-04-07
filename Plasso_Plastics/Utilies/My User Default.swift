//
//  My User Default.swift
//  Plasso_Plastics
//
//  Created by Admin on 11/01/22.
//

import Foundation

struct UDKeys
{
   
    static let fcmId = "fcmId"
   
    
}
struct MyUserDefaults {
    private let defaults = UserDefaults.standard
    private init(){}
    static var instance = MyUserDefaults()

    enum Key:String {
        case access_token,name,email,user,userType,fcmToken,address
    }

    func set<T>(value:T,key:Key){
        defaults.set(value, forKey: key.rawValue)
    }
    
    func get<T>(key:Key) -> T?{
        return defaults.value(forKey: key.rawValue) as? T 
    }
    
    
//    func getUser() -> Login?{
//        let userData:Data? = get(key: .user)
//        guard let data = userData else{
//            return nil
//        }
//        do {
//            let user = try JSONDecoder().decode(Login.self, from: data)
//            return user
//        } catch {
//            return nil
//        }
//    }
//    
//    static var fcmId: String? {
//      get {
//        return UserDefaults.standard.value(forKey: UDKeys.fcmId) as? String
//      }
//      set {
//        if let value = newValue {
//          UserDefaults.standard.set(value, forKey: UDKeys.fcmId)
//        }
//        else {
//          UserDefaults.standard.removeObject(forKey: UDKeys.fcmId)
//        }
//      }
//    }
    
}



