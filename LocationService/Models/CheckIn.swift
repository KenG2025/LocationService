//
//  CheckIn.swift
//  LocationService
//
//  Created by Ken Gonzalez on 1/24/26.
//

import Foundation

struct CheckIn: Identifiable{
    let id:UUID
    let latitude: Double
    let longitude: Double
    let timestamp: Date
    
    
    init(latitude: Double, longitude: Double, timestamp: Date) {
        self.id = UUID()
        self.latitude = latitude
        self.longitude = longitude
        self.timestamp = timestamp
    }
    
}
