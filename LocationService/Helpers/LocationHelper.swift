//
//  LocationHelper.swift
//  LocationService
//
//  Created by Ken Gonzalez on 1/24/26.
//

import Foundation
import CoreLocation
import Combine


@MainActor
final class LocationManager: NSObject, ObservableObject, CLLocationManagerDelegate {
    
    
    // The real CoreLocation manager (Apple API)
    private let manager: CLLocationManager = CLLocationManager()
    
    // Coordinated from device GPS ? WE MIGHTNOT HAVE IT AT SOME POINT
    @Published var location: CLLocationCoordinate2D?
    
    // track status
    @Published var isLoading: Bool = false
    
    // Current permission state (not determined, denied, authorized, etc.)
    @Published var authStatus:CLAuthorizationStatus = .notDetermined
    @Published var NSLocationWhenInUseUsageDescription: String = "Allow Location access"
    
    override init(){
        
        super.init()
        
        manager.delegate = self
        
        manager.desiredAccuracy = kCLLocationAccuracyBest
        
        
        // Read the current status when the app starts.
        authStatus = manager.authorizationStatus
        
    }
    
    
    func requestPermissionAndLocation(){
        
        authStatus = manager.authorizationStatus
        
        
        if authStatus == .notDetermined {
            manager.requestWhenInUseAuthorization()
            return
        }
        
        if authStatus == .authorizedWhenInUse || authStatus == .authorizedAlways {
            requestLocation()
            return
        }
        
    }
    
    
    func requestLocation(){
        isLoading = true
        manager.requestLocation()
    }
    
    
    // MARK: - CLLocationManagerDelegate
    

    // Called when permission changes (user taps Allow / Don't Allow).
    func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
         
        authStatus = manager.authorizationStatus
        
        if authStatus == .authorizedWhenInUse || authStatus == .authorizedAlways {
            requestLocation()
        }   else {
            isLoading = false
        }
    }
    
    
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        
        if let lastLocation = locations.last {
            location = lastLocation.coordinate
        }
        
        isLoading = false
        
    }
    
    
    func locationManager(_ manager: CLLocationManager, didFailWithError error: any Error) {
        
        isLoading = false
        
    }
    
    
    
    
    
    
    
}
