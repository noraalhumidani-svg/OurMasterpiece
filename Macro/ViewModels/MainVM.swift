//
//  MainVM.swift
//  Macro
//
//  Created by Nora Abdullah Alhumaydani on 22/12/1447 AH.
//
import Foundation
import MapKit
import CoreLocation
import Combine
import Supabase
@MainActor
class MainVM: NSObject, ObservableObject {
    @Published var spots: [Spot] = []
    @Published var selectedSpot: Spot? = nil
    @Published var currentUserId: String = ""
    @Published var isLoading = false
    @Published var currentLocation: CLLocation? = nil
    
    private let locationManager = CLLocationManager()
    
    override init() {
        super.init()
        setupLocationManager()
    }
    
    private func setupLocationManager() {
        locationManager.delegate = self
        locationManager.desiredAccuracy = kCLLocationAccuracyBest
        locationManager.requestWhenInUseAuthorization()
    }
    // On Appear
    func onAppear() async {
        await getCurrentUser()
        requestLocation()
//        await fetchNearbySpots()
        func onAppear() async {
            await getCurrentUser()
            requestLocation()
        }
    }

    //Get current user
    func getCurrentUser() async {
        let user = try? await AuthService.shared.supabase.auth.currentUser
        currentUserId = user?.id.uuidString ?? ""
    }

    // Fetch nearby spots
    func fetchNearbySpots() async {
        isLoading = true
        do {
            let lat = currentLocation?.coordinate.latitude  ?? 24.7136
            let lng = currentLocation?.coordinate.longitude ?? 46.6753
            spots = try await SpotService.shared.getNearbySpots(lat: lat, lng: lng)
        } catch {
            print("Error fetching spots: \(error.localizedDescription)")
        }
        isLoading = false
    }
    
    func refresh() async {
        await fetchNearbySpots()
    }
    
    func requestLocation() {
        locationManager.requestWhenInUseAuthorization()
        locationManager.startUpdatingLocation()
    }
}

// MARK: - CLLocationManagerDelegate
extension MainVM: CLLocationManagerDelegate {
    func locationManager(
        _ manager: CLLocationManager,
        didUpdateLocations locations: [CLLocation]
    )
    {
        guard let location = locations.last else { return }

        currentLocation = location

        manager.stopUpdatingLocation()

        Task {
            await fetchNearbySpots()
        }
    }
    
    func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
        print("Failed to get location: \(error.localizedDescription)")
    }
    
    func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        switch manager.authorizationStatus {
        case .authorizedWhenInUse, .authorizedAlways:
            manager.startUpdatingLocation()
        case .denied, .restricted:
            print("Location access denied")
        case .notDetermined:
            manager.requestWhenInUseAuthorization()
        @unknown default:
            break
        }
    }
}
    
    
    

