//
//  LocationViewModel.swift
//  LocationService
//
//  Created by Ken Gonzalez on 1/24/26.
//

import Foundation
import CoreLocation
import Combine



enum LocationViewState{
    case needsPermission
    case loading
    case ready
    case denied
    case failed
    case enabled
}


final class LocationViewModel:ObservableObject {
    
    @Published var viewState: LocationViewState = LocationViewState.needsPermission
    
    
    @Published var latitudeText: String = "--"
    @Published var longitudeText:String = "--"
    
    
    @Published var errorMessage: String = ""
    @Published var checkIns:[CheckIn] = []
    

    private let locationManager : LocationManager = LocationManager()
    private var cancellables: Set<AnyCancellable> = Set<AnyCancellable>()

    
    init(){
        // Observe the changes from location manager
        self.locationManager.objectWillChange.sink{
            [weak self] in
            DispatchQueue.main.async{
                if self != nil{
                    self!.updateUIfromManager()
                }
            }
        }
        .store(in: &self.cancellables)
        
        self.updateUIfromManager()

    }
    
    
    func updateUIfromManager(){
        
        if self.locationManager.isLoading == true {
            self.viewState = LocationViewState.loading
            return
        }
        
        let status: CLAuthorizationStatus = self.locationManager.authStatus
        
        if status == CLAuthorizationStatus.notDetermined {
            self.viewState = LocationViewState.needsPermission
            return
        }
        
        if status == CLAuthorizationStatus.denied || status == CLAuthorizationStatus.restricted{
            self.errorMessage = "Location access is off, Enable it in settings"
            self.viewState = LocationViewState.denied
            return
        }
        
        if self.locationManager.location != nil {
            let coordinate: CLLocationCoordinate2D  = self.locationManager.location!
            self.latitudeText =  String(format: "%.5f", coordinate.latitude)
            self.longitudeText =  String(format: "%.5f", coordinate.longitude)

            self.viewState = LocationViewState.ready
            return
        }
        
        
        self.errorMessage = "Could not read location"
        self.viewState = LocationViewState.failed
        
        
    }
    
    
    
    func saveCheckInButtonTapped(){
        if self.locationManager.location == nil {
            return
        }
        
        let coordinate:CLLocationCoordinate2D = self.locationManager.location!
        
        let newCoord: CheckIn = CheckIn(
            latitude:coordinate.latitude,
            longitude:coordinate.longitude,
            timestamp: Date()
        )
        
        self.checkIns.insert(newCoord,at:0)

    }

    
    func clearAll(){
        self.checkIns.removeAll()
    }
    
    
    
    func enableLocationButtonTapped(){
        self.errorMessage = ""
        self.viewState = LocationViewState.loading
        self.locationManager.requestPermissionAndLocation()
    }
    
    func refreshButtonTapped(){
        self.errorMessage = ""
        self.viewState = LocationViewState.loading
        self.locationManager.requestPermissionAndLocation()

    }
    
    
    

    
    
    
}
