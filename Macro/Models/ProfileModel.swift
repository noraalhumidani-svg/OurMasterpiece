//
//  Profile.swift
//  Macro
//
//  Created by Nora Abdullah Alhumaydani on 24/12/1447 AH.
//

import Foundation
struct Profile: Codable, Identifiable {
    let id          : String
    let username    : String
    let displayName : String?
    let avatarUrl   : String?
    let bio         : String?
    let createdAt   : String?

    enum CodingKeys: String, CodingKey {
        case id, username, bio
        case displayName = "display_name"
        case avatarUrl   = "avatar_url"
        case createdAt   = "created_at"
    }
}

struct ProfileResponse: Codable {
    let profile      : Profile
    let spotsCount   : Int
    let friendsCount : Int

    enum CodingKeys: String, CodingKey {
        case profile
        case spotsCount   = "spots_count"
        case friendsCount = "friends_count"
    }
}
// ── Update Profile ────────────────────────────────────────────────────────────
 
struct UpdateProfileRequest: Encodable {
    let displayName : String?
    let avatarUrl   : String?
    let bio         : String?
    enum CodingKeys: String, CodingKey {
        case bio
        case displayName = "display_name"
        case avatarUrl   = "avatar_url"
    }
}
