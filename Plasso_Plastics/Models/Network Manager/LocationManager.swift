//
//  LocationManager.swift
//  James
//
//  Created by Work on 02/11/20.
//  Copyright © 2020 admin. All rights reserved.
//

import Foundation
import CoreLocation
import IBAnimatable
import GoogleMaps

protocol LocationManagerDelegate {
    func updateLocationCity(cityName : String?)
}

class LocationManager: NSObject,CLLocationManagerDelegate {
    
    
    var locationManager : CLLocationManager?
    var currentLoc : CLLocation?
    static let shared = LocationManager()
    lazy var latitude = CLLocationDegrees()
    lazy var longitude = CLLocationDegrees()
    
    
    var delegate : LocationManagerDelegate?
    var currentCity : String?
    var newaddress = ""
    var pincode : String?
    var city : String?
    var state : String?
   
    
    
   override init() {
        super.init()
    }
    
    
    func startUpdating(){
        locationInitializer()
        updateLocation()
    }
    
    
    
    private func updateUserLocation() {
        locationInitializer()
        updateLocation()
    }
    
    private func updateLocation() {
        locationManager?.delegate = self
        locationManager?.startUpdatingLocation()
    }

    
    private func locationInitializer() {
        
        locationManager = CLLocationManager()
        locationManager?.delegate = self
        locationManager?.desiredAccuracy = kCLLocationAccuracyBest
        locationManager?.requestWhenInUseAuthorization()
    }
    
        
    func locationManager(_ manager: CLLocationManager, didChangeAuthorization status: CLAuthorizationStatus) {
        
        switch status {
            
        case .authorizedWhenInUse,.authorizedAlways:
            locationManager?.startUpdatingLocation()
            
        case .notDetermined:
            locationManager?.requestWhenInUseAuthorization()
            
        case .restricted,.denied:
            settingsAlert()
        }
    }
    
    func settingsAlert() {
        
       //  Alerts.shared.showAlertView(alert: Alert.alert.getLocalised(), message: "To find your pick-up location automatically, turn on location services", buttonTitles: ["Settings"], viewController: ez.topMostVC!)
    }
    
    
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        currentLoc = locations.last
        
        if let lat = currentLoc?.coordinate.latitude ,let lng = currentLoc?.coordinate.longitude {
            latitude = lat.rounded(toPlaces: 4)
            longitude = lng.rounded(toPlaces: 4)
            Request.shared.longitude = longitude
            Request.shared.latitude = latitude
            getAddressFromGeocodeCoordinate(coordinate: CLLocationCoordinate2D(latitude: lat, longitude: lng))
            //getUserCurrentCity()
        }
    }
    
    func stopUpdatingLocation () {
        
        locationManager?.stopUpdatingLocation()
        locationManager?.delegate = nil
    }
    
    //MARK: - Delegate City Fire
    func updateLocationForCurrentCity() {
        
        if CLLocationManager.locationServicesEnabled() {
            
            switch(CLLocationManager.authorizationStatus()) {
                
            case  .restricted, .denied:
                settingsAlert()
                
            case .authorizedAlways, .authorizedWhenInUse:
                
                
                break//self.getUserCurrentCity()
                
            case .notDetermined:
                break
            }
        } else {
            
            print("Location services are not enabled")
            
        }
    }
    
    
//    func getUserCurrentCity() {
//
//
//            let geocoder = CLGeocoder()
//            geocoder.reverseGeocodeLocation(currentLoc ?? CLLocation()) { (placemarks, erro) in
//                var placeMark : CLPlacemark?
//                placeMark = placemarks?[0]
//                print(placeMark?.addressDictionary?["subThoroughfare"] as? String ?? "")
//                let subLocality = (placemarks?.last?.subLocality ?? "")
//                let locality = (placemarks?.first?.locality ?? "")
//                let State = (placemarks?.first?.administrativeArea ?? "")
//                let postal = (placemarks?.first?.postalCode ?? "")
//                self.currentCity =  subLocality + " " + locality + " " + State
//
//                self.state = State
//                self.pincode = postal
//            }
//
//            return
//        }
//    }
    
    func getAddressFromGeocodeCoordinate(coordinate: CLLocationCoordinate2D)
        {
            let geocoder = GMSGeocoder()
            geocoder.reverseGeocodeCoordinate(coordinate) { [self] response , error in
                
                if let address = response?.firstResult() {
                    let line = address.lines! as [String]
                    let City = address.locality! as String
                    let pinCode = address.postalCode ?? ""
                    let State = address.administrativeArea
                    let country = address.country
                     
                     pincode = pinCode
                    city = City
                    state = State
                    
                    print(City)
                    var str = String()
                    for i in line{
                        str = str + i
                    }
                    self.newaddress = str
                    
                currentCity = newaddress
                }
               // tableView.reloadData()
            }
        }


}


extension Double {
    /// Rounds the double to decimal places value
    func rounded(toPlaces places:Int) -> Double {
        let divisor = pow(10.0, Double(places))
        return (self * divisor).rounded() / divisor
    }
}
