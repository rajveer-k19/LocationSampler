//
//  PermissionRequestView.swift
//  LocationSampler
//

import SwiftUI
import CoreLocation

// MARK: - Ask for Permission
struct PermissionRequestView: View {
    @EnvironmentObject var locationManager: LocationManager
    
    var body: some View {
        VStack(spacing: 25) {
            Image(systemName: "location.circle.fill")
                .font(.system(size: 70))
                .foregroundColor(.blue)
            
            Text("Location Access Required")
                .font(.title2)
                .fontWeight(.semibold)
            
            Text("We need your location to show you relevant information around you.")
                .multilineTextAlignment(.center)
                .foregroundColor(.secondary)
            
            Button("Allow Location") {
                locationManager.requestPermission()
            }
            .buttonStyle(.borderedProminent)
            .controlSize(.large)
        }
    }
}
