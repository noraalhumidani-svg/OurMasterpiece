// AddSpotVM.swift

import Foundation
import UIKit
import CoreLocation
import Combine

@MainActor
class AddSpotVM: NSObject, ObservableObject {

    @Published var title             = ""
    @Published var message           = ""
    @Published var selectedImage     : UIImage?       = nil
    @Published var visibility        : VisibilityMode = .friends
    @Published var selectedFriendIDs : Set<UUID>      = []   // UUID from ShareUser
    @Published var isLoading         = false
    @Published var isLoadingFriends  = false
    @Published var isSuccess         = false
    @Published var error             : String?        = nil
    @Published var currentLocation   : CLLocation?    = nil

    // Friends loaded from API
    @Published var friends: [FriendModel] = []

    private let locationManager = CLLocationManager()

    override init() {
        super.init()
        setupLocationManager()
        Task { await loadFriends() }
    }

    // ── Load friends ──────────────────────────────────────────────────────────

    func loadFriends() async {
        isLoadingFriends = true
        defer { isLoadingFriends = false }
        do {
            let response = try await FriendService.shared.getFriendsList()
            friends = response.friends
        } catch {
            // Non-critical — just means custom visibility won't show friends
            print("Failed to load friends: \(error.localizedDescription)")
        }
    }

    // ── Map FriendModel → ShareUser for the component ─────────────────────────

    var friendsAsShareUsers: [ShareUser] {
        friends.map { friend in
            ShareUser(
                id      : UUID(uuidString: friend.friendshipId) ?? UUID(),
                name    : friend.profile.displayName ?? friend.profile.username,
                imageUrl: friend.profile.avatarUrl ?? "",
                profileId: friend.profile.id   // real profile UUID sent to API
            )
        }
    }

    // ── Selected profile IDs for API ──────────────────────────────────────────
    // Maps selected ShareUser UUIDs back to real profile UUIDs

    var selectedFriends: [String] {
        friendsAsShareUsers
            .filter { selectedFriendIDs.contains($0.id) }
            .map { $0.profileId }
    }

    // ── Post spot ─────────────────────────────────────────────────────────────

    func postSpot() async {
        guard !title.trimmingCharacters(in: .whitespaces).isEmpty else {
            error = "Please add a place name"
            return
        }

        if currentLocation == nil {
            locationManager.requestLocation()
            try? await Task.sleep(nanoseconds: 2_000_000_000)
        }

        guard let location = currentLocation else {
            error = "Location not available. Please check location permissions."
            return
        }

        isLoading = true
        defer { isLoading = false }

        do {
            var imageUrl: String? = nil
            if let image = selectedImage {
                imageUrl = try await SpotService.shared.uploadImage(image)
            }

            _ = try await SpotService.shared.addSpot(
                title          : title,
                latitude       : location.coordinate.latitude,
                longitude      : location.coordinate.longitude,
                visibilityMode : visibility,
                message        : message.isEmpty ? nil : message,
                imageUrl       : imageUrl,
                visibleTo      : visibility == .custom ? selectedFriends : nil
            )

            isSuccess = true
        } catch {
            self.error = error.localizedDescription
        }
    }

    // ── Location ──────────────────────────────────────────────────────────────

    private func setupLocationManager() {
        locationManager.delegate = self
        locationManager.desiredAccuracy = kCLLocationAccuracyNearestTenMeters
        locationManager.requestWhenInUseAuthorization()
    }
}

extension AddSpotVM: CLLocationManagerDelegate {
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        currentLocation = locations.last
    }
    func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
        self.error = "Failed to get location: \(error.localizedDescription)"
    }
    func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        switch manager.authorizationStatus {
        case .authorizedWhenInUse, .authorizedAlways: manager.requestLocation()
        case .denied, .restricted:
            self.error = "Location access denied. Please enable in Settings."
        case .notDetermined: manager.requestWhenInUseAuthorization()
        @unknown default: break
        }
    }
}
