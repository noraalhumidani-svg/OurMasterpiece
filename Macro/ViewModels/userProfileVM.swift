//
//  userProfileVM.swift
//  Macro
//
//  Created by Nora Abdullah Alhumaydani on 21/12/1447 AH.
//
import Foundation
import Combine
import Supabase
@MainActor
class userProfileVM : ObservableObject {
    @Published var displayName  = ""
    @Published var username     = ""
    @Published var avatarUrl    : String? = nil
    @Published var spotsCount   = 0
    @Published var friendsCount = 0
    @Published var isLoading    = false
    @Published var error        : String? = nil
    
    func loadProfile() async {
        isLoading = true
        do {
            // Refresh session if needed before making API call
            try await AuthService.shared.refreshSessionIfNeeded()
            
            let response     = try await ProfileService.shared.getProfile()
            displayName      = response.profile.displayName ?? ""
            username         = response.profile.username
            avatarUrl        = response.profile.avatarUrl
            spotsCount       = response.spotsCount
            friendsCount     = response.friendsCount
        } catch {
            self.error = error.localizedDescription
        }
        isLoading = false
    }
    func saveName() async {
        do {
            // Refresh session if needed before making database call
            try await AuthService.shared.refreshSessionIfNeeded()
            
            let user = try await AuthService.shared.supabase.auth.currentUser
            guard let id = user?.id else { return }
            try await AuthService.shared.supabase
                .from("profiles")
                .update(["display_name": displayName])
                .eq("id", value: id.uuidString)
                .execute()
        } catch {
            self.error = error.localizedDescription
        }
    }
    
    
    
    
    
    
}
