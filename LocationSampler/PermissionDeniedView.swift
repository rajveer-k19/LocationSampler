//
//  PermissionDeniedView.swift
//  LocationSampler


import SwiftUI

// MARK: - Permission was Denied
struct PermissionDeniedView: View {
    var body: some View {
        VStack(spacing: 25) {
            Image(systemName: "exclamationmark.triangle.fill")
                .font(.system(size: 70))
                .foregroundColor(.yellow)
            
            Text("Permission Denied")
                .font(.title2)
                .fontWeight(.semibold)
            
            Text("Please enable location services in your iOS Settings to use this feature.")
                .multilineTextAlignment(.center)
                .foregroundColor(.secondary)
            
            if let settingsURL = URL(string: UIApplication.openSettingsURLString) {
                Link("Open Settings", destination: settingsURL)
                    .buttonStyle(.bordered)
                    .controlSize(.large)
            }
        }
    }
}
