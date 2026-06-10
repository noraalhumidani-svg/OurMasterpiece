import Foundation
import Combine

@MainActor
class userProfileVM: ObservableObject {
    @Published var displayName = ""
    @Published var username = ""
    @Published var avatarUrl: String? = nil
    @Published var spotsCount = 0
    @Published var friendsCount = 0
    @Published var isLoading = false
    @Published var error: String? = nil
    
    private let profileManager = ProfileManager.shared
    private var cancellables = Set<AnyCancellable>()
    
    init() {
        setupBindings()
    }
    
    /// Set up bindings to ProfileManager to automatically sync data
    private func setupBindings() {
        // Listen to ProfileManager changes and update local published properties
        profileManager.$currentProfile
            .map { $0?.profile.displayName ?? $0?.profile.username ?? "" }
            .assign(to: &$displayName)
        
        profileManager.$currentProfile
            .map { $0?.profile.username ?? "" }
            .assign(to: &$username)
        
        profileManager.$currentProfile
            .map { $0?.profile.avatarUrl }
            .assign(to: &$avatarUrl)
        
        profileManager.$currentProfile
            .map { $0?.spotsCount ?? 0 }
            .assign(to: &$spotsCount)
        
        profileManager.$currentProfile
            .map { $0?.friendsCount ?? 0 }
            .assign(to: &$friendsCount)
        
        profileManager.$isLoading
            .assign(to: &$isLoading)
        
        profileManager.$error
            .assign(to: &$error)
    }
    
    /// Load profile data only if not already loaded
    func loadProfileIfNeeded() async {
        await profileManager.loadProfileIfNeeded()
    }
    
    /// Force refresh profile data
    func refreshProfile() async {
        await profileManager.refreshProfile()
    }
    
    /// Update display name
    func updateDisplayName(_ newName: String) async {
        await profileManager.updateDisplayName(newName)
    }
    
    /// Update avatar
    func updateAvatar(_ avatarURL: String) async {
        await profileManager.updateAvatar(avatarURL)
    }
}
