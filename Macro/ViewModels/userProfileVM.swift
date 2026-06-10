//
//  userProfileVM.swift
//  Macro
//
//  Created by Nora Abdullah Alhumaydani on 21/12/1447 AH.
//
import Foundation
import Combine
import Supabase
class userProfileVM : ObservableObject {
    @Published var displayName  = ""
    @Published var username     = ""
    @Published var avatarUrl    : String? = nil
    @Published var spotsCount   = 0
    @Published var friendsCount = 0
    @Published var isLoading    = false
    @Published var error        : String? = nil
    
    func loadprofile() async {
        isLoading = true
            do {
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
    func saveName () async {
        do {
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
