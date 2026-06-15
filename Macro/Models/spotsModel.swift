// spotsModel.swift

import Foundation

// ── Spot ──────────────────────────────────────────────────────────────────────
// Used by: /get-spot, /add-spot
// Has nested owner Profile object

struct Spot: Codable, Identifiable {
    let id             : String
    let ownerId        : String
    let title          : String
    let message        : String?
    let imageUrl       : String?
    let latitude       : Double
    let longitude      : Double
    let visibilityMode : String
    let createdAt      : String
    let owner          : Profile?
    let distanceMeters : Double?

    enum CodingKeys: String, CodingKey {
        case id, title, message, latitude, longitude, owner
        case ownerId        = "owner_id"
        case imageUrl       = "image_url"
        case visibilityMode = "visibility_mode"
        case createdAt      = "created_at"
        case distanceMeters = "distance_meters"
    }
}

// ── NearbySpot ────────────────────────────────────────────────────────────────
// Used by: /nearby-spots (RPC)
// Has flat owner fields — no nested object
// Use: spot.ownerAvatarUrl, spot.ownerUsername, spot.ownerDisplayName

struct NearbySpot: Codable, Identifiable {
    let id               : String
    let ownerId          : String
    let title            : String
    let message          : String?
    let imageUrl         : String?
    let latitude         : Double
    let longitude        : Double
    let visibilityMode   : String
    let createdAt        : String
    let distanceMeters   : Double?
    let ownerUsername    : String?
    let ownerDisplayName : String?
    let ownerAvatarUrl   : String?

    enum CodingKeys: String, CodingKey {
        case id, title, message, latitude, longitude
        case ownerId          = "owner_id"
        case imageUrl         = "image_url"
        case visibilityMode   = "visibility_mode"
        case createdAt        = "created_at"
        case distanceMeters   = "distance_meters"
        case ownerUsername    = "owner_username"
        case ownerDisplayName = "owner_display_name"
        case ownerAvatarUrl   = "owner_avatar_url"
    }
}

// ── Response wrappers ─────────────────────────────────────────────────────────

struct SpotResponse: Codable {
    let spot        : Spot
    let visitCount  : Int
    let visitedByMe : Bool

    enum CodingKeys: String, CodingKey {
        case spot
        case visitCount  = "visit_count"
        case visitedByMe = "visited_by_me"
    }
}

struct AddSpotResponse: Codable {
    let spot: Spot
}

// ← NearbySpot not Spot
struct NearbySpotsResponse: Codable {
    let spots: [NearbySpot]
}

// ── Upload ────────────────────────────────────────────────────────────────────

struct UploadResponse: Codable {
    let url: String
}
