// ProfileService.swift

import Foundation

class ProfileService {

    static let shared = ProfileService()
    private init() {}

    private let client = APIClient.shared

    func registerProfile(
        username    : String,
        displayName : String? = nil,
        avatarUrl   : String? = nil,
        bio         : String? = nil
    ) async throws -> Profile {
        let body = RegisterProfileRequest(
            username: username, displayName: displayName,
            avatarUrl: avatarUrl, bio: bio
        )
        let response: RegisterProfileResponse = try await client.request(
            .registerProfile, method: "POST", body: body
        )
        return response.profile
    }

    func getProfile(userId: String? = nil) async throws -> ProfileResponse {
        try await client.request(.getProfile(userId: userId))
    }
    
    // For now, let's use a method that updates profile data
    // This assumes you have an update profile endpoint in your API
    func updateProfileInfo(
        displayName: String? = nil,
        avatarUrl: String? = nil,
        bio: String? = nil
    ) async throws {
        // Create update body with only non-nil values
        var updateData: [String: Any] = [:]
        
        if let displayName = displayName {
            updateData["display_name"] = displayName
        }
        if let avatarUrl = avatarUrl {
            updateData["avatar_url"] = avatarUrl
        }
        if let bio = bio {
            updateData["bio"] = bio
        }
        
        // Use the APIClient to make the update request
        // Note: You'll need to add .updateProfile to your APIEndpoint enum
//        let _: EmptyResponse = try await client.request(
//            .updateProfile, method: "PATCH", body: updateData
//        )
    }
}
