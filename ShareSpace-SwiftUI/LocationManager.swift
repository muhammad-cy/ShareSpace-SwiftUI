import Foundation
import CoreLocation
import SwiftUI

class LocationManager: NSObject, ObservableObject, CLLocationManagerDelegate {
    private let manager = CLLocationManager()
    private let geocoder = CLGeocoder()               // NEW
    
    // SwiftUI can observe these
    @Published var lastKnownLocation: CLLocationCoordinate2D?
    @Published var authorizationStatus: CLAuthorizationStatus = .notDetermined
    @Published var cityName: String = "Not set"       // NEW
    
    override init() {
        super.init()
        manager.delegate = self
    }
    
    /// Call this when the user taps "Use my location"
    func requestLocationPermission() {
        manager.requestWhenInUseAuthorization()
    }
    
    /// Optional: ask for a single location update
    func requestOneLocation() {
        manager.requestLocation()
    }
    
    // MARK: - CLLocationManagerDelegate
    
    func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        authorizationStatus = manager.authorizationStatus
        
        switch authorizationStatus {
        case .authorizedWhenInUse, .authorizedAlways:
            // Once allowed, ask for a location
            manager.requestLocation()
        default:
            break
        }
    }
    
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        if let location = locations.first {
            lastKnownLocation = location.coordinate
            print("Location: \(location.coordinate.latitude), \(location.coordinate.longitude)")
            
            // NEW: reverse–geocode to a city name
            updateCityName(from: location)
        }
    }
    
    func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
        print("Location error: \(error.localizedDescription)")
    }
    
    // MARK: - Reverse geocoding
    
    private func updateCityName(from location: CLLocation) {
        geocoder.reverseGeocodeLocation(location) { [weak self] placemarks, error in
            guard let self = self else { return }
            
            if let error = error {
                print("Reverse geocode error: \(error.localizedDescription)")
                return
            }
            
            if let placemark = placemarks?.first {
                // Use the city ("locality") and maybe country
                let city = placemark.locality
                let country = placemark.country
                
                DispatchQueue.main.async {
                    if let city = city, let country = country {
                        self.cityName = "\(city), \(country)"
                    } else if let city = city {
                        self.cityName = city
                    } else if let country = country {
                        self.cityName = country
                    } else {
                        self.cityName = "Unknown area"
                    }
                }
            }
        }
    }
}
