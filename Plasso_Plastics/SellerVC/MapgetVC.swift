//
//  MapgetVC.swift
//  Plasso_Plastics
//
//  Created by Admin on 28/01/22.
//

import UIKit
import GoogleMaps
import GooglePlaces

class MapgetVC: UIViewController, UIGestureRecognizerDelegate{
    

    @IBOutlet weak var address_txt: UITextView!
   
    @IBOutlet weak var lblText: UILabel!
    @IBOutlet weak var mapview: GMSMapView!
   
    private let searchRadius: Double = 1000
    var markers = [GMSMarker]()
    var push = Int()
    var city = ""
    var lat = Double()
    var long =  Double()
    var lat1 = Double()
    var long1 =  Double()
    var callback:(()->())?
    var delegate : CallBack?
    var darkMarkerIndex = 0
    let locationManager = CLLocationManager()
    
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        address_txt.text = LocationManager.shared.currentCity
        lblText.text = LocationManager.shared.currentCity
        LocationManager.shared.startUpdating()
        lat = LocationManager.shared.latitude
        long = LocationManager.shared.longitude
       // getAddressFromGeocodeCoordinate(coordinate: CLLocationCoordinate2D(latitude: lat, longitude: long))
        Request.shared.longitude = LocationManager.shared.longitude
        Request.shared.latitude = LocationManager.shared.latitude
        Request.shared.pinCode = LocationManager.shared.pincode 
        Request.shared.cityName = LocationManager.shared.city
        Request.shared.stateName = LocationManager.shared.state
        Request.shared.address = LocationManager.shared.currentCity
        city = LocationManager.shared.city ?? ""
    
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1){
            print(LocationManager.shared.currentCity as Any)
            print(LocationManager.shared.latitude)
            print(LocationManager.shared.longitude)
            print(LocationManager.shared.pincode as Any)
            self.setupMarker()
            guard let lati:Double? = LocationManager.shared.latitude,let long:Double? = LocationManager.shared.longitude else {return}
            guard let lat = CLLocationDegrees(exactly: lati ?? 0.0),let lon = CLLocationDegrees(exactly: long ?? 0.0) else {return}
                   let coordinate = CLLocationCoordinate2D(latitude: lat, longitude:lon)
                   self.mapview.camera = GMSCameraPosition(target: coordinate, zoom: 15, bearing: 0, viewingAngle: 0)
        }
        self.setupforlocation()
    }
    
    
    
    override func viewWillAppear(_ animated: Bool) {
        
   
    }
    
    @IBAction func btnRemove(_ sender: Any) {
        lblText.text = ""
    }
    
    
    @IBAction func btnSearch(_ sender: Any) {
        let autoCompleteController = GMSAutocompleteViewController()
        autoCompleteController.delegate = self
        self.present(autoCompleteController, animated: true, completion: nil)
        
    }
    
    
    @IBAction func btnSave(_ sender: Any) {
        let address = Request.shared.address ?? ""
//        let fullAddress = address?.components(separatedBy: ",")
//        let street : String = fullAddress?[0] ?? ""
//        let block : String = fullAddress?[1] ?? ""
//        city = LocationManager.shared.city ?? ""
//        let Final = street + "" + block + " " + city
        delegate?.sendData(myData: address_txt.text)
        if push == 1{
            dismiss(animated: false)
        }else{
        popup()
        }
    }
    
    @IBAction func btnBack(_ sender: Any) {
        if push == 1{
            dismiss(animated: false)
        }
        else
        {
        self.callback?()
        popup()
        }
    }
    
}
  
    
    
   
   
    
 
extension MapgetVC :GMSMapViewDelegate,CLLocationManagerDelegate{
    
    func setupforlocation()
    {
        self.mapview.isMyLocationEnabled = true
        self.mapview.settings.myLocationButton = true
        self.mapview.settings.zoomGestures = true
        self.mapview.settings.scrollGestures = true
        self.mapview.settings.setAllGesturesEnabled(true)
        self.mapview.padding = UIEdgeInsets(top: 0, left: 0, bottom: 25, right: 25)
        self.mapview.delegate = self
        self.locationManager.delegate = self
        self.locationManager.desiredAccuracy = kCLLocationAccuracyNearestTenMeters
        self.locationManager.requestWhenInUseAuthorization()
        self.locationManager.startUpdatingLocation()
        self.locationManager.requestAlwaysAuthorization()
    }
    func didTapMyLocationButton(for mapView: GMSMapView) -> Bool {
        print("tap")
        mapview.clear()
        lat = LocationManager.shared.latitude
        long = LocationManager.shared.longitude
        
        if self.lat != 0.0 && self.long != 0.0
        {
            address_txt.text = LocationManager.shared.currentCity
            lblText.text = LocationManager.shared.currentCity
            let camera: GMSCameraPosition = GMSCameraPosition.camera(withLatitude: self.lat, longitude: self.long, zoom: 18.0)
            self.mapview.camera = camera

        }

         self.mapview.isMyLocationEnabled = true
        self.mapview.reloadInputViews()
        return true
    }
//    func mapView(_ mapView: GMSMapView, idleAt position: GMSCameraPosition) {
//    //
//
//        print(position.target.latitude)
//        print(position.target.longitude)
//        Request.shared.longitude = position.target.longitude
//        Request.shared.latitude = position.target.latitude
//        
//        LocationManager.shared.getAddressFromGeocodeCoordinate(coordinate: CLLocationCoordinate2D(latitude: position.target.latitude, longitude: position.target.longitude))
//        
//        
//        lblText.text = LocationManager.shared.currentCity
//      // getAddressFromGeocodeCoordinate(coordinate: CLLocationCoordinate2D(latitude: position.target.latitude, longitude: position.target.longitude))
//
//
//    }

    
    func setupMarker(){
            let camera = GMSCameraPosition.camera(withLatitude: lat, longitude: long, zoom: 15.0)
            mapview.camera = camera
            let marker = GMSMarker()
            var markerView = UIImageView()
            markerView = UIImageView(image:UIImage(named: "marker"))
            
            marker.iconView = markerView
            marker.position = CLLocationCoordinate2D(latitude: lat, longitude: long)
            marker.groundAnchor = CGPoint(x: 0.5, y: 0.5)
            
            marker.title = ""
            marker.snippet = ""
            marker.map = mapview
            markers.append(marker)
        }
}

   
           

protocol CallBack{
    func sendData(myData: String)
}
    
    
    


extension MapgetVC :GMSAutocompleteViewControllerDelegate
{
    func viewController(_ viewController: GMSAutocompleteViewController, didAutocompleteWith place: GMSPlace)
    {
        if let address = place.formattedAddress
        {
            
            self.mapview.clear()
            self.lat = place.coordinate.latitude
            self.long = place.coordinate.longitude
            print(address)
        }
        LocationManager.shared.getAddressFromGeocodeCoordinate(coordinate: CLLocationCoordinate2D(latitude: place.coordinate.latitude, longitude: place.coordinate.longitude))
       
        self.dismiss(animated: true, completion: {
            self.setupMarker()
            self.address_txt.text = place.formattedAddress
            self.lblText.text = place.formattedAddress
            self.lat1 = place.coordinate.latitude
            self.long1 = place.coordinate.longitude
            Request.shared.longitude = place.coordinate.longitude
            Request.shared.latitude = place.coordinate.latitude
            Request.shared.address = place.formattedAddress
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.1){
                let coordinate = CLLocationCoordinate2D(latitude: self.lat1, longitude: self.long1)
                self.mapview.camera = GMSCameraPosition(target: coordinate, zoom: 15, bearing: 0, viewingAngle: 0)
            }
        })
        
       
        
        
    }
    
    func viewController(_ viewController: GMSAutocompleteViewController, didFailAutocompleteWithError error: Error) {
        print("Error: ", error.localizedDescription)
    }
    
    func wasCancelled(_ viewController: GMSAutocompleteViewController) {
        self.dismiss(animated: true, completion: nil)
    }
    
    func didRequestAutocompletePredictions(_ viewController: GMSAutocompleteViewController) {
        
        UIApplication.shared.isNetworkActivityIndicatorVisible = true
    }
    
    func didUpdateAutocompletePredictions(_ viewController: GMSAutocompleteViewController) {
        UIApplication.shared.isNetworkActivityIndicatorVisible = false
    }
    
}
 
