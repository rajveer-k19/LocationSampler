//
//  ContentView.swift
//  LocationSampler


import SwiftUI
import CoreLocation

struct ContentView: View {
    @EnvironmentObject var locationManager: LocationManager
    
    var body: some View {
        VStack {
            // Switch between the different permission states
            switch locationManager.authorizationStatus {
            case .notDetermined:
                PermissionRequestView()
                
            case .denied, .restricted:
                PermissionDeniedView()
                
            case .authorizedWhenInUse, .authorizedAlways:
                // The heavy-lifting view is isolated!
                LocationDisplayView()
                
            @unknown default:
                Text("Unknown authorization state")
            }
        }
        .padding()
        .animation(.default, value: locationManager.authorizationStatus)
    }
}
