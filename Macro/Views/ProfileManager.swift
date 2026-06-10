import Foundation
import SwiftUI
import Combine

@MainActor
class ProfileManager: ObservableObject {
    static let shared = ProfileManager()
    
    @Published var currentProfile: ProfileResponse?
    @Published var isLoading = false
    @Published var error: String?
    
    private var hasLoadedProfile = false
    
    private init() {}
    
    // MARK: - Profile Loading
    
    func loadProfileIfNeeded() async {
        guard !hasLoadedProfile && !isLoading else { return }
        await loadProfile()
    }
    
    func loadProfile() async {
        isLoading = true
        error = nil
        
        do {
            try await AuthService.shared.refreshSessionIfNeeded()
            let response = try await ProfileService.shared.getProfile()
            currentProfile = response
            hasLoadedProfile = true
        } catch {
            self.error = error.localizedDescription
        }
        
        isLoading = false
    }
    
    func refreshProfile() async {
        hasLoadedProfile = false
        await loadProfile()
    }
    
    // MARK: - Avatar Management
    
    func updateAvatar(_ avatarURL: String) async {
        guard let profile = currentProfile?.profile else { return }
        
        isLoading = true
        error = nil
        
        do {
            try await ProfileService.shared.updateProfileInfo(avatarUrl: avatarURL)
            
            // Update local cache
            var updatedProfile = profile
            // Note: Adjust this based on your actual Profile model structure
            if var mutableProfile = currentProfile {
                // This is a simplified update - adjust based on your Profile model
                await refreshProfile() // For now, refresh to get updated data
            }
        } catch {
            self.error = error.localizedDescription
        }
        
        isLoading = false
    }
    
    func updateDisplayName(_ displayName: String) async {
        guard let profile = currentProfile?.profile else { return }
        
        isLoading = true
        error = nil
        
        do {
            try await ProfileService.shared.updateProfileInfo(displayName: displayName)
            await refreshProfile() // Refresh to get updated data
        } catch {
            self.error = error.localizedDescription
        }
        
        isLoading = false
    }
    
    // MARK: - Convenience Properties
    
    var avatarURL: String? {
        return currentProfile?.profile.avatarUrl
    }
    
    var displayName: String {
        return currentProfile?.profile.displayName ?? currentProfile?.profile.username ?? ""
    }
    
    var username: String {
        return currentProfile?.profile.username ?? ""
    }
    
    var spotsCount: Int {
        return currentProfile?.spotsCount ?? 0
    }
    
    var friendsCount: Int {
        return currentProfile?.friendsCount ?? 0
    }
    
    // MARK: - Cache Management
    
    func clearCache() {
        currentProfile = nil
        hasLoadedProfile = false
        error = nil
    }
    
    func signOut() {
        clearCache()
    }
}