// ProfileManager.swift
// Single source of truth for the current user's profile.
// All VMs that need profile data observe this.

import Foundation
import SwiftUI
import Combine

@MainActor
class ProfileManager: ObservableObject {

    static let shared = ProfileManager()
    private init() {}

    @Published var currentProfile : ProfileResponse?
    @Published var isLoading      : Bool    = false
    @Published var error          : String? = nil

    private var hasLoadedProfile = false

    // ── Load ──────────────────────────────────────────────────────────────────

    func loadProfileIfNeeded() async {
        guard !hasLoadedProfile && !isLoading else { return }
        await loadProfile()
    }

    func loadProfile() async {
        isLoading = true
        error     = nil
        defer { isLoading = false }

        do {
            try await AuthService.shared.refreshSessionIfNeeded()
            currentProfile   = try await ProfileService.shared.getProfile()
            hasLoadedProfile = true
        } catch {
            self.error = error.localizedDescription
        }
    }

    func refreshProfile() async {
        hasLoadedProfile = false
        await loadProfile()
    }

    // ── Update ────────────────────────────────────────────────────────────────

    func updateAvatar(_ avatarURL: String) async {
        isLoading = true
        error     = nil
        defer { isLoading = false }

        do {
            let updated = try await ProfileService.shared.updateProfile(avatarUrl: avatarURL)
            applyUpdate(updated)
        } catch {
            self.error = error.localizedDescription
        }
    }

    func updateDisplayName(_ displayName: String) async {
        isLoading = true
        error     = nil
        defer { isLoading = false }

        do {
            let updated = try await ProfileService.shared.updateProfile(displayName: displayName)
            applyUpdate(updated)
        } catch {
            self.error = error.localizedDescription
        }
    }

    func deleteAccount() async {
        isLoading = true
        error     = nil
        defer { isLoading = false }

        do {
            
     try await ProfileService.shared.deleteAccount()
            
        } catch {
            self.error = error.localizedDescription
        }
    }
    func updateProfile(displayName: String? = nil, avatarUrl: String? = nil, bio: String? = nil) async {
        isLoading = true
        error     = nil
        defer { isLoading = false }

        do {
            let updated = try await ProfileService.shared.updateProfile(
                displayName : displayName,
                avatarUrl   : avatarUrl,
                bio         : bio
            )
            applyUpdate(updated)
        } catch {
            self.error = error.localizedDescription
        }
    }

    // ── Apply update locally — no network reload needed ───────────────────────

    private func applyUpdate(_ updated: Profile) {
        guard let current = currentProfile else { return }
        currentProfile = ProfileResponse(
            profile      : updated,
            spotsCount   : current.spotsCount,
            friendsCount : current.friendsCount
        )
    }

    // ── Convenience ───────────────────────────────────────────────────────────

    var avatarURL    : String? { currentProfile?.profile.avatarUrl }
    var displayName  : String  { currentProfile?.profile.displayName ?? username }
    var username     : String  { currentProfile?.profile.username ?? "" }
    var spotsCount   : Int     { currentProfile?.spotsCount ?? 0 }
    var friendsCount : Int     { currentProfile?.friendsCount ?? 0 }

    // ── Sign out ──────────────────────────────────────────────────────────────

    func signOut() {
        currentProfile   = nil
        hasLoadedProfile = false
        error            = nil
    }
}
