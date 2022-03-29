//
//  MapVC.swift
//  Plasso_Plastics
//
//  Created by Admin on 18/02/22.
//

import UIKit
import GoogleMaps
import GooglePlaces


class MapVC: UIViewController {

    @IBOutlet weak var ViewMap: GMSMapView!
    @IBOutlet weak var lbladdress: UILabel!
    
    
    private let searchRadius: Double = 1000
    var markers = [GMSMarker]()
    var city = ""
    var lat = Double()
    var long =  Double()
    var lat1 = Double()
    var long1 =  Double()
    var delegate : DataSet?
    var push : Int?
    var darkMarkerIndex = 0
    let locationManager = CLLocationManager()
    
    
    
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        lbladdress.text = LocationManager.shared.currentCity
    
    Request.shared.longitude = LocationManager.shared.longitude
    Request.shared.latitude = LocationManager.shared.latitude
    Request.shared.pinCode = LocationManager.shared.pincode
    Request.shared.cityName = LocationManager.shared.city
    Request.shared.stateName = LocationManager.shared.state
    Request.shared.address = LocationManager.shared.currentCity
    city = LocationManager.shared.city ?? ""

    
    DispatchQueue.main.asyncAfter(deadline: .now() + 0.1){
        print(LocationManager.shared.currentCity)
        print(LocationManager.shared.latitude)
        print(LocationManager.shared.longitude)
        print(LocationManager.shared.pincode)
        
        guard let lati:Double? = LocationManager.shared.latitude,let long:Double? = LocationManager.shared.longitude else {
            return
            
        }
        guard let lat = CLLocationDegrees(exactly: lati ?? 0.0),let lon = CLLocationDegrees(exactly: long ?? 0.0) else {
            return
            
        }
               let coordinate = CLLocationCoordinate2D(latitude: lat, longitude:lon)
               self.ViewMap.camera = GMSCameraPosition(target: coordinate, zoom: 15, bearing: 0, viewingAngle: 0)
    }
    self.setupforlocation()
    // Do any additional setup after loading the view.
}

    
    @IBAction func btnContinue(_ sender: Any) {
        let address = Request.shared.address
        let fullAddress = address?.components(separatedBy: ",")
        
        let street : String = fullAddress?[0] ?? ""
        let block : String = fullAddress?[1] ?? ""
        city = LocationManager.shared.city ?? ""
       let Final = street + "" + block + " " + city
        delegate?.sendData(myData: Final)
        if push == 1{
            dismiss(animated: false)
        }else{
        popup()
        }
       
    }
    
    
    @IBAction func btnBAck(_ sender: Any) {
        if push == 1{
            dismiss(animated: false)
        }else{
        popup()
        }
    }
    @IBAction func btnSearch(_ sender: Any) {
               let autoCompleteController = GMSAutocompleteViewController()
                autoCompleteController.delegate = self
                self.present(autoCompleteController, animated: true, completion: nil)
    }
    
    
}
extension MapVC :GMSMapViewDelegate,CLLocationManagerDelegate{
    
    func setupforlocation()
    {
        self.ViewMap.isMyLocationEnabled = true
        self.ViewMap.settings.myLocationButton = true
        self.ViewMap.settings.zoomGestures = true
        self.ViewMap.settings.scrollGestures = true
        self.ViewMap.settings.setAllGesturesEnabled(true)
        self.ViewMap.padding = UIEdgeInsets(top: 0, left: 0, bottom: 25, right: 25)
        self.ViewMap.delegate = self
        self.locationManager.delegate = self
        self.locationManager.desiredAccuracy = kCLLocationAccuracyNearestTenMeters
        self.locationManager.requestWhenInUseAuthorization()
        self.locationManager.startUpdatingLocation()
        self.locationManager.requestAlwaysAuthorization()
    }
    
   
}

   
           

protocol DataSet{
    func sendData(myData: String)
}
    
    
    
    
extension MapVC :GMSAutocompleteViewControllerDelegate
{
    func viewController(_ viewController: GMSAutocompleteViewController, didAutocompleteWith place: GMSPlace)
    {
        if let address = place.formattedAddress
        {
            print(address)
        }
        LocationManager.shared.getAddressFromGeocodeCoordinate(coordinate: CLLocationCoordinate2D(latitude: place.coordinate.latitude, longitude: place.coordinate.longitude))
       
        self.dismiss(animated: true, completion: {
            
            self.lbladdress.text = LocationManager.shared.currentCity
            self.lat1 = place.coordinate.latitude
            self.long1 = place.coordinate.longitude
            Request.shared.longitude = place.coordinate.longitude
            Request.shared.latitude = place.coordinate.latitude
            Request.shared.address = LocationManager.shared.currentCity
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.1){
                let coordinate = CLLocationCoordinate2D(latitude: self.lat1, longitude: self.long1)
                self.ViewMap.camera = GMSCameraPosition(target: coordinate, zoom: 15, bearing: 0, viewingAngle: 0)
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
 

