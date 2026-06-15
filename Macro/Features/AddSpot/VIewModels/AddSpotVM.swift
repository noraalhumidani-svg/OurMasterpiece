//
//  AddSpotVM.swift
//  Macro
//
//  Created by Nora Abdullah Alhumaydani on 22/12/1447 AH.
//
import Foundation
import UIKit
import CoreLocation
import Combine
//import Supabase
@MainActor
class AddSpotVM: NSObject, ObservableObject {
        @Published var title          = ""
        @Published var message        = ""
        @Published var selectedImage  : UIImage? = nil
        @Published var visibility: VisibilityMode = .friends
        @Published var selectedFriends: [String] = []
        @Published var isLoading = false
        @Published var isSuccess = false
        @Published var error     : String? = nil
        @Published var currentLocation: CLLocation? = nil
    
    
    private let locationManager = CLLocationManager()
    
    override init() {
        super.init()
        setupLocationManager()
    }
    
    private func setupLocationManager() {
        locationManager.delegate = self
        locationManager.desiredAccuracy = kCLLocationAccuracyNearestTenMeters
        locationManager.requestWhenInUseAuthorization()
    }
    
    
    func postSpot() async {
        guard !title.trimmingCharacters(in: .whitespaces).isEmpty else {
            error = "Please add a place name"
            return
        }
        
        // Request location if we don't have it
        if currentLocation == nil {
            locationManager.requestLocation()
            // Give it a moment to get location
            try? await Task.sleep(nanoseconds: 2_000_000_000) // 2 seconds
        }
        
        guard let location = currentLocation else {
            error = "Location not available. Please check location permissions."
            return
        }

        isLoading = true

        do {
            let lat = location.coordinate.latitude
            let lng = location.coordinate.longitude

            var imageUrl: String? = nil
            if let image = selectedImage {
                imageUrl = try await SpotService.shared.uploadImage(image)
            }

            _ = try await SpotService.shared.addSpot(
                title          : title,
                latitude       : lat,
                longitude      : lng,
                visibilityMode : visibility,
                message        : message.isEmpty ? nil : message,
                imageUrl       : imageUrl,
                visibleTo: visibility == .custom ? selectedFriends : nil
            )

            isSuccess = true

        } catch {
            self.error = error.localizedDescription
        }

        isLoading = false
    }
}

// MARK: - CLLocationManagerDelegate
extension AddSpotVM: CLLocationManagerDelegate {
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        currentLocation = locations.last
    }
    
    func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
        self.error = "Failed to get location: \(error.localizedDescription)"
    }
    
    func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        switch manager.authorizationStatus {
        case .authorizedWhenInUse, .authorizedAlways:
            manager.requestLocation()
        case .denied, .restricted:
            self.error = "Location access denied. Please enable location services in Settings."
        case .notDetermined:
            manager.requestWhenInUseAuthorization()
        @unknown default:
            break
        }
    }
}


