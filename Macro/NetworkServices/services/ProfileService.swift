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

    func updateProfile(
        displayName : String? = nil,
        avatarUrl   : String? = nil,
        bio         : String? = nil
    ) async throws -> Profile {
        let body = UpdateProfileRequest(
            displayName : displayName,
            avatarUrl   : avatarUrl,
            bio         : bio
        )
        let response: RegisterProfileResponse = try await client.request(
            .updateProfile, method: "POST", body: body
        )
        return response.profile
    }
    
    
    func deleteAccount() async throws {
//        print( APIClient.shared.accessToken )
        let _: SuccessResponse = try await client.request(
            .deleteProfile,
            method: "POST"
        )
        // Clear local session after account deletion
        APIClient.shared.accessToken = nil
    }
}
