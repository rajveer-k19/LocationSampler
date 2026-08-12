//
//  LocationSamplerApp.swift
//  LocationSampler



import SwiftUI

@main
struct LocationSampleApp: App {
    // StateObject ensures the manager lives as long as the app does
    @StateObject private var locationManager = LocationManager()
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(locationManager)
        }
    }
}
