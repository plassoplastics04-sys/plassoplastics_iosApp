//
//  Apis.swift
//  ADChat
//
//  Created by Udit on 05/01/22.
//  Copyright © 2019 Udit. All rights reserved.
//

import Foundation
import SwiftUI
enum Api {
    case baseUrl
    case login
    case profileDetailSeller
    case mobileVerify
    case SignUp
    case editProfileSeller
    case NotificationSeller
    case HomeFeed
    case ViewAllSeller
    case StatusSeller
    case SellerRequestDetail
    case RatingSeller
    case ItemDetailSeller
    case TypeOfScrap
    case Application
    case ScrapForm
    case QuantityUnit
    case PostRequest
    case HistorySeller
    case ChatListSeller
    case ChatDetailSeller
    case SendMessageSeller
    case SellerCMS
    case SellerFaq
    case BuyerNotification
    case RequestNow
    case BuyerHome
    case BuyerStatus
    case BuyerRequestDetail
    case BuyerProfile
    case BuyerEditProfile
    case BuyerHistory
    case ViewAllBuyer
    case BuyerItemDetail
    case BuyerPostRequest
    case ChatListBuyer
    case ChatDetailBuyer
    case SendMessageBuyer
    case RequestNowBuyer
    case Call
    case ContactUs
    case BuyerContactUs
    case BuyerRating
    case DeviceToken
    case AppVersion
    

   //MARK: - Development URL "http://15.207.35.97/plasso-plastic/"-
    //MARK: - LIVE URL "https://plassobe.com/"-
    
    var value:String{
        switch self {
        case .baseUrl: return "https://plassobe.com/"
        case .login: return "api/login"
        case .profileDetailSeller: return "api/seller/get-profile"
        case .mobileVerify: return "api/mobile-no"
        case .SignUp: return "api/signup"
        case .editProfileSeller: return "api/seller/edit-profile"
        case .NotificationSeller: return "api/seller/notification"
        case .HomeFeed: return "api/seller/home"
        case .ViewAllSeller: return "api/seller/view-all-item"
        case .StatusSeller: return "api/seller/product/status"
        case .SellerRequestDetail: return "api/seller/product/status-details"
        case .RatingSeller: return  "api/seller/rating-review"
        case .ItemDetailSeller: return "api/seller/item-details"
        case .TypeOfScrap: return "api/scrap-type"
        case .Application: return "api/application"
        case .ScrapForm: return "api/scrap-form"
        case .QuantityUnit: return "api/quantity-unit"
        case .PostRequest: return "api/seller/custom-product"
        case .HistorySeller: return "api/seller/product/status"
        case .ChatListSeller: return "api/seller/chat/list"
        case .ChatDetailSeller: return "api/seller/chat/details"
        case .SendMessageSeller: return "api/seller/chat/send-message"
        case .SellerCMS: return "api/cms"
        case .SellerFaq: return "api/faq"
        case .BuyerNotification: return "api/user/notification"
        case .RequestNow: return "api/seller/request-now"
        case .BuyerHome: return "api/user/home"
        case .BuyerStatus: return "api/user/order-status"
        case .BuyerRequestDetail: return "api/user/order-details"
        case .BuyerProfile: return "api/user/get-profile"
        case .BuyerEditProfile: return "api/user/edit-profile"
        case .BuyerHistory: return "api/user/order-history"
        case .ViewAllBuyer: return "api/user/view-all-product"
        case .BuyerItemDetail: return "api/user/product-details"
        case .ChatListBuyer: return "api/user/chat/list"
        case .ChatDetailBuyer: return "api/user/chat/details"
        case .SendMessageBuyer: return "api/user/chat/send-message"
        case .RequestNowBuyer: return "api/user/request-now"
        case .Call: return "api/help-support"
        case .ContactUs: return "api/seller/contact-us"
        case .DeviceToken: return "api/seller/device-token"
        case .BuyerContactUs: return "api/user/contact-us"
        case .BuyerPostRequest: return "api/user/custom-add-request"
        case .BuyerRating: return "api/user/rating-review"
        case .AppVersion: return "api/app-version"
        }
    }
}
