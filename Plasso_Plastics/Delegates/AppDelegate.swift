//
//  AppDelegate.swift
//  Plasso_Plastics
//
//  Created by Pawan Kumar on 07/09/21.
//

import UIKit
import GoogleMaps
import GooglePlaces
import Firebase
import Messages
import FirebaseMessaging
import FirebaseCore
import IQKeyboardManagerSwift


@main
class AppDelegate: UIResponder, UIApplicationDelegate {
    
    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        
        
        IQKeyboardManager.shared.enable = true
        IQKeyboardManager.shared.toolbarTintColor = #colorLiteral(red: 0.2893536091, green: 0.7578443885, blue: 0.7723215818, alpha: 1)
        // Override point for customization after application launch.
        GMSPlacesClient.provideAPIKey("AIzaSyCehke7XKLi1D6FVDUanfHtzfSVJRrOIHQ")
        GMSServices.provideAPIKey("AIzaSyCehke7XKLi1D6FVDUanfHtzfSVJRrOIHQ")
        
        FirebaseApp.configure()
        
        Messaging.messaging().delegate = self
        Messaging.messaging().isAutoInitEnabled = true
        UNUserNotificationCenter.current().delegate = self
        registerForRemoteNotifications(application: application)
        
        return true
    }
    
    
    // MARK: - UISceneSession Lifecycle
    
    func application(_ application: UIApplication, configurationForConnecting connectingSceneSession: UISceneSession, options: UIScene.ConnectionOptions) -> UISceneConfiguration {
        // Called when a new scene session is being created.
        // Use this method to select a configuration to create the new scene with.
        return UISceneConfiguration(name: "Default Configuration", sessionRole: connectingSceneSession.role)
    }
    
    func application(_ application: UIApplication, didDiscardSceneSessions sceneSessions: Set<UISceneSession>) {
        // Called when the user discards a scene session.
        // If any sessions were discarded while the application was not running, this will be called shortly after application:didFinishLaunchingWithOptions.
        // Use this method to release any resources that were specific to the discarded scenes, as they will not return.
    }
    
    
}



extension AppDelegate: UNUserNotificationCenterDelegate {
    
    func registerForRemoteNotifications(application:UIApplication){
           if #available(iOS 10.0, *) {
             // For iOS 10 display notification (sent via APNS)
             UNUserNotificationCenter.current().delegate = self

             let authOptions: UNAuthorizationOptions = [.alert, .badge, .sound]
             UNUserNotificationCenter.current().requestAuthorization(
               options: authOptions,
               completionHandler: {_,_ in })
           } else {
             let settings: UIUserNotificationSettings =
             UIUserNotificationSettings(types: [.alert, .badge, .sound], categories: nil)
             application.registerUserNotificationSettings(settings)
           }
           application.registerForRemoteNotifications()
       }
    
    
    func application(_ application: UIApplication, didRegisterForRemoteNotificationsWithDeviceToken deviceToken: Data) {
        let token = deviceToken.map { String(format: "%02.2hhx", $0) }.joined()
        print("Device Token: \(token)")
        //fcmToken = token
        Messaging.messaging().apnsToken = deviceToken
    }
    //    func application(_ application: UIApplication, didReceiveRemoteNotification userInfo: [AnyHashable: Any], fetchCompletionHandler completionHandler: @escaping (UIBackgroundFetchResult) -> Void) {
    //
    //          //do something  with userinfo
    //    }
    
    
    func userNotificationCenter(_ center: UNUserNotificationCenter, didReceive response: UNNotificationResponse, withCompletionHandler completionHandler: @escaping () -> Void) {
        print("Handle push from background or closed")
        
        //        print(res)
        // if you set a member variable in didReceiveRemoteNotification, you  will know if this is from closed or background
        //  registerForPushNotification()
        print("\(response.notification.request.content.userInfo)")
    }
    
    func application(_ application: UIApplication, didFailToRegisterForRemoteNotificationsWithError error: Error) {
        print("Failted to register for notification :( \(error)")
    }
    func applicationDidBecomeActive(_ application: UIApplication) {
        
        application.applicationIconBadgeNumber = 0;
        NotificationCenter.default.post(name: NSNotification.Name(rawValue: "redirect_notification"), object: nil,userInfo: ["name": 0])
        let appVersion = Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String
        
        print("AppVersion: \(appVersion) ")
        //   hitserviceforAppVersionUpdate(vern: appVersion ?? "")
        
    }
    //when app is in foregorund
    func userNotificationCenter(_ center: UNUserNotificationCenter, willPresent notification: UNNotification, withCompletionHandler completionHandler: @escaping (UNNotificationPresentationOptions) -> Void) {
        print("working")
        //Push Notification
        let info = notification.request.content.userInfo
        let type = info[AnyHashable("type")] as? String
        let msg = info[AnyHashable("message")] as? String
        completionHandler([.sound,.badge,.alert])
    }
    
    
    
}

extension AppDelegate: MessagingDelegate {
    
    func messaging(_ messaging: Messaging, didReceiveRegistrationToken fcmToken: String?) {
        
        print("Firebase registration token: \(fcmToken ?? "Not Found" )")
        
        UserDefaults.standard.setValue(fcmToken, forKey: "fcmToken")
        let _:[String: Any] = ["token": fcmToken ?? ""]
        
        //  NotificationCenter.default.post(name: Notification.Name("FCMToken"), object: nil, userInfo: dataDict)
        
        // TODO: If necessary send token to application server.
        // Note: This callback is fired at each app startup and whenever a new token is generated.
        
    }
    
}
