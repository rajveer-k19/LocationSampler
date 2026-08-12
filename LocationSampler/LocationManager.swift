//
//  LocationManager.swift
//  LocationSampler


import Foundation
import SwiftUI
import CoreLocation
import Combine

// MARK: - 1. The Manager
class LocationManager: NSObject, ObservableObject, CLLocationManagerDelegate {
    
    // The location driver
    private let manager = CLLocationManager()
    
    // Published properties to notify SwiftUI about changes
    @Published var authorizationStatus: CLAuthorizationStatus = .notDetermined
    @Published var lastLocation: CLLocation?
    
    override init() {
        super.init()
        manager.delegate = self
        
        // Immediately grab the current authorization status
        authorizationStatus = manager.authorizationStatus
    }
    
    // Called by the UI when the user taps the "Allow" button
    func requestPermission() {
        manager.requestWhenInUseAuthorization()
    }
    
    // Called by the UI when the view appears, to start the GPS chip
    func startUpdating() {
        // Only start if we have permission
        guard authorizationStatus == .authorizedWhenInUse || authorizationStatus == .authorizedAlways else {
            return
        }
        manager.startUpdatingLocation()
    }
    
    // Called by the UI when the view disappears, to save battery
    func stopUpdating() {
        manager.stopUpdatingLocation()
    }
    
    // MARK: - CLLocationManagerDelegate Methods
    
    // Triggered whenever the user changes the app's permission status
    func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        authorizationStatus = manager.authorizationStatus
        
        // If they just granted permission, automatically start fetching
        if authorizationStatus == .authorizedWhenInUse || authorizationStatus == .authorizedAlways {
            startUpdating()
        }
    }
    
    // Triggered whenever the GPS gets a new coordinate
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        guard let newLocation = locations.last else { return }
        
        // Throttle: Only update if the user moved more than 10 meters
        // This prevents the UI from redrawing 10 times a second.
        if let oldLocation = lastLocation {
            let distance = newLocation.distance(from: oldLocation)
            guard distance > 10 else { return }
        }
        
        // Publish the new location to the view
        lastLocation = newLocation
    }
    
    // Handle errors (user denied precise location, or GPS unavailable)
    func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
        print("Location failed: \(error.localizedDescription)")
        // @Published error message here to show error if required
    }
}
