// UserProfileVM.swift

import Foundation
import Combine

@MainActor
class UserProfileVM: ObservableObject {


    @Published var displayName  : String  = ""
    @Published var username     : String  = ""
//    @Published var userId  : String  = ""
    @Published var avatarUrl    : String? = nil
    @Published var spotsCount   : Int     = 0
    @Published var friendsCount : Int     = 0
    @Published var isLoading    : Bool    = false
    @Published var error        : String? = nil

    private let manager      = ProfileManager.shared
    private var cancellables = Set<AnyCancellable>()

    init() {
        setupBindings()
    }

    // ── Bindings — auto-sync from ProfileManager ──────────────────────────────

    private func setupBindings() {
        manager.$currentProfile
            .map { $0?.profile.displayName ?? $0?.profile.username ?? "" }
            .assign(to: &$displayName)

        manager.$currentProfile
            .map { $0?.profile.username ?? "" }
            .assign(to: &$username)
        
//        manager.$currentProfile
//            .map { $0?.profile.id ?? "" }
//            .assign(to: &userId)

        manager.$currentProfile
            .map { $0?.profile.avatarUrl }
            .assign(to: &$avatarUrl)

        manager.$currentProfile
            .map { $0?.spotsCount ?? 0 }
            .assign(to: &$spotsCount)

        manager.$currentProfile
            .map { $0?.friendsCount ?? 0 }
            .assign(to: &$friendsCount)

        manager.$isLoading
            .assign(to: &$isLoading)

        manager.$error
            .assign(to: &$error)
    }

    // ── Actions ───────────────────────────────────────────────────────────────

    func loadProfileIfNeeded() async {
        await manager.loadProfileIfNeeded()
    }

    func refreshProfile() async {
        await manager.refreshProfile()
    }

    func updateDisplayName(_ newName: String) async {
        await manager.updateDisplayName(newName)
    }

    func updateAvatar(_ avatarURL: String) async {
        await manager.updateAvatar(avatarURL)
    }

    func updateProfile(displayName: String? = nil, avatarUrl: String? = nil, bio: String? = nil) async {
        await manager.updateProfile(displayName: displayName, avatarUrl: avatarUrl, bio: bio)
    }
    
    func deleteAccount() async {
        await manager.deleteAccount()
    }
}
