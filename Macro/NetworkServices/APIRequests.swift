// APIRequests.swift
// Encodable request body types for every POST endpoint.

import Foundation

// ── Auth ──────────────────────────────────────────────────────────────────────

struct AuthRequest: Encodable {
    let idToken: String
    enum CodingKeys: String, CodingKey {
        case idToken = "id_token"
    }
}

// ── Profile ───────────────────────────────────────────────────────────────────

struct RegisterProfileRequest: Encodable {
    let username    : String
    let displayName : String?
    let avatarUrl   : String?
    let bio         : String?
    enum CodingKeys: String, CodingKey {
        case username, bio
        case displayName = "display_name"
        case avatarUrl   = "avatar_url"
    }
}

// ── Spots ─────────────────────────────────────────────────────────────────────

struct AddSpotRequest: Encodable {
    let title          : String
    let message        : String?
    let imageUrl       : String?
    let latitude       : Double
    let longitude      : Double
    let visibilityMode : String
    let visibleTo      : [String]?
    enum CodingKeys: String, CodingKey {
        case title, message, latitude, longitude
        case imageUrl       = "image_url"
        case visibilityMode = "visibility_mode"
        case visibleTo      = "visible_to"
    }
}

// ── Visits ────────────────────────────────────────────────────────────────────

struct VisitSpotRequest: Encodable {
    let spotId: String
    enum CodingKeys: String, CodingKey {
        case spotId = "spot_id"
    }
}

// ── Friends ───────────────────────────────────────────────────────────────────

struct SendInviteRequest: Encodable {
    let addresseeId: String
    enum CodingKeys: String, CodingKey {
        case addresseeId = "addressee_id"
    }
}

struct FriendshipActionRequest: Encodable {
    let friendshipId: String
    enum CodingKeys: String, CodingKey {
        case friendshipId = "friendship_id"
    }
}
