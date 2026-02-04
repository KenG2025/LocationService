//
//  PermissionView.swift
//  LocationService
//
//  Created by Ken Gonzalez on 1/24/26.
//

import SwiftUI
import AVFoundation

struct PermissionView: View {
    
    
    let onEnable: () -> Void
    

        
    var body: some View {
        
        VStack(spacing:12){
            Spacer()
            
            Text("We need the location to save check-ins")
                .multilineTextAlignment(.center)
            
            Spacer()
            
            Button("Enable Location"){
                self.onEnable()
                
            }.buttonStyle(.borderedProminent)
            
            Spacer()
        }
        
        
        
    }
}
