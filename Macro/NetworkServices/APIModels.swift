//// APIModels.swift
//// Codable models matching exact JSON shapes returned by edge functions.
//
//import Foundation
//
//// ── Profile ───────────────────────────────────────────────────────────────────
//
//struct Profile: Codable, Identifiable {
//    let id          : String
//    let username    : String
//    let displayName : String?
//    let avatarUrl   : String?
//    let bio         : String?
//    let createdAt   : String?
//
//    enum CodingKeys: String, CodingKey {
//        case id, username, bio
//        case displayName = "display_name"
//        case avatarUrl   = "avatar_url"
//        case createdAt   = "created_at"
//    }
//}
//
//struct ProfileResponse: Codable {
//    let profile      : Profile
//    let spotsCount   : Int
//    let friendsCount : Int
//
//    enum CodingKeys: String, CodingKey {
//        case profile
//        case spotsCount   = "spots_count"
//        case friendsCount = "friends_count"
//    }
//}
//
//// ── Spot ──────────────────────────────────────────────────────────────────────
//
//struct Spot: Codable, Identifiable {
//    let id             : String
//    let ownerId        : String
//    let title          : String
//    let message        : String?
//    let imageUrl       : String?
//    let latitude       : Double
//    let longitude      : Double
//    let visibilityMode : String
//    let createdAt      : String
//    let owner          : Profile?
//    let distanceMeters : Double?
//
//    enum CodingKeys: String, CodingKey {
//        case id, title, message, latitude, longitude, owner
//        case ownerId        = "owner_id"
//        case imageUrl       = "image_url"
//        case visibilityMode = "visibility_mode"
//        case createdAt      = "created_at"
//        case distanceMeters = "distance_meters"
//    }
//}
//
//struct SpotResponse: Codable {
//    let spot        : Spot
//    let visitCount  : Int
//    let visitedByMe : Bool
//
//    enum CodingKeys: String, CodingKey {
//        case spot
//        case visitCount  = "visit_count"
//        case visitedByMe = "visited_by_me"
//    }
//}
//
//struct AddSpotResponse: Codable {
//    let spot: Spot
//}
//
//struct NearbySpotsResponse: Codable {
//    let spots: [Spot]
//}
//
// ── Visit ─────────────────────────────────────────────────────────────────────

struct Visit: Codable, Identifiable {
    let id         : String
    let visitorId  : String
    let spotId     : String
    let visitedAt  : String

    enum CodingKeys: String, CodingKey {
        case id
        case visitorId = "visitor_id"
        case spotId    = "spot_id"
        case visitedAt = "visited_at"
    }
}

struct VisitResponse: Codable {
    let visit        : Visit
    let totalVisits  : Int

    enum CodingKeys: String, CodingKey {
        case visit
        case totalVisits = "total_visits"
    }
}

// ── Leaderboard ───────────────────────────────────────────────────────────────

struct LeaderboardEntry: Codable, Identifiable {
    var id          : String { "\(profile.id)_\(period)" }
    let rank        : Int
    let spotsCount  : Int
    let periodStart : String
    let refreshedAt : String
    let profile     : Profile
    let period      : String

    enum CodingKeys: String, CodingKey {
        case rank, profile, period
        case spotsCount  = "spots_count"
        case periodStart = "period_start"
        case refreshedAt = "refreshed_at"
    }
}

struct LeaderboardResponse: Codable {
    let leaderboard : [LeaderboardEntry]
    let myRank      : Int?
    let myCount     : Int
    let period      : String

    enum CodingKeys: String, CodingKey {
        case leaderboard, period
        case myRank  = "my_rank"
        case myCount = "my_count"
    }
}

// ── Upload ────────────────────────────────────────────────────────────────────

struct UploadResponse: Codable {
    let url: String
}

//// ── Auth ──────────────────────────────────────────────────────────────────────
//
//struct AuthResponse: Codable {
//    let accessToken  : String
//    let refreshToken : String
//    let user         : AuthUser
//
//    enum CodingKeys: String, CodingKey {
//        case user
//        case accessToken  = "access_token"
//        case refreshToken = "refresh_token"
//    }
//}
//
//struct AuthUser: Codable {
//    let id    : String
//    let email : String?
//}
//
//struct RegisterProfileResponse: Codable {
//    let profile: Profile
//}
