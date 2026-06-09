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
class MainVM: ObservableObject {
    @Published var spots: [Spot] = []
    @Published var selectedSpot: Spot? = nil
    @Published var currentUserId: String = ""
    @Published var isLoading = false
    private let locationManager = CLLocationManager()
    // On Appear
        func onAppear() async {
            requestLocation()
            await getCurrentUser()
            await fetchNearbySpots()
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
                let lat = locationManager.location?.coordinate.latitude  ?? 24.7136
                let lng = locationManager.location?.coordinate.longitude ?? 46.6753
                spots = try await SpotService.shared.getNearbySpots(lat: lat, lng: lng)
            } catch {
                print(error.localizedDescription)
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
    
    
    
    //leaderboard
    
    
    //friends
    
    
    
}
