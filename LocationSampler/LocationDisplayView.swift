//
//  LocationDisplayView.swift
//  LocationSampler


import SwiftUI
import CoreLocation

// MARK: - Display the Location (The Scoped View)
struct LocationDisplayView: View {
    @EnvironmentObject var locationManager: LocationManager
    
    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: "map.fill")
                .font(.system(size: 50))
                .foregroundColor(.green)
            
            Text("Your Current Location")
                .font(.headline)
            
            if let location = locationManager.lastLocation {
                // The view redraws ONLY when this specific text changes
                Group {
                    Text("Latitude: \(location.coordinate.latitude, specifier: "%.6f")")
                    Text("Longitude: \(location.coordinate.longitude, specifier: "%.6f")")
                    Text("Accuracy: ±\(location.horizontalAccuracy, specifier: "%.0f") meters")
                }
                .font(.subheadline)
                .foregroundColor(.secondary)
            } else {
                ProgressView()
                    .scaleEffect(1.5)
                    .padding()
                Text("Searching for GPS signal...")
                    .foregroundColor(.secondary)
            }
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 15)
                .fill(Color(.systemBackground))
                .shadow(radius: 5)
        )
        .padding()
        // Start fetching location when this view appears
        .onAppear {
            locationManager.startUpdating()
        }
        // Stop fetching location when this view disappears to save battery
        .onDisappear {
            locationManager.stopUpdating()
        }
    }
}
