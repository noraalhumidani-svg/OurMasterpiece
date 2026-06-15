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
import Foundation
import MapKit
import CoreLocation
import Supabase

@MainActor
class MainVM: NSObject, ObservableObject {

    @Published var spots          : [NearbySpot] = []   // ← NearbySpot
    @Published var selectedSpot   : NearbySpot?  = nil  // ← NearbySpot
    @Published var currentUserId  : String        = ""
    @Published var isLoading      : Bool          = false
    @Published var currentLocation: CLLocation?   = nil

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

    func onAppear() async {
        await getCurrentUser()
        requestLocation() // triggers didUpdateLocations → fetchNearbySpots
    }

    func getCurrentUser() async {
        let user = try? await AuthService.shared.supabase.auth.currentUser
        currentUserId = user?.id.uuidString ?? ""
    }

    func fetchNearbySpots() async {
        isLoading = true
        defer { isLoading = false }
        do {
            let lat = currentLocation?.coordinate.latitude  ?? 24.7136
            let lng = currentLocation?.coordinate.longitude ?? 46.6753
            spots = try await SpotService.shared.getNearbySpots(lat: lat, lng: lng)
            print("Fetched \(spots.count) spots")
            spots.forEach { print("  \($0.title) | imageUrl: \($0.imageUrl ?? "nil") | ownerAvatar: \($0.ownerAvatarUrl ?? "nil")") }
        } catch {
            print("Error fetching spots: \(error.localizedDescription)")
        }
    }

    func refresh() async {
        await fetchNearbySpots()
    }

    func requestLocation() {
        locationManager.requestWhenInUseAuthorization()
        locationManager.startUpdatingLocation()
    }
}

extension MainVM: CLLocationManagerDelegate {
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        guard let location = locations.last else { return }
        currentLocation = location
        manager.stopUpdatingLocation()
        Task { await fetchNearbySpots() }
    }

    func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
        print("Location error: \(error.localizedDescription)")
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
