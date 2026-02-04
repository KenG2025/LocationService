//
//  ContentView.swift
//  LocationService
//
//  Created by Ken Gonzalez on 1/24/26.
//

import SwiftUI
import Foundation

struct ContentView: View {
    

    @StateObject private var viewModel: LocationViewModel = LocationViewModel()
    
    
    var body: some View {
        VStack {
            
            Text("Nearby Log").font(.title).bold()
            if viewModel.viewState == LocationViewState.needsPermission{
                PermissionView(onEnable:{
                    viewModel.enableLocationButtonTapped()
                })
            }else if viewModel.viewState == LocationViewState.loading{
                LoadingView()
            }else if viewModel.viewState == LocationViewState.ready {
                LocationReadyView(
                    latitudeText: viewModel.latitudeText,
                    longitudeText: viewModel.longitudeText,
                    onRefresh:{ viewModel.refreshButtonTapped()},
                    onSave:{ viewModel.saveCheckInButtonTapped()}
                )
            } else if viewModel.viewState == LocationViewState.failed{
                FailedView(message:viewModel.errorMessage,onTryAgain:{
                    viewModel.enableLocationButtonTapped()
                    }
                )
            }
            
            Divider()
            
            CheckInListView(
                checkIns: viewModel.checkIns, onClearAll: {
                    viewModel.clearAll()
                }
            )
            
            
        }
    }
}


struct CheckInListView: View {
    let checkIns: [CheckIn]
    let onClearAll: ()-> Void
    
    var body: some View {
        
        VStack{
            HStack{
                Text("Check ins").font(.headline)
                
                Button("Clear All"){
                    onClearAll()
                }.disabled(checkIns.count == 0)
            }
            
            if checkIns.count == 0 {
                Text("No check ins")
            }else {
                List(checkIns){item in
                    
                    VStack{
                        Text(item.timestamp,style: .time)
                        Text(item.timestamp,style: .date)
                        
                        Text("Lat: \(String(format:"%.5f",item.latitude))")
                        
                        Text("Lon: \(String(format:"%.5f",item.longitude))")
                        
                        
                    }
                    
                    
                }
            }
            
        }
        
    }
}




struct FailedView:View {
    
    let message:String
    let onTryAgain: () -> Void
        
    var body: some View {
        VStack{
            Text(message)
            Button("Try again"){
                onTryAgain()
            }.buttonStyle(.bordered)
        }
    }
}


struct LoadingView:View {
    var body: some View {
        VStack{
            ProgressView()
            Text("Getting your location")
        }
    }
}

#Preview {
    ContentView()
}
