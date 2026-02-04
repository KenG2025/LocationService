//
//  LocationReady.swift
//  LocationService
//
//  Created by Ken Gonzalez on 1/24/26.
//

import SwiftUI


struct LocationReadyView:View {
    
    let latitudeText:String
    let longitudeText:String
    let onRefresh: ()-> Void
    let onSave:()-> Void
    
    
    var body: some View {
        VStack(spacing:12){
            VStack{
                Text("Latitude:\(latitudeText)" )
                Text("Longitude:\(longitudeText)" )
                
                
                HStack{
                    Button("Refresh"){
                        self.onRefresh()
                    }.buttonStyle(.bordered)
                        
                    Button("Save check-in"){
                        self.onSave()
                    }.buttonStyle(.borderedProminent)
                    
                }

            }
        }
    }
}





