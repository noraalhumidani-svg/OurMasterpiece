import Foundation
import Foundation
import SwiftUI
import Combine

@MainActor
class AppFlowManager: ObservableObject {
    @Published var currentFlow: AppFlow = .loading
    @Published var selectedAvatarURL: String = ""
    @Published var userName: String = ""
    
    private let userDefaults = UserDefaults.standard
    
    enum AppFlow {
        case loading
        case onboarding
        case signIn
        case chooseAvatar
        case addName
        case main
    }
    
    init() {
        determineInitialFlow()
    }
    
    private func determineInitialFlow() {
        // Check if onboarding has been completed
        let hasSeenOnboarding = userDefaults.bool(forKey: "hasSeenOnboarding")
        
        if !hasSeenOnboarding {
            currentFlow = .onboarding
        } else {
            // Check if user is already signed in and has completed setup
            checkUserStatus()
        }
    }
    
    private func checkUserStatus() {
        Task {
            do {
                // Check if user is authenticated using AuthService
                let isAuthenticated = await AuthService.shared.isAuthenticated()
                
                if isAuthenticated {
                    // Refresh session to ensure API client has valid token
                    try await AuthService.shared.refreshSessionIfNeeded()
                    
                    // Check if user has completed profile setup
                    let response = try await ProfileService.shared.getProfile()
                    let profile = response.profile
                    
                    if let displayName = profile.displayName, !displayName.isEmpty {
                        // User is fully set up, go to main app
                        currentFlow = .main
                    } else {
                        // User signed in but hasn't completed setup, check if they have an avatar
                        // Note: adjust the field name based on your Profile model structure
                        if let avatarURL = profile.avatarUrl, !avatarURL.isEmpty {
                            // Has avatar but no name
                            selectedAvatarURL = avatarURL
                            currentFlow = .addName
                        } else {
                            // Needs to complete avatar selection
                            currentFlow = .chooseAvatar
                        }
                    }
                } else {
                    // User not authenticated
                    currentFlow = .signIn
                }
            } catch {
                // Error checking user status, assume not signed in
                currentFlow = .signIn
            }
        }
    }
    
    func completeOnboarding() {
        userDefaults.set(true, forKey: "hasSeenOnboarding")
        currentFlow = .signIn
    }
    // ✅ Fixed — checks profile before deciding where to go
    func completeSignIn() {
        Task {
            do {
                let response = try await ProfileService.shared.getProfile()
                let profile  = response.profile

                if let displayName = profile.displayName, !displayName.isEmpty {
                    // Fully set up — go straight to main
                    currentFlow = .main
                } else if let avatarUrl = profile.avatarUrl, !avatarUrl.isEmpty {
                    // Has avatar but no name
                    selectedAvatarURL = avatarUrl
                    currentFlow = .addName
                } else {
                    // Needs full onboarding setup
                    currentFlow = .chooseAvatar
                }
            } catch {
                // Profile doesn't exist yet — new user, start setup
                currentFlow = .chooseAvatar
            }
        }
    }
    
    func completeAvatarSelection(avatarURL: String) {
        selectedAvatarURL = avatarURL
        currentFlow = .addName
    }
    
    func completeNameEntry() {
        currentFlow = .main
    }
    
    func signOut() {
        // Reset flow but keep onboarding as seen
        selectedAvatarURL = ""
        userName = ""
        ProfileManager.shared.signOut()
        currentFlow = .signIn
        
    }
    
    func deleteAccount() {
        // Reset flow but keep onboarding as seen
        selectedAvatarURL = ""
        userName = ""
        currentFlow = .signIn
        
    }
    
    func resetToOnboarding() {
        // This can be used for testing or if you need to reset completely
        userDefaults.removeObject(forKey: "hasSeenOnboarding")
        selectedAvatarURL = ""
        userName = ""
        ProfileManager.shared.signOut()
        currentFlow = .onboarding
    }
}
